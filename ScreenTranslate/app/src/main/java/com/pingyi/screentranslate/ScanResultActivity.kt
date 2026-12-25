package com.pingyi.screentranslate

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.pingyi.screentranslate.engine.BilingualBlock
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.ui.BilingualAdapter

class ScanResultActivity : AppCompatActivity() {

    companion object {
        const val EXTRA_SOURCES = "sources"
        const val EXTRA_TRANSLATIONS = "translations"
    }

    private lateinit var result: TranslateResult

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_scan_result)

        val sources = intent.getStringArrayListExtra(EXTRA_SOURCES) ?: arrayListOf()
        val translations = intent.getStringArrayListExtra(EXTRA_TRANSLATIONS) ?: arrayListOf()
        val blocks = ArrayList<BilingualBlock>()
        val count = minOf(sources.size, translations.size)
        for (i in 0 until count) {
            blocks.add(BilingualBlock(sources[i], translations[i]))
        }
        result = TranslateResult(blocks, false)

        val recycler: RecyclerView = findViewById(R.id.recycler)
        val emptyView: TextView = findViewById(R.id.tv_empty)
        val adapter = BilingualAdapter()
        recycler.layoutManager = LinearLayoutManager(this)
        recycler.adapter = adapter
        adapter.submit(blocks)
        emptyView.visibility = if (blocks.isEmpty()) View.VISIBLE else View.GONE

        findViewById<View>(R.id.btn_copy).setOnClickListener { showCopyDialog() }
        findViewById<View>(R.id.btn_share).setOnClickListener { shareResult() }
        findViewById<View>(R.id.btn_again).setOnClickListener { finish() }
    }

    private fun showCopyDialog() {
        if (result.isEmpty()) {
            Toast.makeText(this, R.string.copy_empty, Toast.LENGTH_SHORT).show()
            return
        }
        val options = arrayOf(
            getString(R.string.copy_translation),
            getString(R.string.copy_original),
            getString(R.string.copy_bilingual)
        )
        MaterialAlertDialogBuilder(this)
            .setTitle(R.string.copy_title)
            .setItems(options) { _, which ->
                val text = when (which) {
                    0 -> result.toTranslationText()
                    1 -> result.toSourceText()
                    else -> result.toPlainText()
                }
                val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                cm.setPrimaryClip(ClipData.newPlainText(getString(R.string.app_name), text))
                val toastRes = when (which) {
                    0 -> R.string.copied_translation
                    1 -> R.string.copied_original
                    else -> R.string.copied_bilingual
                }
                Toast.makeText(this, toastRes, Toast.LENGTH_SHORT).show()
            }
            .setNegativeButton(R.string.cancel, null)
            .show()
    }

    private fun shareResult() {
        if (result.isEmpty()) return
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, result.toPlainText())
        }
        startActivity(Intent.createChooser(intent, getString(R.string.share_title)))
    }
}
