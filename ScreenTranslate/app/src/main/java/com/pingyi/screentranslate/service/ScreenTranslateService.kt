package com.pingyi.screentranslate.service

import android.app.Activity
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.Typeface
import android.hardware.display.DisplayManager
import android.hardware.display.VirtualDisplay
import android.media.Image
import android.media.ImageReader
import android.media.projection.MediaProjection
import android.media.projection.MediaProjectionManager
import android.os.Build
import android.os.Handler
import android.os.HandlerThread
import android.os.IBinder
import android.os.Looper
import android.text.TextUtils
import android.util.TypedValue
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import androidx.core.app.NotificationCompat
import com.pingyi.screentranslate.MainActivity
import com.pingyi.screentranslate.R
import com.pingyi.screentranslate.engine.LangMode
import com.pingyi.screentranslate.engine.OcrEngine
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.engine.TranslationEngine
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlin.math.ceil
import kotlin.math.hypot

class ScreenTranslateService : Service() {

    companion object {
        const val ACTION_START = "com.pingyi.screentranslate.action.START"
        const val ACTION_STOP = "com.pingyi.screentranslate.action.STOP"
        const val EXTRA_RESULT_CODE = "result_code"
        const val EXTRA_RESULT_DATA = "result_data"

        private const val NOTIF_ID = 1001
        private const val CHANNEL_ID = "pingyi_service"
        private const val PREFS = "pingyi_prefs"
        private const val KEY_MODE = "overlay_display_mode"

        const val MODE_SEGMENTS = 0
        const val MODE_OVERLAY = 1

        const val COPY_TRANSLATION = 0
        const val COPY_ORIGINAL = 1
        const val COPY_BILINGUAL = 2

        private const val LONG_PRESS_MS = 450L
        private const val CAPTURE_TIMEOUT_MS = 2500L
    }

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private val mainHandler = Handler(Looper.getMainLooper())
    private lateinit var captureThread: HandlerThread
    private lateinit var captureHandler: Handler
    private lateinit var windowManager: WindowManager

    private var mediaProjection: MediaProjection? = null
    private var virtualDisplay: VirtualDisplay? = null
    private var imageReader: ImageReader? = null

    private var ballView: View? = null
    private var ballParams: WindowManager.LayoutParams? = null
    private var resultOverlay: FrameLayout? = null
    private var loadingOverlay: View? = null
    private var modeChooserOverlay: FrameLayout? = null
    private var copyDialogViews: List<View> = emptyList()

    private var displayMode = MODE_SEGMENTS
    private var lastResult: TranslateResult? = null

    @Volatile
    private var capturing = false
    private var destroying = false

    private var touchSlop = 8f
    private var ballSize = 0

    // 悬浮球触摸状态
    private var ballDownX = 0f
    private var ballDownY = 0f
    private var ballStartX = 0
    private var ballStartY = 0
    private var ballMoved = false
    private var ballLongPressed = false

    private val longPressRunnable = Runnable {
        if (!ballMoved && !ballLongPressed && !destroying) {
            ballLongPressed = true
            ballView?.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
            showModeChooser()
        }
    }

    private val captureTimeout = Runnable {
        if (capturing) {
            capturing = false
            hideLoadingOverlay()
            toast(getString(R.string.error_ocr_failed))
        }
    }

    private val imageListener = ImageReader.OnImageAvailableListener { reader ->
        val image = reader.acquireLatestImage() ?: return@OnImageAvailableListener
        if (!capturing) {
            image.close()
            return@OnImageAvailableListener
        }
        capturing = false
        mainHandler.removeCallbacks(captureTimeout)
        val bmp: Bitmap? = try {
            imageToBitmap(image)
        } catch (_: Exception) {
            null
        } finally {
            image.close()
        }
        mainHandler.post {
            if (bmp != null) finishCapture(bmp) else {
                hideLoadingOverlay()
                toast(getString(R.string.error_ocr_failed))
            }
        }
    }

