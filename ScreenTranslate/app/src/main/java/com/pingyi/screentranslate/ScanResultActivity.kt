package com.pingyi.screentranslate

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.core.view.WindowCompat
import androidx.recyclerview.widget.LinearLayoutManager
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.pingyi.screentranslate.databinding.ActivityScanResultBinding
import com.pingyi.screentranslate.engine.BilingualBlock
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.engine.toPlainText
import com.pingyi.screentranslate.engine.toSourceText
import com.pingyi.screentranslate.engine.toTranslationText
import com.pingyi.screentranslate.ui.BilingualAdapter
import com.pingyi.screentranslate.util.BitmapUtils
import java.io.File

class ScanResultActivity : AppCompatActivity() {

    companion object {
        private const val EXTRA_IMAGE_PATH = "image_path"
        private const val EXTRA_SOURCES = "sources"
        private const val EXTRA_TRANSLATIONS = "translations"
        private const val EXTRA_ONLINE = "online"

        fun createIntent(context: Context, imagePath: String?, result: TranslateResult): Intent {
            return Intent(context, ScanResultActivity::class.java).apply {
                putExtra(EXTRA_IMAGE_PATH, imagePath)
                putStringArrayListExtra(EXTRA_SOURCES, ArrayList(result.blocks.map { it.source }))
                putStringArrayListExtra(EXTRA_TRANSLATIONS, ArrayList(result.blocks.map { it.translation }))
                putExtra(EXTRA_ONLINE, result.onlineFallback)
            }
        }
    }

    private lateinit var binding: ActivityScanResultBinding
    private lateinit var adapter: BilingualAdapter
    private var blocks: List<BilingualBlock> = emptyList()

    @Suppress("DEPRECATION")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityScanResultBinding.inflate(layoutInflater)
        setContentView(binding.root)

        window.statusBarColor = ContextCompat.getColor(this, R.color.bg)
        WindowCompat.getInsetsController(window, window.decorView).isAppearanceLightStatusBars = true

        val sources = intent.getStringArrayListExtra(EXTRA_SOURCES).orEmpty()
        val translations = intent.getStringArrayListExtra(EXTRA_TRANSLATIONS).orEmpty()
        blocks = sources.indices.map { index ->
            BilingualBlock(sources[index], translations.getOrElse(index) { "" })
        }

        adapter = BilingualAdapter(dark = false)
        binding.rvBlocks.layoutManager = LinearLayoutManager(this)
        binding.rvBlocks.adapter = adapter
        adapter.submit(blocks)

        val engineLabel = getString(
            if (intent.getBooleanExtra(EXTRA_ONLINE, false)) R.string.engine_online else R.string.engine_offline
        )
        binding.tvMeta.text = getString(R.string.scan_result_meta, blocks.size, engineLabel)

        val path = intent.getStringExtra(EXTRA_IMAGE_PATH)
        val preview = if (!path.isNullOrEmpty()) BitmapUtils.decodeFileSampled(path, 1080) else null
        if (preview != null) {
            binding.ivPreview.setImageBitmap(preview)
        } else {
            binding.previewCard.visibility = View.GONE
        }

        binding.btnBack.setOnClickListener { finish() }
        binding.btnRescan.setOnClickListener { finish() }
        binding.btnCopy.setOnClickListener { showCopyChoice() }
        binding.btnShare.setOnClickListener { shareAll() }
    }

    override fun onDestroy() {
        super.onDestroy()
        intent.getStringExtra(EXTRA_IMAGE_PATH)?.let { path ->
            try {
                val file = File(path)
                if (file.exists() && file.parentFile?.absolutePath == cacheDir.absolutePath && file.name.startsWith("scan_")) {
                    file.delete()
                }
            } catch (_: Exception) {
            }
        }
    }

    private fun showCopyChoice() {
        if (blocks.isEmpty()) return
        val items = arrayOf(
            getString(R.string.copy_translation),
            getString(R.string.copy_original),
            getString(R.string.copy_bilingual)
        )
        MaterialAlertDialogBuilder(this)
            .setTitle(R.string.copy_choice_title)
            .setItems(items) { _, which ->
                when (which) {
                    0 -> copyText(blocks.toTranslationText(), R.string.copied_translation)
                    1 -> copyText(blocks.toSourceText(), R.string.copied_original)
                    else -> copyText(blocks.toPlainText(), R.string.scan_copied)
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
        if (blocks.isEmpty()) return
        val send = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, blocks.toPlainText())
        }
        startActivity(Intent.createChooser(send, getString(R.string.share_chooser)))
    }
}
