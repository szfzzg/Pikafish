package com.pingyi.screentranslate.engine

import android.graphics.Rect
import com.google.mlkit.common.model.DownloadConditions
import com.google.mlkit.nl.translate.TranslateLanguage
import com.google.mlkit.nl.translate.Translation
import com.google.mlkit.nl.translate.Translator
import com.google.mlkit.nl.translate.TranslatorOptions
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.util.concurrent.ConcurrentHashMap

/** 翻译语言方向 */
enum class LangMode { AUTO, EN_TO_ZH, ZH_TO_EN }

data class BilingualBlock(
    val source: String,
    val translation: String,
    val box: Rect? = null
)

data class TranslateResult(
    val blocks: List<BilingualBlock>,
    val onlineFallback: Boolean
)

/** 双语对照文本：原文 + 译文 */
fun List<BilingualBlock>.toPlainText(): String =
    joinToString("\n\n") { "${it.source}\n${it.translation}" }

/** 仅原文 */
fun List<BilingualBlock>.toSourceText(): String =
    joinToString("\n") { it.source }

/** 仅译文 */
fun List<BilingualBlock>.toTranslationText(): String =
    joinToString("\n") { it.translation }

/**
 * 翻译核心：
 * 优先使用 ML Kit 端侧离线翻译（首次自动下载中/英模型）；
 * 当设备无法访问 Google 模型服务或离线翻译失败时，自动回退到在线翻译。
 */
object TranslationEngine {

    private const val MLKIT_BLOCK_COOLDOWN_MS = 10 * 60_000L
    private const val MLKIT_CHUNK_LIMIT = 1800

    private val translators = HashMap<String, Translator>()
    private val mlKitBlockedUntil = ConcurrentHashMap<String, Long>()

    private val downloadConditions: DownloadConditions by lazy {
        // 不附加 Wi-Fi / 充电条件，允许立即下载模型
        DownloadConditions.Builder().build()
    }

    @Synchronized
    private fun getTranslator(source: String, target: String): Translator {
        val key = "$source->$target"
        return translators.getOrPut(key) {
            Translation.getClient(
                TranslatorOptions.Builder()
                    .setSourceLanguage(source)
                    .setTargetLanguage(target)
                    .build()
            )
        }
    }

    /** 判断一段文本是否以中文为主（含中文且中文字符数不少于拉丁字母数） */
    fun isMostlyChinese(text: String): Boolean {
        var cjk = 0
        var latin = 0
        for (ch in text) {
            when {
                ch.code in 0x4E00..0x9FFF || ch.code in 0x3400..0x4DBF -> cjk++
                ch in 'a'..'z' || ch in 'A'..'Z' -> latin++
            }
        }
        return cjk > 0 && cjk >= latin
    }

    /** 返回 (源语言, 目标语言)，使用 ML Kit 语言代码 */
    private fun resolveLanguages(text: String, mode: LangMode): Pair<String, String> {
        val sourceIsChinese = when (mode) {
            LangMode.EN_TO_ZH -> false
            LangMode.ZH_TO_EN -> true
            LangMode.AUTO -> isMostlyChinese(text)
        }
        return if (sourceIsChinese) {
            TranslateLanguage.CHINESE to TranslateLanguage.ENGLISH
        } else {
            TranslateLanguage.ENGLISH to TranslateLanguage.CHINESE
        }
    }

    private fun splitParagraphs(text: String): List<String> =
        text.replace("\r\n", "\n")
            .replace('\r', '\n')
            .split('\n')
            .map { it.trim() }
            .filter { it.isNotEmpty() }

    private fun chunkText(text: String, maxLen: Int): List<String> {
        if (text.length <= maxLen) return listOf(text)
        val sentences = ArrayList<String>()
        val current = StringBuilder()
        for (ch in text) {
            current.append(ch)
            if (ch in "。！？!?.;；\n") {
                sentences.add(current.toString())
                current.setLength(0)
            }
        }
        if (current.isNotEmpty()) sentences.add(current.toString())

        val chunks = ArrayList<String>()
        val sb = StringBuilder()
        for (sentence in sentences) {
            if (sentence.length > maxLen) {
                if (sb.isNotEmpty()) {
                    chunks.add(sb.toString())
                    sb.setLength(0)
                }
                var i = 0
                while (i < sentence.length) {
                    val end = minOf(i + maxLen, sentence.length)
                    chunks.add(sentence.substring(i, end))
                    i = end
                }
            } else {
                if (sb.length + sentence.length > maxLen && sb.isNotEmpty()) {
                    chunks.add(sb.toString())
                    sb.setLength(0)
                }
                sb.append(sentence)
            }
        }
        if (sb.isNotEmpty()) chunks.add(sb.toString())
        return chunks.map { it.trim() }.filter { it.isNotEmpty() }
    }

