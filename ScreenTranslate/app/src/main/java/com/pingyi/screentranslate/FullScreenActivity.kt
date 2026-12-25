package com.pingyi.screentranslate

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.view.inputmethod.InputMethodManager
import android.widget.AdapterView
import android.widget.ArrayAdapter
import android.widget.Button
import android.widget.EditText
import android.widget.Spinner
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.pingyi.screentranslate.engine.LangMode
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.engine.TranslationEngine
import com.pingyi.screentranslate.ui.BilingualAdapter
import kotlinx.coroutines.launch

class FullScreenActivity : AppCompatActivity() {

    private lateinit var etInput: EditText
    private lateinit var spinnerLang: Spinner
    private lateinit var tvStatus: TextView
    private lateinit var btnTranslate: Button
    private lateinit var adapter: BilingualAdapter
    private var lastResult: TranslateResult? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_full_screen)

        etInput = findViewById(R.id.et_input)
        spinnerLang = findViewById(R.id.spinner_lang)
        tvStatus = findViewById(R.id.tv_status)
        btnTranslate = findViewById(R.id.btn_translate)
        val recycler: RecyclerView = findViewById(R.id.recycler)

        adapter = BilingualAdapter()
        recycler.layoutManager = LinearLayoutManager(this)
        recycler.adapter = adapter

        val labels = listOf(
            getString(R.string.fullscreen_lang_zh),
            getString(R.string.fullscreen_lang_en),
            getString(R.string.fullscreen_lang_auto)
        )
        spinnerLang.adapter = ArrayAdapter(
            this,
            android.R.layout.simple_spinner_item,
            labels
        ).apply {
            setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item)
        }

        btnTranslate.setOnClickListener { doTranslate() }
        findViewById<View>(R.id.btn_copy).setOnClickListener { showCopyDialog() }
        findViewById<View>(R.id.btn_share).setOnClickListener { shareResult() }
    }

    private fun currentMode(): LangMode = when (spinnerLang.selectedItemPosition) {
        0 -> LangMode.EN_TO_ZH
        1 -> LangMode.ZH_TO_EN
        else -> LangMode.AUTO
    }

    private fun doTranslate() {
        val text = etInput.text?.toString()?.trim().orEmpty()
        if (text.isEmpty()) {
            Toast.makeText(this, R.string.fullscreen_empty, Toast.LENGTH_SHORT).show()
            return
        }
        hideKeyboard()
        btnTranslate.isEnabled = false
        tvStatus.text = getString(R.string.fullscreen_translating)
        lifecycleScope.launch {
            try {
                val result = TranslationEngine.translateText(this@FullScreenActivity, text, currentMode())
                lastResult = result
                adapter.submit(result.blocks)
                tvStatus.text = if (result.onlineFallback) "已完成（在线翻译）" else "翻译完成"
            } catch (_: Exception) {
                tvStatus.text = getString(R.string.error_translate_failed)
            } finally {
                btnTranslate.isEnabled = true
            }
        }
    }

    private fun hideKeyboard() {
        val imm = getSystemService(Context.INPUT_METHOD_SERVICE) as InputMethodManager
        imm.hideSoftInputFromWindow(etInput.windowToken, 0)
    }

    private fun showCopyDialog() {
        val result = lastResult
        if (result == null || result.isEmpty()) {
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
                copyToClipboard(text)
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

    private fun copyToClipboard(text: String) {
        val cm = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
        cm.setPrimaryClip(ClipData.newPlainText(getString(R.string.app_name), text))
    }

    private fun shareResult() {
        val result = lastResult
        if (result == null || result.isEmpty()) {
            Toast.makeText(this, R.string.copy_empty, Toast.LENGTH_SHORT).show()
            return
        }
        val intent = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, result.toPlainText())
        }
        startActivity(Intent.createChooser(intent, getString(R.string.share_title)))
    }
}
