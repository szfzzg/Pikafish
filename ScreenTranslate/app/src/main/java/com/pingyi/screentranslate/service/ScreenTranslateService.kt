package com.pingyi.screentranslate.service

import android.annotation.SuppressLint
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
import android.content.res.ColorStateList
import android.graphics.Bitmap
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.Point
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.hardware.display.DisplayManager
import android.hardware.display.VirtualDisplay
import android.media.ImageReader
import android.media.projection.MediaProjection
import android.media.projection.MediaProjectionManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.SystemClock
import android.util.TypedValue
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.ViewConfiguration
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast
import androidx.core.app.NotificationCompat
import androidx.core.app.ServiceCompat
import androidx.core.content.ContextCompat
import com.pingyi.screentranslate.MainActivity
import com.pingyi.screentranslate.R
import com.pingyi.screentranslate.engine.LangMode
import com.pingyi.screentranslate.engine.OcrEngine
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.engine.TranslationEngine
import com.pingyi.screentranslate.engine.toPlainText
import com.pingyi.screentranslate.util.BitmapUtils
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import kotlin.math.abs

/**
 * 悬浮球全屏翻译服务：
 * 1. 前台服务持有一个 MediaProjection 虚拟屏幕，持续镜像当前屏幕到 ImageReader；
 * 2. 屏幕边缘显示可拖动的「译」悬浮球，点击后隐藏悬浮球并抓取一帧画面；
 * 3. OCR + 中英互译后，以全屏悬浮层展示双语对照译文。
 */
class ScreenTranslateService : Service() {

    companion object {
        const val ACTION_START = "com.pingyi.screentranslate.action.START"
        const val ACTION_STOP = "com.pingyi.screentranslate.action.STOP"
        const val EXTRA_RESULT_CODE = "result_code"
        const val EXTRA_RESULT_DATA = "result_data"
        private const val CHANNEL_ID = "screen_translate"
        private const val NOTIF_ID = 1001

        @Volatile
        var isRunning: Boolean = false
            private set
    }