    private suspend fun translateByMlKit(text: String, source: String, target: String): String {
        val key = "$source->$target"
        val blockedUntil = mlKitBlockedUntil[key] ?: 0L
        if (System.currentTimeMillis() < blockedUntil) {
            throw IllegalStateException("ML Kit temporarily unavailable")
        }
        try {
            val translator = getTranslator(source, target)
            translator.downloadModelIfNeeded(downloadConditions).awaitTask()
            val chunks = chunkText(text, MLKIT_CHUNK_LIMIT)
            val joined = StringBuilder()
            for (chunk in chunks) {
                val part = translator.translate(chunk).awaitTask()
                if (joined.isNotEmpty()) {
                    joined.append(if (target == TranslateLanguage.CHINESE) "" else " ")
                }
                joined.append(part)
            }
            val out = joined.toString().trim()
            if (out.isEmpty()) throw IllegalStateException("Empty ML Kit result")
            return out
        } catch (e: CancellationException) {
            throw e
        } catch (e: Exception) {
            mlKitBlockedUntil[key] = System.currentTimeMillis() + MLKIT_BLOCK_COOLDOWN_MS
            throw e
        }
    }

    /** 翻译单段文本，返回 (译文, 是否使用了在线回退) */
    private suspend fun translateParagraph(paragraph: String, mode: LangMode): Pair<String, Boolean> {
        val input = paragraph.replace(Regex("\\s*\\n\\s*"), " ").trim()
        val (source, target) = resolveLanguages(input, mode)

        try {
            return translateByMlKit(input, source, target) to false
        } catch (e: CancellationException) {
            throw e
        } catch (_: Exception) {
            // 离线失败，尝试在线翻译
        }

        val sourceOnline = if (source == TranslateLanguage.CHINESE) "zh-CN" else "en"
        val targetOnline = if (target == TranslateLanguage.CHINESE) "zh-CN" else "en"
        val online = withContext(Dispatchers.IO) {
            OnlineTranslator.translate(input, sourceOnline, targetOnline)
        }
        return online to true
    }

    /** 翻译整段文本（按行拆分为双语对照块） */
    suspend fun translateText(text: String, mode: LangMode): TranslateResult =
        withContext(Dispatchers.Default) {
            translateLines(splitParagraphs(text), mode)
        }

    /** 翻译 OCR 识别出的文本块（不含坐标） */
    suspend fun translateBlocks(sources: List<String>, mode: LangMode = LangMode.AUTO): TranslateResult =
        withContext(Dispatchers.Default) {
            val cleaned = sources.map { it.trim() }.filter { it.isNotEmpty() }
            translateLines(cleaned, mode)
        }

    /** 翻译 OCR 识别块并保留屏幕坐标，供覆盖翻译使用 */
    suspend fun translateOcrBlocks(blocks: List<OcrBlock>, mode: LangMode = LangMode.AUTO): TranslateResult =
        withContext(Dispatchers.Default) {
            val cleaned = blocks.mapNotNull { block ->
                val text = block.text.trim()
                if (text.isEmpty()) null else block.copy(text = text)
            }
            val result = ArrayList<BilingualBlock>(cleaned.size)
            var usedOnline = false
            for (block in cleaned) {
                val (translated, online) = translateParagraph(block.text, mode)
                usedOnline = usedOnline || online
                result.add(BilingualBlock(block.text, translated, block.box))
            }
            TranslateResult(result, usedOnline)
        }

    private suspend fun translateLines(lines: List<String>, mode: LangMode): TranslateResult {
        val blocks = ArrayList<BilingualBlock>(lines.size)
        var usedOnline = false
        for (line in lines) {
            val (translated, online) = translateParagraph(line, mode)
            usedOnline = usedOnline || online
            blocks.add(BilingualBlock(line, translated))
        }
        return TranslateResult(blocks, usedOnline)
    }
}
