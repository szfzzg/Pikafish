package com.pingyi.screentranslate.engine

import android.content.Context
import android.graphics.Rect
import com.google.mlkit.common.model.DownloadConditions
import com.google.mlkit.nl.translate.TranslateLanguage
import com.google.mlkit.nl.translate.Translation
import com.google.mlkit.nl.translate.TranslatorOptions

enum class LangMode { ZH_TO_EN, EN_TO_ZH, AUTO }

data class BilingualBlock(
    val source: String,
    val translation: String,
    val box: Rect? = null
)

data class TranslateResult(
    val blocks: List<BilingualBlock>,
    val onlineFallback: Boolean
) {
    fun isEmpty(): Boolean = blocks.isEmpty()

    /** 双语对照：每段「原文\n译文」，段间空行 */
    fun toPlainText(): String = blocks.joinToString("\n\n") { "${it.source}\n${it.translation}" }

    /** 仅原文 */
    fun toSourceText(): String = blocks.joinToString("\n") { it.source }

    /** 仅译文 */
    fun toTranslationText(): String = blocks.joinToString("\n") { it.translation }
}

object TranslationEngine {

    @Volatile
    private var mlKitBlockedUntil = 0L
    private const val BLOCK_COOLDOWN_MS = 10 * 60 * 1000L

    private fun mlKitAvailable(): Boolean = System.currentTimeMillis() >= mlKitBlockedUntil

    fun detectChinese(text: String): Boolean {
        val letters = text.count { it.isLetter() }
        if (letters == 0) return false
        val cjk = text.count { it.code in 0x4E00..0x9FFF || it.code in 0x3400..0x4DBF }
        return cjk * 2 >= letters
    }

    suspend fun translateText(context: Context, text: String, mode: LangMode): TranslateResult {
        val blocks = text.split(Regex("\n+"))
            .map { it.trim() }
            .filter { it.isNotEmpty() }
            .map { BilingualBlock(it, "") }
        return translate(context, blocks, mode)
    }

    suspend fun translateOcrBlocks(
        context: Context,
        ocrBlocks: List<OcrBlock>,
        mode: LangMode
    ): TranslateResult {
        val blocks = ocrBlocks
            .filter { OcrEngine.isTranslatable(it.text) }
            .map { BilingualBlock(it.text, "", it.box) }
        return translate(context, blocks, mode)
    }

    private suspend fun translate(
        context: Context,
        blocks: List<BilingualBlock>,
        mode: LangMode
    ): TranslateResult {
        if (blocks.isEmpty()) return TranslateResult(emptyList(), false)

        if (mlKitAvailable()) {
            try {
                return TranslateResult(translateWithMlKit(blocks, mode), false)
            } catch (_: Exception) {
                mlKitBlockedUntil = System.currentTimeMillis() + BLOCK_COOLDOWN_MS
            }
        }

        // 在线回退
        val out = blocks.map { b ->
            val zhToEn = when (mode) {
                LangMode.ZH_TO_EN -> true
                LangMode.EN_TO_ZH -> false
                LangMode.AUTO -> detectChinese(b.source)
            }
            val src = if (zhToEn) "zh-CN" else "en"
            val dst = if (zhToEn) "en" else "zh-CN"
            val tr = OnlineTranslator.translate(b.source, src, dst)
            BilingualBlock(b.source, tr.ifBlank { b.source }, b.box)
        }
        return TranslateResult(out, true)
    }

    private suspend fun translateWithMlKit(
        blocks: List<BilingualBlock>,
        mode: LangMode
    ): List<BilingualBlock> {
        val zhToEn = ArrayList<Int>()
        val enToZh = ArrayList<Int>()
        blocks.forEachIndexed { i, b ->
            val toEn = when (mode) {
                LangMode.ZH_TO_EN -> true
                LangMode.EN_TO_ZH -> false
                LangMode.AUTO -> detectChinese(b.source)
            }
            if (toEn) zhToEn.add(i) else enToZh.add(i)
        }
        val out = arrayOfNulls<String>(blocks.size)
        if (zhToEn.isNotEmpty()) {
            translateGroup(blocks, zhToEn, TranslateLanguage.CHINESE, TranslateLanguage.ENGLISH, out)
        }
        if (enToZh.isNotEmpty()) {
            translateGroup(blocks, enToZh, TranslateLanguage.ENGLISH, TranslateLanguage.CHINESE, out)
        }
        return blocks.mapIndexed { i, b ->
            val tr = out[i]?.trim().orEmpty()
            BilingualBlock(b.source, tr.ifBlank { b.source }, b.box)
        }
    }

    private suspend fun translateGroup(
        blocks: List<BilingualBlock>,
        indices: List<Int>,
        srcLang: String,
        dstLang: String,
        out: Array<String?>
    ) {
        val options = TranslatorOptions.Builder()
            .setSourceLanguage(srcLang)
            .setTargetLanguage(dstLang)
            .build()
        val translator = Translation.getClient(options)
        try {
            translator.downloadModelIfNeeded(DownloadConditions.Builder().build()).await()
            for (idx in indices) {
                val tr = translator.translate(blocks[idx].source).await()
                out[idx] = tr
            }
        } finally {
            try {
                translator.close()
            } catch (_: Exception) {
            }
        }
    }
}
