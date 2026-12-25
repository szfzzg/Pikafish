package com.pingyi.screentranslate

import android.Manifest
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Color
import android.media.projection.MediaProjectionManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.View
import android.view.inputmethod.InputMethodManager
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.WindowInsetsControllerCompat
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.pingyi.screentranslate.databinding.ActivityFullScreenBinding
import com.pingyi.screentranslate.engine.BilingualBlock
import com.pingyi.screentranslate.engine.LangMode
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.engine.TranslationEngine
import com.pingyi.screentranslate.engine.toPlainText
import com.pingyi.screentranslate.engine.toSourceText
import com.pingyi.screentranslate.engine.toTranslationText
import com.pingyi.screentranslate.service.ScreenTranslateService
import com.pingyi.screentranslate.ui.BilingualAdapter
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class FullScreenActivity : AppCompatActivity() {

    companion object {
        private const val PREFS = "pingyi_prefs"
        private const val KEY_MODE = "mode"
        private const val KEY_SCALE = "text_scale"
        private const val KEY_NOTIF_ASKED = "notif_asked"
    }

    private lateinit var binding: ActivityFullScreenBinding
    private lateinit var adapter: BilingualAdapter
    private val prefs by lazy { getSharedPreferences(PREFS, MODE_PRIVATE) }

    private var currentMode = LangMode.AUTO
    private var currentBlocks: List<BilingualBlock> = emptyList()
    private var textScale = 1f
    private var translating = false
    private var inResult = false
    private var pendingOverlayStart = false

    private val overlaySettingsLauncher =
        registerForActivityResult(ActivityResultContracts.StartActivityForResult()) {
            // 返回后由 onResume 检查权限并继续
        }

    private val notificationPermissionLauncher =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) {
            launchScreenCaptureConsent()
        }

    private val screenCaptureLauncher =
        registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { result ->
            val data = result.data
            if (result.resultCode == RESULT_OK && data != null) {
                startFloatService(result.resultCode, data)
            } else {
                Toast.makeText(this, R.string.screen_capture_denied, Toast.LENGTH_SHORT).show()
            }
        }

    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityFullScreenBinding.inflate(layoutInflater)
        setContentView(binding.root)

        window.statusBarColor = ContextCompat.getColor(this, R.color.bg)
        WindowCompat.getInsetsController(window, window.decorView).isAppearanceLightStatusBars = true

        adapter = BilingualAdapter(dark = true, scale = 1f)
        binding.rvResult.layoutManager = LinearLayoutManager(this)
        binding.rvResult.adapter = adapter

        textScale = prefs.getFloat(KEY_SCALE, 1f)
        currentMode = runCatching {
            LangMode.valueOf(prefs.getString(KEY_MODE, LangMode.AUTO.name) ?: LangMode.AUTO.name)
        }.getOrDefault(LangMode.AUTO)

        setupModeGroup()
        setupListeners()
        setupBackHandling()
        updateFloatButton()

        handleIncomingIntent(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleIncomingIntent(intent)
    }

    override fun onResume() {
        super.onResume()
        updateFloatButton()
        if (pendingOverlayStart) {
            pendingOverlayStart = false
            if (Settings.canDrawOverlays(this)) requestScreenCapture()
        }
    }

    private fun setupModeGroup() {
        binding.modeGroup.check(
            when (currentMode) {
                LangMode.EN_TO_ZH -> R.id.btnModeEnZh
                LangMode.ZH_TO_EN -> R.id.btnModeZhEn
                LangMode.AUTO -> R.id.btnModeAuto
            }
        )
        binding.modeGroup.addOnButtonCheckedListener { _, checkedId, isChecked ->
            if (!isChecked) return@addOnButtonCheckedListener
            currentMode = when (checkedId) {
                R.id.btnModeEnZh -> LangMode.EN_TO_ZH
                R.id.btnModeZhEn -> LangMode.ZH_TO_EN
                else -> LangMode.AUTO
            }
            prefs.edit().putString(KEY_MODE, currentMode.name).apply()
        }
    }

    private fun setupListeners() {
        binding.btnBack.setOnClickListener { finish() }
        binding.btnPaste.setOnClickListener { pasteFromClipboard() }
        binding.btnClear.setOnClickListener { binding.etInput.setText("") }
        binding.btnTranslate.setOnClickListener { startTranslation(binding.etInput.text.toString()) }

        binding.btnFloat.setOnClickListener { toggleFloatService() }
        binding.btnStartFloat.setOnClickListener { toggleFloatService() }

        binding.btnResultBack.setOnClickListener { exitResultMode() }
        binding.btnResultEdit.setOnClickListener { exitResultMode() }
        binding.btnCopy.setOnClickListener { showCopyChoice() }
        binding.btnShare.setOnClickListener { shareAll() }
        binding.btnFontDec.setOnClickListener { changeFontScale(-0.1f) }
        binding.btnFontInc.setOnClickListener { changeFontScale(0.1f) }
    }

    private fun setupBackHandling() {
        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                if (inResult) exitResultMode() else finish()
            }
        })
    }

    private fun handleIncomingIntent(intent: Intent?) {
        val text = extractIncomingText(intent)?.trim()
        if (text.isNullOrEmpty()) return
        binding.etInput.setText(text)
        binding.etInput.setSelection(binding.etInput.text.length)
        startTranslation(text)
    }

    private fun extractIncomingText(intent: Intent?): String? {
        if (intent == null) return null
        return when (intent.action) {
            Intent.ACTION_SEND -> {
                @Suppress("DEPRECATION")
                intent.getCharSequenceExtra(Intent.EXTRA_TEXT)?.toString()
            }
            Intent.ACTION_PROCESS_TEXT -> {
                @Suppress("DEPRECATION")
                intent.getCharSequenceExtra(Intent.EXTRA_PROCESS_TEXT)?.toString()
            }
            else -> null
        }
    }

    private fun pasteFromClipboard() {
        val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        val text = cm.primaryClip?.takeIf { it.itemCount > 0 }
            ?.getItemAt(0)?.coerceToText(this)?.toString()
        if (text.isNullOrBlank()) {
            Toast.makeText(this, R.string.clipboard_empty, Toast.LENGTH_SHORT).show()
        } else {
            binding.etInput.setText(text)
            binding.etInput.setSelection(binding.etInput.text.length)
        }
    }

    private fun startTranslation(raw: String) {
        val text = raw.trim()
        if (text.isEmpty()) {
            Toast.makeText(this, R.string.input_empty, Toast.LENGTH_SHORT).show()
            return
        }
        if (translating) return
        translating = true
        hideKeyboard()
        binding.btnTranslate.isEnabled = false
        binding.btnTranslate.text = getString(R.string.btn_translating)

        lifecycleScope.launch {
            try {
                val mode = currentMode
                val result = withContext(Dispatchers.Default) {
                    TranslationEngine.translateText(text, mode)
                }
                if (result.blocks.isNotEmpty()) {
                    showResult(result, mode)
                }
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                Toast.makeText(this@FullScreenActivity, R.string.translate_failed, Toast.LENGTH_SHORT).show()
            } finally {
                translating = false
                binding.btnTranslate.isEnabled = true
                binding.btnTranslate.text = getString(R.string.btn_translate)
            }
        }
    }

    private fun showResult(result: TranslateResult, mode: LangMode) {
        currentBlocks = result.blocks
        adapter.setScale(textScale)
        adapter.submit(result.blocks)
        val dirLabel = getString(
            when (mode) {
                LangMode.AUTO -> R.string.mode_auto
                LangMode.EN_TO_ZH -> R.string.mode_en_zh
                LangMode.ZH_TO_EN -> R.string.mode_zh_en
            }
        )
        val engineLabel = getString(
            if (result.onlineFallback) R.string.engine_online else R.string.engine_offline
        )
        binding.tvResultSub.text = "$dirLabel · $engineLabel"
        binding.editContainer.visibility = View.GONE
        binding.resultContainer.visibility = View.VISIBLE
        binding.rvResult.scrollToPosition(0)
        inResult = true
        enterImmersive()
        binding.resultContainer.post { if (inResult) enterImmersive() }
    }

    private fun exitResultMode() {
        if (!inResult) return
        inResult = false
        binding.resultContainer.visibility = View.GONE
        binding.editContainer.visibility = View.VISIBLE
        WindowCompat.getInsetsController(window, window.decorView).apply {
            show(WindowInsetsCompat.Type.systemBars())
            isAppearanceLightStatusBars = true
        }
        restoreLightStatusBar()
    }

    @Suppress("DEPRECATION")
    private fun enterImmersive() {
        WindowCompat.getInsetsController(window, window.decorView).apply {
            hide(WindowInsetsCompat.Type.systemBars())
            systemBarsBehavior = WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            isAppearanceLightStatusBars = false
        }
        window.statusBarColor = Color.parseColor("#0B1020")
    }

    @Suppress("DEPRECATION")
    private fun restoreLightStatusBar() {
        window.statusBarColor = ContextCompat.getColor(this, R.color.bg)
        WindowCompat.getInsetsController(window, window.decorView).isAppearanceLightStatusBars = true
    }

    private fun hideKeyboard() {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        imm.hideSoftInputFromWindow(binding.etInput.windowToken, 0)
        binding.etInput.clearFocus()
    }

    private fun changeFontScale(delta: Float) {
        textScale = (textScale + delta).coerceIn(0.8f, 1.6f)
        prefs.edit().putFloat(KEY_SCALE, textScale).apply()
        adapter.setScale(textScale)
    }

    private fun showCopyChoice() {
        if (currentBlocks.isEmpty()) return
        val items = arrayOf(
            getString(R.string.copy_translation),
            getString(R.string.copy_original),
            getString(R.string.copy_bilingual)
        )
        MaterialAlertDialogBuilder(this)
            .setTitle(R.string.copy_choice_title)
            .setItems(items) { _, which ->
                when (which) {
                    0 -> copyText(currentBlocks.toTranslationText(), R.string.copied_translation)
                    1 -> copyText(currentBlocks.toSourceText(), R.string.copied_original)
                    else -> copyText(currentBlocks.toPlainText(), R.string.result_copied)
                }
            }
            .show()
    }

    private fun copyText(text: String, toastRes: Int) {
        val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        cm.setPrimaryClip(ClipData.newPlainText("translation", text))
        Toast.makeText(this, toastRes, Toast.LENGTH_SHORT).show()
    }

    private fun shareAll() {
        if (currentBlocks.isEmpty()) return
        val send = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, currentBlocks.toPlainText())
        }
        startActivity(Intent.createChooser(send, getString(R.string.share_chooser)))
    }

    private fun updateFloatButton() {
        val running = ScreenTranslateService.isRunning
        binding.btnStartFloat.text = getString(
            if (running) R.string.btn_float_running else R.string.btn_start_float
        )
    }

    private fun toggleFloatService() {
        if (ScreenTranslateService.isRunning) {
            stopService(Intent(this, ScreenTranslateService::class.java))
            Toast.makeText(this, R.string.float_stopped, Toast.LENGTH_SHORT).show()
            binding.btnStartFloat.postDelayed({ updateFloatButton() }, 300)
            return
        }
        if (!Settings.canDrawOverlays(this)) {
            MaterialAlertDialogBuilder(this)
                .setTitle(R.string.float_permission_title)
                .setMessage(R.string.float_permission_msg)
                .setNegativeButton(R.string.cancel, null)
                .setPositiveButton(R.string.go_settings) { _, _ ->
                    pendingOverlayStart = true
                    overlaySettingsLauncher.launch(
                        Intent(
                            Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                            Uri.parse("package:$packageName")
                        )
                    )
                }
                .show()
            return
        }
        requestScreenCapture()
    }

    private fun requestScreenCapture() {
        if (Build.VERSION.SDK_INT >= 33 &&
            ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED &&
            !prefs.getBoolean(KEY_NOTIF_ASKED, false)
        ) {
            prefs.edit().putBoolean(KEY_NOTIF_ASKED, true).apply()
            notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
        } else {
            launchScreenCaptureConsent()
        }
    }

    private fun launchScreenCaptureConsent() {
        val mpm = getSystemService(Context.MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
        try {
            screenCaptureLauncher.launch(mpm.createScreenCaptureIntent())
        } catch (e: Exception) {
            Toast.makeText(this, R.string.float_start_failed, Toast.LENGTH_SHORT).show()
        }
    }

    private fun startFloatService(resultCode: Int, data: Intent) {
        val svc = Intent(this, ScreenTranslateService::class.java).apply {
            action = ScreenTranslateService.ACTION_START
            putExtra(ScreenTranslateService.EXTRA_RESULT_CODE, resultCode)
            putExtra(ScreenTranslateService.EXTRA_RESULT_DATA, data)
        }
        try {
            ContextCompat.startForegroundService(this, svc)
            Toast.makeText(this, R.string.float_started, Toast.LENGTH_LONG).show()
            binding.btnStartFloat.postDelayed({ updateFloatButton() }, 500)
        } catch (e: Exception) {
            Toast.makeText(this, R.string.float_start_failed, Toast.LENGTH_SHORT).show()
        }
    }
}
