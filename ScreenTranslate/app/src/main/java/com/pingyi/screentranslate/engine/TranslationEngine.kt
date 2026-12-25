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

    /** 译文缓存：相同原文直接复用，保证多次截屏译文一致并减少等待 */
    private val cache = object : LinkedHashMap<String, String>(256, 0.75f, true) {
        override fun removeEldestEntry(eldest: MutableMap.MutableEntry<String, String>?): Boolean = size > 500
    }

    private fun mlKitAvailable(): Boolean = System.currentTimeMillis() >= mlKitBlockedUntil

    private fun cacheKey(src: String, dst: String, text: String): String = "$src>$dst|$text"

    private fun cacheGet(key: String): String? = synchronized(cache) { cache[key] }

    private fun cachePut(key: String, value: String) {
        synchronized(cache) { cache[key] = value }
    }

    /** 含中文则按中译英处理，否则按英译中处理 */
    fun detectChinese(text: String): Boolean = text.count { OcrEngine.isCjkLetter(it) } >= 2

    suspend fun translateText(context: Context, text: String, mode: LangMode): TranslateResult {
        val blocks = text.split(Regex("\\n\\s*\\n"))
            .map { joinLines(it.split("\\n")) }
            .filter { it.isNotEmpty() }
            .map { BilingualBlock(it, "") }
        return translate(context, blocks, mode)
    }

    /** 段落内换行合并：中文直接拼接，英文补空格，处理行尾断词连字符 */
    private fun joinLines(lines: List<String>): String {
        val sb = StringBuilder()
        for (raw in lines) {
            val line = raw.trim()
            if (line.isEmpty()) continue
            if (sb.isNotEmpty()) {
                val prev = sb[sb.length - 1]
                val next = line[0]
                val prevCjk = OcrEngine.isCjkLetter(prev)
                val nextCjk = OcrEngine.isCjkLetter(next)
                if (prev == '-' && sb.length >= 2 && sb[sb.length - 2].isLetter() && next.isLowerCase()) {
                    sb.setLength(sb.length - 1)
                } else if (prevCjk && nextCjk) {
                    // 中文换行直接拼接
                } else {
                    sb.append(' ')
                }
            }
            sb.append(line)
        }
        return sb.toString().trim()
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
            val zhToEn = resolveToEnglish(b.source, mode)
            val src = if (zhToEn) "zh-CN" else "en"
            val dst = if (zhToEn) "en" else "zh-CN"
            val key = cacheKey(src, dst, b.source)
            var tr = cacheGet(key)
            if (tr == null) {
                tr = OnlineTranslator.translate(b.source, src, dst)
                if (tr.isNotBlank()) cachePut(key, tr)
            }
            BilingualBlock(b.source, tr.ifBlank { b.source }, b.box)
        }
        return TranslateResult(out, true)
    }

    private fun resolveToEnglish(source: String, mode: LangMode): Boolean = when (mode) {
        LangMode.ZH_TO_EN -> true
        LangMode.EN_TO_ZH -> false
        LangMode.AUTO -> detectChinese(source)
    }

    private suspend fun translateWithMlKit(
        blocks: List<BilingualBlock>,
        mode: LangMode
    ): List<BilingualBlock> {
        val zhToEn = ArrayList<Int>()
        val enToZh = ArrayList<Int>()
        blocks.forEachIndexed { i, b ->
            if (resolveToEnglish(b.source, mode)) zhToEn.add(i) else enToZh.add(i)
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
        // 去重 + 命中缓存
        val pending = LinkedHashSet<String>()
        for (idx in indices) {
            val source = blocks[idx].source
            val key = cacheKey(srcLang, dstLang, source)
            val cached = cacheGet(key)
            if (cached != null) {
                out[idx] = cached
            } else {
                pending.add(source)
            }
        }
        if (pending.isEmpty()) return

        val options = TranslatorOptions.Builder()
            .setSourceLanguage(srcLang)
            .setTargetLanguage(dstLang)
            .build()
        val translator = Translation.getClient(options)
        val translated = LinkedHashMap<String, String>()
        try {
            translator.downloadModelIfNeeded(DownloadConditions.Builder().build()).await()
            for (text in pending) {
                val tr = translator.translate(text).await().trim()
                if (tr.isNotEmpty()) {
                    translated[text] = tr
                    cachePut(cacheKey(srcLang, dstLang, text), tr)
                }
            }
        } finally {
            try {
                translator.close()
            } catch (_: Exception) {
            }
        }
        for (idx in indices) {
            out[idx] = translated[blocks[idx].source]
        }
    }
}