    override fun onCreate() {
        super.onCreate()
        windowManager = getSystemService(WINDOW_SERVICE) as WindowManager
        captureThread = HandlerThread("pingyi-capture").also { it.start() }
        captureHandler = Handler(captureThread.looper)
        touchSlop = android.view.ViewConfiguration.get(this).scaledTouchSlop.toFloat()
        ballSize = dp(52)
        displayMode = getSharedPreferences(PREFS, MODE_PRIVATE).getInt(KEY_MODE, MODE_SEGMENTS)
        createNotificationChannel()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_START -> {
                startForegroundCompat()
                val code = intent.getIntExtra(EXTRA_RESULT_CODE, Activity.RESULT_CANCELED)
                val data: Intent? = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    intent.getParcelableExtra(EXTRA_RESULT_DATA, Intent::class.java)
                } else {
                    @Suppress("DEPRECATION")
                    intent.getParcelableExtra(EXTRA_RESULT_DATA)
                }
                if (code != Activity.RESULT_OK || data == null) {
                    toast(getString(R.string.projection_stopped))
                    stopSelf()
                    return START_NOT_STICKY
                }
                setupProjection(code, data)
                showBall()
            }
        }
        return START_NOT_STICKY
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        if (mediaProjection != null && !destroying) {
            createVirtualDisplay()
            ensureBallAccessible()
        }
    }

    override fun onDestroy() {
        destroying = true
        super.onDestroy()
        serviceScope.cancel()
        mainHandler.removeCallbacksAndMessages(null)
        hideModeChooser()
        hideLoadingOverlay()
        dismissCopyChooser()
        resultOverlay?.let { safeRemove(it) }
        resultOverlay = null
        ballView?.let { safeRemove(it) }
        ballView = null
        releaseVirtualDisplay()
        val mp = mediaProjection
        mediaProjection = null
        try {
            mp?.stop()
        } catch (_: Exception) {
        }
        captureThread.quitSafely()
    }

    // ---------------- 通知与投影 ----------------

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val ch = NotificationChannel(
                CHANNEL_ID,
                getString(R.string.notification_channel_name),
                NotificationManager.IMPORTANCE_LOW
            )
            val nm = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
            nm.createNotificationChannel(ch)
        }
    }

    private fun buildNotification(): Notification {
        val pi = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle(getString(R.string.projection_title))
            .setContentText(getString(R.string.projection_text))
            .setSmallIcon(R.mipmap.ic_launcher)
            .setOngoing(true)
            .setContentIntent(pi)
            .build()
    }

    private fun startForegroundCompat() {
        val notif = buildNotification()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(NOTIF_ID, notif, ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION)
        } else {
            startForeground(NOTIF_ID, notif)
        }
    }

    private fun setupProjection(resultCode: Int, data: Intent) {
        if (mediaProjection != null) return
        val mpm = getSystemService(MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
        val projection = try {
            mpm.getMediaProjection(resultCode, data)
        } catch (_: Exception) {
            null
        }
        if (projection == null) {
            toast(getString(R.string.projection_stopped))
            stopSelf()
            return
        }
        mediaProjection = projection
        projection.registerCallback(object : MediaProjection.Callback() {
            override fun onStop() {
                if (destroying) return
                releaseVirtualDisplay()
                hideLoadingOverlay()
                toast(getString(R.string.projection_stopped))
                stopSelf()
            }
        }, mainHandler)
        createVirtualDisplay()
    }

    private fun createVirtualDisplay() {
        val projection = mediaProjection ?: return
        releaseVirtualDisplay()
        val dm = resources.displayMetrics
        val width = dm.widthPixels.coerceAtLeast(1)
        val height = dm.heightPixels.coerceAtLeast(1)
        val density = dm.densityDpi
        val reader = ImageReader.newInstance(width, height, PixelFormat.RGBA_8888, 2)
        reader.setOnImageAvailableListener(imageListener, captureHandler)
        imageReader = reader
        try {
            virtualDisplay = projection.createVirtualDisplay(
                "PingYiScreen",
                width,
                height,
                density,
                DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR,
                reader.surface,
                null,
                captureHandler
            )
        } catch (_: Exception) {
            try {
                reader.close()
            } catch (_: Exception) {
            }
            imageReader = null
            toast(getString(R.string.projection_stopped))
            stopSelf()
        }
    }

    private fun releaseVirtualDisplay() {
        try {
            virtualDisplay?.release()
        } catch (_: Exception) {
        }
        virtualDisplay = null
        try {
            imageReader?.setOnImageAvailableListener(null, null)
            imageReader?.close()
        } catch (_: Exception) {
        }
        imageReader = null
    }

    private fun imageToBitmap(image: Image): Bitmap {
        val plane = image.planes[0]
        val buffer = plane.buffer
        val pixelStride = plane.pixelStride
        val rowStride = plane.rowStride
        val rowPadding = rowStride - pixelStride * image.width
        val bmp = Bitmap.createBitmap(
            image.width + rowPadding / pixelStride.coerceAtLeast(1),
            image.height,
            Bitmap.Config.ARGB_8888
        )
        bmp.copyPixelsFromBuffer(buffer)
        return if (rowPadding == 0) bmp else Bitmap.createBitmap(bmp, 0, 0, image.width, image.height)
    }

    // ---------------- 悬浮球 ----------------

    private fun showBall() {
        if (destroying) return
        if (ballView == null) createBall()
        val v = ballView ?: return
        if (!v.isAttachedToWindow) {
            val p = ballParams ?: return
            try {
                windowManager.addView(v, p)
            } catch (_: Exception) {
                toast(getString(R.string.ball_permission_desc))
            }
        }
    }

    private fun safeRemove(v: View) {
        try {
            windowManager.removeView(v)
        } catch (_: Exception) {
        }
    }

    private fun createBall() {
        val ball = FrameLayout(this).apply {
            setBackgroundResource(R.drawable.bg_ball)
            elevation = dp(10).toFloat()
            contentDescription = getString(R.string.app_name)
        }
        val label = TextView(this).apply {
            text = "译"
            setTextColor(Color.WHITE)
            textSize = 20f
            setTypeface(typeface, Typeface.BOLD)
            gravity = Gravity.CENTER
        }
        ball.addView(label, FrameLayout.LayoutParams(ballSize, ballSize))

        val sw = screenWidth()
        val sh = screenHeight()
        val params = WindowManager.LayoutParams(
            ballSize,
            ballSize,
            overlayWindowType(),
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = (sw - ballSize - dp(4)).coerceAtLeast(0)
            y = (sh / 3)
        }

        ball.setOnTouchListener { v, e ->
            val p = ballParams ?: return@setOnTouchListener false
            when (e.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    ballMoved = false
                    ballLongPressed = false
                    ballDownX = e.rawX
                    ballDownY = e.rawY
                    ballStartX = p.x
                    ballStartY = p.y
                    mainHandler.removeCallbacks(longPressRunnable)
                    mainHandler.postDelayed(longPressRunnable, LONG_PRESS_MS)
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = e.rawX - ballDownX
                    val dy = e.rawY - ballDownY
                    if (!ballMoved && hypot(dx.toDouble(), dy.toDouble()) > touchSlop) {
                        ballMoved = true
                        mainHandler.removeCallbacks(longPressRunnable)
                    }
                    if (ballMoved) {
                        p.x = (ballStartX + dx).toInt().coerceIn(0, (screenWidth() - p.width).coerceAtLeast(0))
                        p.y = (ballStartY + dy).toInt().coerceIn(0, (screenHeight() - p.height).coerceAtLeast(0))
                        try {
                            windowManager.updateViewLayout(v, p)
                        } catch (_: Exception) {
                        }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    mainHandler.removeCallbacks(longPressRunnable)
                    if (!ballLongPressed) {
                        if (!ballMoved) onBallTap() else snapBallToEdge()
                    }
                    true
                }
                MotionEvent.ACTION_CANCEL -> {
                    mainHandler.removeCallbacks(longPressRunnable)
                    true
                }
                else -> false
            }
        }
        ballView = ball
        ballParams = params
    }

    private fun onBallTap() {
        if (capturing) return
        if (resultOverlay != null) rescan() else startCapture()
    }

    private fun snapBallToEdge() {
        val v = ballView ?: return
        val p = ballParams ?: return
        val sw = screenWidth()
        p.x = if (p.x + p.width / 2 < sw / 2) dp(4) else (sw - p.width - dp(4)).coerceAtLeast(0)
        try {
            windowManager.updateViewLayout(v, p)
        } catch (_: Exception) {
        }
    }

    /** 结果层显示时，保证悬浮球可见且不挡住顶部控制卡/底部按钮 */
    private fun ensureBallAccessible() {
        val v = ballView ?: return
        val p = ballParams ?: return
        val sw = screenWidth()
        val sh = screenHeight()
        val topGuard = statusBarHeight() + dp(140)
        val bottomGuard = sh - dp(140)
        if (p.y < topGuard || p.y > bottomGuard) {
            p.y = (sh * 0.38f).toInt()
        }
        p.x = p.x.coerceIn(0, (sw - p.width).coerceAtLeast(0))
        p.y = p.y.coerceIn(0, (sh - p.height).coerceAtLeast(0))
        try {
            windowManager.updateViewLayout(v, p)
        } catch (_: Exception) {
        }
    }

    /** 重新添加到 WindowManager 顶部，使悬浮球始终浮在结果层之上 */
    private fun bringBallToFront() {
        mainHandler.post {
            val v = ballView ?: return@post
            val p = ballParams ?: return@post
            if (destroying) return@post
            try {
                if (v.isAttachedToWindow) windowManager.removeView(v)
                windowManager.addView(v, p)
            } catch (_: Exception) {
            }
        }
    }

    // ---------------- 截屏与翻译 ----------------

    private fun startCapture() {
        if (mediaProjection == null) {
            toast(getString(R.string.projection_stopped))
            return
        }
        if (capturing) return
        capturing = true
        showLoadingOverlay()
        mainHandler.removeCallbacks(captureTimeout)
        mainHandler.postDelayed(captureTimeout, CAPTURE_TIMEOUT_MS)
    }

    private fun finishCapture(bitmap: Bitmap) {
        serviceScope.launch {
            try {
                val blocks = OcrEngine.recognizeBlocks(bitmap)
                if (blocks.isEmpty()) {
                    hideLoadingOverlay()
                    toast(getString(R.string.overlay_empty))
                    return@launch
                }
                val result = TranslationEngine.translateOcrBlocks(
                    this@ScreenTranslateService,
                    blocks,
                    LangMode.AUTO
                )
                if (result.isEmpty()) {
                    hideLoadingOverlay()
                    toast(getString(R.string.overlay_empty))
                    return@launch
                }
                if (destroying) return@launch
                lastResult = result
                hideLoadingOverlay()
                showResultOverlay(result)
            } catch (_: Exception) {
                hideLoadingOverlay()
                toast(getString(R.string.error_translate_failed))
            }
        }
    }

    private fun rescan() {
        hideResultOverlayInternal()
        showBall()
        mainHandler.postDelayed({
            if (!destroying && resultOverlay == null) startCapture()
        }, 350L)
    }

    // ---------------- 结果层 ----------------

    private fun showResultOverlay(result: TranslateResult) {
        hideResultOverlayInternal()
        val root = OverlayRoot(this)
        val params = fullOverlayParams()
        root.layoutParams = params
        if (displayMode == MODE_OVERLAY) {
            addOverlayTranslationBoxes(root, result)
            root.addView(buildOverlayTopCard(root, result), topCardLayoutParams())
            root.addView(buildOverlayBottomBar(result), bottomBarLayoutParams())
        } else {
            root.addView(
                buildSegmentsContent(root, result),
                FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
            )
        }
        try {
            windowManager.addView(root, params)
        } catch (_: Exception) {
            toast(getString(R.string.ball_permission_desc))
            return
        }
        resultOverlay = root
        ensureBallAccessible()
        bringBallToFront()
    }

    private fun hideResultOverlay() {
        hideResultOverlayInternal()
        showBall()
    }

    private fun hideResultOverlayInternal() {
        dismissCopyChooser()
        resultOverlay?.let { safeRemove(it) }
        resultOverlay = null
    }

    private inner class OverlayRoot(
        context: Context,
        private val onBack: (() -> Boolean)? = null
    ) : FrameLayout(context) {
        override fun dispatchKeyEvent(event: KeyEvent): Boolean {
            if (event.keyCode == KeyEvent.KEYCODE_BACK && event.action == KeyEvent.ACTION_UP) {
                if (onBack != null) return onBack.invoke()
                hideResultOverlay()
                return true
            }
            return super.dispatchKeyEvent(event)
        }
    }

    private fun addOverlayTranslationBoxes(root: FrameLayout, result: TranslateResult) {
        val density = resources.displayMetrics.density
        result.blocks.forEach { block ->
            val box = block.box ?: return@forEach
            if (box.width() <= 0 || box.height() <= 0) return@forEach

            val boxHeightDp = box.height() / density
            val linesInBox = ceil(boxHeightDp / 20f).toInt().coerceAtLeast(1)
            val maxLinesAllowed = (linesInBox * 2).coerceIn(2, 8)
            var sizeSp = (boxHeightDp * 0.62f / linesInBox).coerceIn(10f, 19f)
            repeat(5) {
                val perLine = (box.width() / (sizeSp * density * 0.6f)).coerceAtLeast(1f)
                val estLines = ceil(block.translation.length / perLine).toInt().coerceAtLeast(1)
                if (estLines > maxLinesAllowed && sizeSp > 9f) {
                    sizeSp = (sizeSp * 0.88f).coerceAtLeast(9f)
                }
            }

            val tv = TextView(this).apply {
                text = block.translation
                setTextColor(Color.WHITE)
                setBackgroundResource(R.drawable.bg_overlay_box)
                setPadding(dp(6), dp(3), dp(6), dp(3))
                gravity = Gravity.CENTER_VERTICAL or Gravity.START
                maxLines = maxLinesAllowed
                ellipsize = TextUtils.TruncateAt.END
                includeFontPadding = false
                setLineSpacing(0f, 1.05f)
                elevation = dp(1).toFloat()
                tag = false
                isClickable = true
                setOnClickListener { v ->
                    val showingSource = (v.tag as? Boolean) ?: false
                    val next = !showingSource
                    v.tag = next
                    val textView = v as TextView
                    if (next) {
                        textView.text = block.source
                        textView.setBackgroundResource(R.drawable.bg_overlay_box_source)
                    } else {
                        textView.text = block.translation
                        textView.setBackgroundResource(R.drawable.bg_overlay_box)
                    }
                }
            }
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp)

            val lp = FrameLayout.LayoutParams(
                box.width().coerceAtLeast(dp(40)),
                ViewGroup.LayoutParams.WRAP_CONTENT
            )
            lp.leftMargin = box.left.coerceAtLeast(0)
            lp.topMargin = box.top.coerceAtLeast(0)
            tv.setMinHeight(box.height())
            root.addView(tv, lp)
        }
    }

    private fun topCardLayoutParams(): FrameLayout.LayoutParams =
        FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
            Gravity.TOP or Gravity.START
        ).apply {
            leftMargin = dp(8)
            rightMargin = dp(8)
            topMargin = statusBarHeight() + dp(8)
        }

    private fun bottomBarLayoutParams(): FrameLayout.LayoutParams =
        FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
            Gravity.BOTTOM or Gravity.START
        ).apply {
            leftMargin = dp(8)
            rightMargin = dp(8)
            bottomMargin = navBarHeight() + dp(10)
        }

    private fun buildOverlayTopCard(root: FrameLayout, result: TranslateResult): View {
        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(12), dp(8), dp(12), dp(8))
            elevation = dp(16).toFloat()
            isClickable = true
        }
        val row1 = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        row1.addView(TextView(this).apply {
            text = getString(R.string.overlay_title)
            setTextColor(getColor(R.color.text_primary))
            textSize = 14f
            setTypeface(typeface, Typeface.BOLD)
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        row1.addView(TextView(this).apply {
            text = getString(R.string.overlay_exit)
            setTextColor(getColor(R.color.text_secondary))
            textSize = 13f
            setPadding(dp(12), dp(4), dp(2), dp(4))
            isClickable = true
            setOnClickListener {
                hideResultOverlay()
                showBall()
            }
        })
        card.addView(row1)

        val row2 = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(6), 0, 0)
        }
        row2.addView(buildModeToggle(result))
        row2.addView(View(this).apply {
            layoutParams = LinearLayout.LayoutParams(0, 1, 1f)
        })
        row2.addView(buildCopyButton(root, result))
        card.addView(row2)

        card.addView(TextView(this).apply {
            text = getString(R.string.overlay_toggle_hint)
            setTextColor(getColor(R.color.text_secondary))
            textSize = 11f
            setPadding(0, dp(5), 0, 0)
        })
        return card
    }

    private fun buildOverlayBottomBar(result: TranslateResult): View {
        val bar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(8), dp(8), dp(8), dp(8))
            elevation = dp(16).toFloat()
            isClickable = true
        }
        bar.addView(barButton(getString(R.string.overlay_rescan), true) { rescan() }.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        bar.addView(barButton(getString(R.string.overlay_exit), false) {
            hideResultOverlay()
            showBall()
        }.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                marginStart = dp(8)
            }
        })
        return bar
    }

    private fun barButton(label: String, primary: Boolean, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 14f
            gravity = Gravity.CENTER
            setTextColor(if (primary) Color.WHITE else getColor(R.color.text_primary))
            setBackgroundResource(if (primary) R.drawable.bg_button_primary else R.drawable.bg_button_secondary)
            setPadding(dp(12), dp(10), dp(12), dp(10))
            isClickable = true
            setOnClickListener { onClick() }
        }

    private fun buildModeToggle(result: TranslateResult): View {
        val row = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
        row.addView(
            modePill(getString(R.string.mode_segments), displayMode == MODE_SEGMENTS) {
                switchDisplayMode(result, MODE_SEGMENTS)
            }
        )
        row.addView(
            modePill(getString(R.string.mode_overlay), displayMode == MODE_OVERLAY) {
                switchDisplayMode(result, MODE_OVERLAY)
            }
        )
        return row
    }

    private fun modePill(label: String, selected: Boolean, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 12f
            gravity = Gravity.CENTER
            setPadding(dp(10), dp(5), dp(10), dp(5))
            setTextColor(if (selected) Color.WHITE else getColor(R.color.text_secondary))
            setBackgroundResource(if (selected) R.drawable.bg_button_primary else R.drawable.bg_button_secondary)
            isClickable = true
            setOnClickListener { onClick() }
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
            ).apply { marginEnd = dp(6) }
        }

    private fun buildCopyButton(root: FrameLayout, result: TranslateResult): TextView =
        TextView(this).apply {
            text = getString(R.string.fullscreen_copy)
            textSize = 12f
            gravity = Gravity.CENTER
            setPadding(dp(12), dp(5), dp(12), dp(5))
            setTextColor(getColor(R.color.text_primary))
            setBackgroundResource(R.drawable.bg_button_secondary)
            isClickable = true
            setOnClickListener { showCopyChooser(root, result) }
        }

    private fun switchDisplayMode(result: TranslateResult, mode: Int) {
        if (displayMode == mode) return
        displayMode = mode
        getSharedPreferences(PREFS, MODE_PRIVATE).edit().putInt(KEY_MODE, mode).apply()
        showResultOverlay(result)
    }

    private fun buildSegmentsContent(root: FrameLayout, result: TranslateResult): View {
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(getColor(R.color.bg_dark))
            setPadding(dp(14), statusBarHeight() + dp(8), dp(14), 0)
            isClickable = true
        }

        val row1 = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        row1.addView(TextView(this).apply {
            text = getString(R.string.overlay_title)
            setTextColor(getColor(R.color.text_primary))
            textSize = 18f
            setTypeface(typeface, Typeface.BOLD)
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        row1.addView(TextView(this).apply {
            text = getString(R.string.overlay_exit)
            setTextColor(getColor(R.color.text_secondary))
            textSize = 14f
            setPadding(dp(12), dp(6), dp(2), dp(6))
            isClickable = true
            setOnClickListener {
                hideResultOverlay()
                showBall()
            }
        })
        container.addView(row1)

        val controlRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(8), 0, dp(4))
        }
        controlRow.addView(buildModeToggle(result))
        controlRow.addView(View(this).apply {
            layoutParams = LinearLayout.LayoutParams(0, 1, 1f)
        })
        controlRow.addView(buildCopyButton(root, result))
        container.addView(controlRow)

        val scroll = ScrollView(this).apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f)
            isFillViewport = true
        }
        val list = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(0, dp(6), 0, dp(8))
        }
        result.blocks.forEach { b ->
            val item = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                setBackgroundResource(R.drawable.bg_card)
                setPadding(dp(12), dp(10), dp(12), dp(10))
                layoutParams = LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT
                ).apply { bottomMargin = dp(8) }
            }
            item.addView(segmentText(b.source, 13.5f, R.color.text_source))
            item.addView(View(this).apply {
                setBackgroundColor(getColor(R.color.divider))
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1)).apply {
                    topMargin = dp(8)
                    bottomMargin = dp(8)
                }
            })
            item.addView(segmentText(b.translation, 15f, R.color.text_primary))
            list.addView(item)
        }
        scroll.addView(list)
        container.addView(scroll)

        val bottomBar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            setPadding(0, dp(4), 0, navBarHeight() + dp(10))
        }
        bottomBar.addView(barButton(getString(R.string.overlay_rescan), true) { rescan() }.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        bottomBar.addView(barButton(getString(R.string.overlay_exit), false) {
            hideResultOverlay()
            showBall()
        }.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                marginStart = dp(8)
            }
        })
        container.addView(bottomBar)
        return container
    }

    private fun segmentText(text: String, sizeSp: Float, colorRes: Int): TextView =
        TextView(this).apply {
            this.text = text
            textSize = sizeSp
            setTextColor(getColor(colorRes))
            setLineSpacing(0f, 1.15f)
            setTextIsSelectable(true)
        }

    // ---------------- 复制 ----------------

    private fun showCopyChooser(root: FrameLayout, result: TranslateResult) {
        dismissCopyChooser()
        val dim = View(this).apply {
            setBackgroundColor(Color.parseColor("#99000000"))
            elevation = dp(40).toFloat()
            isClickable = true
            setOnClickListener { dismissCopyChooser() }
        }
        root.addView(
            dim,
            FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
        )

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(16), dp(14), dp(16), dp(10))
            elevation = dp(41).toFloat()
            isClickable = true
        }
        card.addView(TextView(this).apply {
            text = getString(R.string.copy_title)
            setTextColor(getColor(R.color.text_primary))
            textSize = 16f
            setTypeface(typeface, Typeface.BOLD)
            setPadding(0, 0, 0, dp(6))
        })
        val options = listOf(
            Triple(getString(R.string.copy_translation), R.string.copied_translation, COPY_TRANSLATION),
            Triple(getString(R.string.copy_original), R.string.copied_original, COPY_ORIGINAL),
            Triple(getString(R.string.copy_bilingual), R.string.copied_bilingual, COPY_BILINGUAL)
        )
        options.forEach { (label, toastRes, type) ->
            card.addView(TextView(this).apply {
                text = label
                textSize = 15f
                setTextColor(getColor(R.color.text_primary))
                setPadding(dp(8), dp(12), dp(8), dp(12))
                isClickable = true
                setOnClickListener {
                    copyBlocks(result, type)
                    dismissCopyChooser()
                }
            })
        }
        card.addView(View(this).apply {
            setBackgroundColor(getColor(R.color.divider))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1)).apply {
                topMargin = dp(4)
                bottomMargin = dp(4)
            }
        })
        card.addView(TextView(this).apply {
            text = getString(R.string.cancel)
            textSize = 15f
            gravity = Gravity.CENTER
            setTextColor(getColor(R.color.text_secondary))
            setPadding(dp(8), dp(11), dp(8), dp(11))
            isClickable = true
            setOnClickListener { dismissCopyChooser() }
        })

        val lp = FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
            Gravity.CENTER
        ).apply {
            leftMargin = dp(26)
            rightMargin = dp(26)
        }
        root.addView(card, lp)
        copyDialogViews = listOf(dim, card)
    }

    private fun dismissCopyChooser() {
        val root = resultOverlay ?: run {
            copyDialogViews = emptyList()
            return
        }
        copyDialogViews.forEach { v ->
            try {
                root.removeView(v)
            } catch (_: Exception) {
            }
        }
        copyDialogViews = emptyList()
    }

    private fun copyBlocks(result: TranslateResult, type: Int) {
        val text = when (type) {
            COPY_TRANSLATION -> result.toTranslationText()
            COPY_ORIGINAL -> result.toSourceText()
            else -> result.toPlainText()
        }
        if (text.isBlank()) {
            toast(getString(R.string.copy_empty))
            return
        }
        val cm = getSystemService(CLIPBOARD_SERVICE) as ClipboardManager
        cm.setPrimaryClip(ClipData.newPlainText(getString(R.string.app_name), text))
        val toastRes = when (type) {
            COPY_TRANSLATION -> R.string.copied_translation
            COPY_ORIGINAL -> R.string.copied_original
            else -> R.string.copied_bilingual
        }
        toast(getString(toastRes))
    }

    // ---------------- 长按悬浮球：显示方式选择 ----------------

    private fun showModeChooser() {
        if (modeChooserOverlay != null || destroying) return
        val root = OverlayRoot(this) {
            hideModeChooser()
            true
        }
        root.setBackgroundColor(Color.parseColor("#88000000"))
        root.layoutParams = fullOverlayParams()
        root.isClickable = true
        root.setOnClickListener { hideModeChooser() }

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(16), dp(16), dp(16), dp(10))
            isClickable = true
            elevation = dp(50).toFloat()
        }
        card.addView(TextView(this).apply {
            text = getString(R.string.mode_choice_title)
            setTextColor(getColor(R.color.text_primary))
            textSize = 16f
            setTypeface(typeface, Typeface.BOLD)
            setPadding(0, 0, 0, dp(12))
        })
        card.addView(
            modeOptionRow(
                MODE_SEGMENTS,
                getString(R.string.mode_segments_full),
                getString(R.string.mode_segments_desc)
            )
        )
        card.addView(
            modeOptionRow(
                MODE_OVERLAY,
                getString(R.string.mode_overlay_full),
                getString(R.string.mode_overlay_desc)
            )
        )
        card.addView(TextView(this).apply {
            text = getString(R.string.mode_choice_hint)
            setTextColor(getColor(R.color.text_secondary))
            textSize = 12f
            setLineSpacing(0f, 1.15f)
            setPadding(0, dp(4), 0, dp(10))
        })
        card.addView(View(this).apply {
            setBackgroundColor(getColor(R.color.divider))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
        })
        card.addView(TextView(this).apply {
            text = getString(R.string.cancel)
            textSize = 15f
            gravity = Gravity.CENTER
            setTextColor(getColor(R.color.text_secondary))
            setPadding(dp(8), dp(12), dp(8), dp(8))
            isClickable = true
            setOnClickListener { hideModeChooser() }
        })

        val lp = FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
            Gravity.CENTER
        ).apply {
            leftMargin = dp(22)
            rightMargin = dp(22)
        }
        root.addView(card, lp)
        try {
            windowManager.addView(root, root.layoutParams)
            modeChooserOverlay = root
        } catch (_: Exception) {
            toast(getString(R.string.ball_permission_desc))
        }
    }

    private fun modeOptionRow(mode: Int, titleText: String, descText: String): View {
        val selected = displayMode == mode
        val row = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(12), dp(11), dp(12), dp(11))
            setBackgroundResource(if (selected) R.drawable.bg_option_selected else R.drawable.bg_button_secondary)
            isClickable = true
            setOnClickListener { selectDisplayModeFromChooser(mode) }
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT
            ).apply { bottomMargin = dp(10) }
        }
        val texts = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        texts.addView(TextView(this).apply {
            text = titleText
            setTextColor(getColor(R.color.text_primary))
            textSize = 15f
            setTypeface(typeface, Typeface.BOLD)
        })
        texts.addView(TextView(this).apply {
            text = descText
            setTextColor(getColor(R.color.text_secondary))
            textSize = 12f
            setLineSpacing(0f, 1.1f)
            setPadding(0, dp(2), 0, 0)
        })
        row.addView(texts)
        row.addView(TextView(this).apply {
            text = if (selected) getString(R.string.current_label) else "切换"
            setTextColor(if (selected) getColor(R.color.accent) else getColor(R.color.text_secondary))
            textSize = 12f
            setPadding(dp(8), 0, 0, 0)
        })
        return row
    }

    private fun hideModeChooser() {
        modeChooserOverlay?.let { safeRemove(it) }
        modeChooserOverlay = null
    }

    private fun selectDisplayModeFromChooser(mode: Int) {
        hideModeChooser()
        val changed = mode != displayMode
        if (changed) {
            displayMode = mode
            getSharedPreferences(PREFS, MODE_PRIVATE).edit().putInt(KEY_MODE, mode).apply()
            toast(
                getString(
                    if (mode == MODE_OVERLAY) R.string.mode_switched_overlay
                    else R.string.mode_switched_segments
                )
            )
        }
        val result = lastResult
        if (result != null && resultOverlay != null) {
            showResultOverlay(result)
        } else {
            showBall()
        }
    }

    // ---------------- 加载层 ----------------

    private fun showLoadingOverlay() {
        hideLoadingOverlay()
        val root = FrameLayout(this)
        val card = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(18), dp(14), dp(18), dp(14))
            elevation = dp(30).toFloat()
        }
        card.addView(ProgressBar(this).apply {
            layoutParams = LinearLayout.LayoutParams(dp(22), dp(22))
        })
        card.addView(TextView(this).apply {
            text = getString(R.string.overlay_loading)
            setTextColor(getColor(R.color.text_primary))
            textSize = 14f
            setPadding(dp(10), 0, 0, 0)
        })
        root.addView(
            card,
            FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.CENTER
            )
        )
        val params = fullOverlayParams(
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
        )
        try {
            windowManager.addView(root, params)
            loadingOverlay = root
        } catch (_: Exception) {
        }
    }

    private fun hideLoadingOverlay() {
        mainHandler.removeCallbacks(captureTimeout)
        loadingOverlay?.let { safeRemove(it) }
        loadingOverlay = null
    }

    // ---------------- 公共工具 ----------------

    private fun fullOverlayParams(
        flags: Int = WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
            WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
    ): WindowManager.LayoutParams =
        WindowManager.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.MATCH_PARENT,
            overlayWindowType(),
            flags,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
        }

    private fun overlayWindowType(): Int =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }

    private fun dp(v: Int): Int = (v * resources.displayMetrics.density).toInt()

    private fun screenWidth(): Int = resources.displayMetrics.widthPixels

    private fun screenHeight(): Int = resources.displayMetrics.heightPixels

    private fun statusBarHeight(): Int = systemBarHeight("status_bar_height")

    private fun navBarHeight(): Int = systemBarHeight("navigation_bar_height")

    private fun systemBarHeight(name: String): Int {
        val resId = resources.getIdentifier(name, "dimen", "android")
        return if (resId > 0) resources.getDimensionPixelSize(resId) else 0
    }

    private fun toast(msg: String) {
        Toast.makeText(this, msg, Toast.LENGTH_SHORT).show()
    }
}