    private lateinit var windowManager: WindowManager
    private val mainHandler = Handler(Looper.getMainLooper())
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)

    private var ballView: View? = null
    private lateinit var ballParams: WindowManager.LayoutParams
    private var resultOverlay: View? = null
    private var loadingOverlay: View? = null

    private var projection: MediaProjection? = null
    private var projectionCallback: MediaProjection.Callback? = null
    private var virtualDisplay: VirtualDisplay? = null
    private var imageReader: ImageReader? = null
    private var projectionReady = false

    private var capturing = false
    private var captureStartAt = 0L
    private var lastFrame: Bitmap? = null
    private var captureTimeout: Runnable? = null
    private var processing = false
    private var stopping = false

    override fun onCreate() {
        super.onCreate()
        isRunning = true
        windowManager = getSystemService(Context.WINDOW_SERVICE) as WindowManager
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                stopSelf()
                return START_NOT_STICKY
            }
            ACTION_START -> {
                val notification = buildNotification()
                ServiceCompat.startForeground(
                    this,
                    NOTIF_ID,
                    notification,
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                        ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION
                    } else {
                        0
                    }
                )
                val resultCode = intent.getIntExtra(EXTRA_RESULT_CODE, 0)
                @Suppress("DEPRECATION")
                val resultData: Intent? = if (Build.VERSION.SDK_INT >= 33) {
                    intent.getParcelableExtra(EXTRA_RESULT_DATA, Intent::class.java)
                } else {
                    intent.getParcelableExtra(EXTRA_RESULT_DATA)
                }
                if (resultCode == 0 || resultData == null || !setupProjection(resultCode, resultData)) {
                    Toast.makeText(this, R.string.cd_service_failed, Toast.LENGTH_SHORT).show()
                    stopSelf()
                    return START_NOT_STICKY
                }
                showBall()
                return START_NOT_STICKY
            }
        }
        stopSelf()
        return START_NOT_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? = null

    // region 屏幕捕获

    private fun setupProjection(resultCode: Int, data: Intent): Boolean {
        releaseProjection()
        val manager = getSystemService(Context.MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
        val mp = try {
            manager.getMediaProjection(resultCode, data)
        } catch (e: Exception) {
            null
        } ?: return false
        projection = mp

        val callback = object : MediaProjection.Callback() {
            override fun onStop() {
                mainHandler.post {
                    if (stopping) return@post
                    releaseProjection()
                    Toast.makeText(this@ScreenTranslateService, R.string.cd_projection_stopped, Toast.LENGTH_SHORT)
                        .show()
                    stopSelf()
                }
            }
        }
        projectionCallback = callback
        try {
            mp.registerCallback(callback, mainHandler)
        } catch (_: Exception) {
        }

        return try {
            val size = realScreenSize()
            val width = size.x.coerceAtLeast(1)
            val height = size.y.coerceAtLeast(1)
            val densityDpi = resources.displayMetrics.densityDpi
            val reader = ImageReader.newInstance(width, height, PixelFormat.RGBA_8888, 3)
            reader.setOnImageAvailableListener({ r -> onFrameAvailable(r) }, mainHandler)
            val display = mp.createVirtualDisplay(
                "PingYiScreen",
                width,
                height,
                densityDpi,
                DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR,
                reader.surface,
                null,
                mainHandler
            )
            imageReader = reader
            virtualDisplay = display
            projectionReady = true
            true
        } catch (e: Exception) {
            releaseProjection()
            false
        }
    }

    private fun releaseProjection() {
        projectionReady = false
        try {
            virtualDisplay?.release()
        } catch (_: Exception) {
        }
        virtualDisplay = null
        try {
            imageReader?.close()
        } catch (_: Exception) {
        }
        imageReader = null
        val cb = projectionCallback
        val mp = projection
        projectionCallback = null
        projection = null
        try {
            if (cb != null) mp?.unregisterCallback(cb)
        } catch (_: Exception) {
        }
        try {
            mp?.stop()
        } catch (_: Exception) {
        }
    }

    private fun realScreenSize(): Point {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val bounds = windowManager.currentWindowMetrics.bounds
            Point(bounds.width(), bounds.height())
        } else {
            val point = Point()
            @Suppress("DEPRECATION")
            windowManager.defaultDisplay.getRealSize(point)
            point
        }
    }

    private fun onFrameAvailable(reader: ImageReader) {
        val image = try {
            reader.acquireLatestImage()
        } catch (e: Exception) {
            null
        } ?: return
        if (!capturing) {
            image.close()
            return
        }
        val bitmap = try {
            BitmapUtils.imageToBitmap(image)
        } catch (e: Exception) {
            null
        } finally {
            image.close()
        }
        if (bitmap == null) return
        val elapsed = SystemClock.elapsedRealtime() - captureStartAt
        if (elapsed >= 180L) {
            finishCapture(bitmap)
        } else {
            lastFrame?.recycle()
            lastFrame = bitmap
        }
    }

    private fun startCapture() {
        if (!projectionReady) {
            Toast.makeText(this, R.string.cd_capture_failed, Toast.LENGTH_SHORT).show()
            showBall()
            return
        }
        if (capturing || processing) return
        capturing = true
        captureStartAt = SystemClock.elapsedRealtime()
        lastFrame?.recycle()
        lastFrame = null
        hideResultOverlay()
        setBallVisible(false)
        val timeout = Runnable {
            if (!capturing) return@Runnable
            val frame = lastFrame
            lastFrame = null
            if (frame != null) {
                finishCapture(frame)
            } else {
                failCapture()
            }
        }
        captureTimeout = timeout
        mainHandler.postDelayed(timeout, 1000L)
    }

    private fun finishCapture(bitmap: Bitmap) {
        if (!capturing) {
            bitmap.recycle()
            return
        }
        capturing = false
        captureTimeout?.let { mainHandler.removeCallbacks(it) }
        captureTimeout = null
        lastFrame?.recycle()
        lastFrame = null
        if (processing) {
            bitmap.recycle()
            return
        }
        processing = true
        showLoadingOverlay()

        scope.launch {
            var ocrFailed = false
            val texts: List<String> = try {
                withContext(Dispatchers.Default) { OcrEngine.recognize(bitmap) }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                ocrFailed = true
                emptyList()
            }

            var result: TranslateResult? = null
            var translateFailed = false
            if (texts.isNotEmpty()) {
                try {
                    result = withContext(Dispatchers.Default) {
                        TranslationEngine.translateBlocks(texts, LangMode.AUTO)
                    }
                } catch (e: CancellationException) {
                    throw e
                } catch (e: Exception) {
                    translateFailed = true
                }
            }

            if (!bitmap.isRecycled) bitmap.recycle()
            processing = false
            hideLoadingOverlay()
            if (stopping) return@launch
            val finalResult = result
            when {
                translateFailed -> {
                    Toast.makeText(this@ScreenTranslateService, R.string.translate_failed, Toast.LENGTH_SHORT)
                        .show()
                    showBall()
                }
                ocrFailed || texts.isEmpty() || finalResult == null || finalResult.blocks.isEmpty() -> {
                    Toast.makeText(this@ScreenTranslateService, R.string.cd_empty_result, Toast.LENGTH_SHORT)
                        .show()
                    showBall()
                }
                else -> showResultOverlay(finalResult)
            }
        }
    }

    private fun failCapture() {
        capturing = false
        captureTimeout?.let { mainHandler.removeCallbacks(it) }
        captureTimeout = null
        lastFrame?.recycle()
        lastFrame = null
        hideLoadingOverlay()
        Toast.makeText(this, R.string.cd_capture_failed, Toast.LENGTH_SHORT).show()
        showBall()
    }

    // endregion

    // region 悬浮球

    @SuppressLint("ClickableViewAccessibility")
    private fun createBall() {
        val size = dp(56)
        val ball = FrameLayout(this)
        ball.background = GradientDrawable().apply {
            shape = GradientDrawable.OVAL
            colors = intArrayOf(Color.parseColor("#6366F1"), Color.parseColor("#8B5CF6"))
            orientation = GradientDrawable.Orientation.TL_BR
            setStroke(dp(2), Color.parseColor("#80FFFFFF"))
        }
        ball.elevation = dp(8).toFloat()

        val label = TextView(this).apply {
            text = "译"
            setTextColor(Color.WHITE)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 21f)
            typeface = Typeface.DEFAULT_BOLD
            gravity = Gravity.CENTER
        }
        ball.addView(
            label,
            FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT
            )
        )

        val screen = realScreenSize()
        val params = WindowManager.LayoutParams(
            size,
            size,
            overlayWindowType(),
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = (screen.x - size - dp(6)).coerceAtLeast(0)
            y = (screen.y * 0.58f).toInt().coerceAtMost((screen.y - size).coerceAtLeast(0))
        }
        ballParams = params

        val touchSlop = ViewConfiguration.get(this).scaledTouchSlop
        var downX = 0f
        var downY = 0f
        var startX = 0
        var startY = 0
        var moved = false

        ball.setOnTouchListener { _, event ->
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    downX = event.rawX
                    downY = event.rawY
                    startX = params.x
                    startY = params.y
                    moved = false
                    true
                }
                MotionEvent.ACTION_MOVE -> {
                    val dx = event.rawX - downX
                    val dy = event.rawY - downY
                    if (!moved && (abs(dx) > touchSlop || abs(dy) > touchSlop)) moved = true
                    if (moved) {
                        val current = realScreenSize()
                        params.x = (startX + dx.toInt()).coerceIn(0, (current.x - size).coerceAtLeast(0))
                        params.y = (startY + dy.toInt()).coerceIn(0, (current.y - size).coerceAtLeast(0))
                        try {
                            windowManager.updateViewLayout(ball, params)
                        } catch (_: Exception) {
                        }
                    }
                    true
                }
                MotionEvent.ACTION_UP -> {
                    if (!moved) {
                        startCapture()
                    } else {
                        snapBallToEdge(ball, params, size)
                    }
                    true
                }
                MotionEvent.ACTION_CANCEL -> true
                else -> true
            }
        }
        ballView = ball
    }

    private fun showBall() {
        if (ballView == null) createBall()
        val view = ballView ?: return
        if (view.parent == null) {
            try {
                windowManager.addView(view, ballParams)
            } catch (e: Exception) {
                ballView = null
            }
        } else {
            view.visibility = View.VISIBLE
        }
    }

    private fun setBallVisible(visible: Boolean) {
        ballView?.visibility = if (visible) View.VISIBLE else View.GONE
    }

    private fun snapBallToEdge(ball: View, params: WindowManager.LayoutParams, size: Int) {
        val screen = realScreenSize()
        params.x = if (params.x + size / 2 < screen.x / 2) {
            dp(4)
        } else {
            (screen.x - size - dp(4)).coerceAtLeast(0)
        }
        try {
            windowManager.updateViewLayout(ball, params)
        } catch (_: Exception) {
        }
    }

    // endregion

    // region 加载提示悬浮层

    private fun showLoadingOverlay() {
        hideLoadingOverlay()
        val container = FrameLayout(this)
        val pill = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            background = roundedBg(
                Color.parseColor("#F0161F38"),
                dp(22).toFloat(),
                dp(1),
                Color.parseColor("#33FFFFFF")
            )
            setPadding(dp(18), dp(10), dp(18), dp(10))
        }
        val progress = ProgressBar(this).apply {
            indeterminateTintList = ColorStateList.valueOf(Color.WHITE)
        }
        pill.addView(progress, LinearLayout.LayoutParams(dp(18), dp(18)))
        val tv = TextView(this).apply {
            text = getString(R.string.cd_progress)
            setTextColor(Color.WHITE)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
        }
        pill.addView(
            tv,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { marginStart = dp(10) }
        )
        container.addView(
            pill,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.WRAP_CONTENT,
                FrameLayout.LayoutParams.WRAP_CONTENT,
                Gravity.CENTER
            )
        )
        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            overlayWindowType(),
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT
        ).apply {
            gravity = Gravity.TOP or Gravity.CENTER_HORIZONTAL
            y = dp(90)
        }
        try {
            windowManager.addView(container, params)
            loadingOverlay = container
        } catch (_: Exception) {
        }
    }

    private fun hideLoadingOverlay() {
        removeViewSafe(loadingOverlay)
        loadingOverlay = null
    }

    // endregion

    // region 全屏双语译文悬浮层

    private fun showResultOverlay(result: TranslateResult) {
        hideResultOverlay()
        setBallVisible(false)

        val root = OverlayRoot(this).apply { setBackgroundColor(Color.parseColor("#0B1020")) }
        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(18), dp(46), dp(18), dp(32))
        }
        root.addView(
            column,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
        )

        // 标题栏
        val header = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        val title = TextView(this).apply {
            text = getString(R.string.cd_overlay_title)
            setTextColor(Color.WHITE)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 19f)
            typeface = Typeface.DEFAULT_BOLD
        }
        header.addView(
            title,
            LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        )
        val close = TextView(this).apply {
            text = getString(R.string.cd_overlay_close)
            setTextColor(Color.parseColor("#C7D2FE"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            setPadding(dp(16), dp(8), dp(4), dp(8))
            isClickable = true
            setOnClickListener {
                hideResultOverlay()
                showBall()
            }
        }
        header.addView(close)
        column.addView(
            header,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        )

        val engineLabel = getString(
            if (result.onlineFallback) R.string.engine_online else R.string.engine_offline
        )
        val sub = TextView(this).apply {
            text = getString(R.string.cd_overlay_blocks, result.blocks.size) + " · " + engineLabel
            setTextColor(Color.parseColor("#94A3B8"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
        }
        column.addView(
            sub,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                topMargin = dp(2)
                bottomMargin = dp(10)
            }
        )

        // 双语内容列表
        val scroll = ScrollView(this).apply {
            isFillViewport = true
            overScrollMode = View.OVER_SCROLL_NEVER
        }
        val list = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        for (block in result.blocks) {
            val card = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                background = roundedBg(
                    Color.parseColor("#161F38"),
                    dp(14).toFloat(),
                    dp(1),
                    Color.parseColor("#26314F")
                )
                setPadding(dp(14), dp(12), dp(14), dp(12))
            }
            val sourceView = TextView(this).apply {
                text = block.source
                setTextColor(Color.parseColor("#98A3C0"))
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
                setLineSpacing(0f, 1.18f)
            }
            val translationView = TextView(this).apply {
                text = block.translation
                setTextColor(Color.WHITE)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 17f)
                setLineSpacing(0f, 1.25f)
                setPadding(0, dp(6), 0, 0)
            }
            card.addView(sourceView)
            card.addView(translationView)
            list.addView(
                card,
                LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply { bottomMargin = dp(10) }
            )
        }
        scroll.addView(
            list,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT
            )
        )
        column.addView(scroll, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f))

        // 底部操作栏
        val footer = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(0, dp(10), 0, 0)
        }
        val lightBg = Color.parseColor("#EEF0FF")
        val lightFg = Color.parseColor("#312E81")
        footer.addView(
            pillButton(getString(R.string.cd_overlay_rescan), lightBg, lightFg) {
                hideResultOverlay()
                mainHandler.postDelayed({ startCapture() }, 80)
            },
            LinearLayout.LayoutParams(0, dp(44), 1f).apply { marginEnd = dp(5) }
        )
        footer.addView(
            pillButton(getString(R.string.cd_overlay_copy), lightBg, lightFg) {
                copyResult(result)
            },
            LinearLayout.LayoutParams(0, dp(44), 1f).apply {
                marginStart = dp(5)
                marginEnd = dp(5)
            }
        )
        footer.addView(
            pillButton(getString(R.string.cd_overlay_stop), Color.parseColor("#2B1B2E"), Color.parseColor("#FCA5A5")) {
                stopSelf()
            },
            LinearLayout.LayoutParams(0, dp(44), 1f).apply { marginStart = dp(5) }
        )
        column.addView(
            footer,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            )
        )

        root.isFocusableInTouchMode = true

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            overlayWindowType(),
            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS or
                WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM,
            PixelFormat.OPAQUE
        ).apply {
            gravity = Gravity.TOP or Gravity.START
        }
        try {
            windowManager.addView(root, params)
            resultOverlay = root
            root.requestFocus()
        } catch (e: Exception) {
            Toast.makeText(this, R.string.cd_capture_failed, Toast.LENGTH_SHORT).show()
            showBall()
        }
    }

    private fun hideResultOverlay() {
        removeViewSafe(resultOverlay)
        resultOverlay = null
    }

    /** 拦截返回键：关闭译文层而不是作用于底下的应用 */
    private inner class OverlayRoot(context: Context) : FrameLayout(context) {
        override fun dispatchKeyEvent(event: KeyEvent): Boolean {
            if (event.keyCode == KeyEvent.KEYCODE_BACK && event.action == KeyEvent.ACTION_UP) {
                hideResultOverlay()
                showBall()
                return true
            }
            return super.dispatchKeyEvent(event)
        }
    }

    private fun copyResult(result: TranslateResult) {
        val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        cm.setPrimaryClip(ClipData.newPlainText("bilingual", result.blocks.toPlainText()))
        Toast.makeText(this, R.string.cd_overlay_copied, Toast.LENGTH_SHORT).show()
    }

    private fun pillButton(label: String, bg: Int, fg: Int, onClick: () -> Unit): TextView {
        return TextView(this).apply {
            text = label
            setTextColor(fg)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
            gravity = Gravity.CENTER
            background = roundedBg(bg, dp(22).toFloat())
            isClickable = true
            isFocusable = true
            setOnClickListener { onClick() }
        }
    }

    // endregion

    // region 工具

    private fun overlayWindowType(): Int {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }
    }

    private fun roundedBg(fill: Int, radius: Float, strokeWidth: Int = 0, strokeColor: Int = 0): GradientDrawable {
        return GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            setColor(fill)
            cornerRadius = radius
            if (strokeWidth > 0) setStroke(strokeWidth, strokeColor)
        }
    }

    private fun removeViewSafe(view: View?) {
        if (view == null) return
        try {
            windowManager.removeView(view)
        } catch (_: Exception) {
        }
    }

    private fun dp(value: Int): Int =
        (value * resources.displayMetrics.density + 0.5f).toInt()

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            if (manager.getNotificationChannel(CHANNEL_ID) == null) {
                val channel = NotificationChannel(
                    CHANNEL_ID,
                    getString(R.string.cd_notification_channel),
                    NotificationManager.IMPORTANCE_LOW
                ).apply {
                    description = getString(R.string.cd_notification_text)
                    setShowBadge(false)
                }
                manager.createNotificationChannel(channel)
            }
        }
    }

    private fun buildNotification(): Notification {
        val contentIntent = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val stopIntent = PendingIntent.getService(
            this,
            1,
            Intent(this, ScreenTranslateService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_translate)
            .setColor(ContextCompat.getColor(this, R.color.primary))
            .setContentTitle(getString(R.string.cd_notification_title))
            .setContentText(getString(R.string.cd_notification_text))
            .setOngoing(true)
            .setContentIntent(contentIntent)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setForegroundServiceBehavior(NotificationCompat.FOREGROUND_SERVICE_IMMEDIATE)
            .addAction(0, getString(R.string.cd_notification_stop), stopIntent)
            .build()
    }

    override fun onDestroy() {
        stopping = true
        isRunning = false
        captureTimeout?.let { mainHandler.removeCallbacks(it) }
        captureTimeout = null
        lastFrame?.recycle()
        lastFrame = null
        hideLoadingOverlay()
        hideResultOverlay()
        removeViewSafe(ballView)
        ballView = null
        releaseProjection()
        scope.cancel()
        super.onDestroy()
    }

    // endregion
}
