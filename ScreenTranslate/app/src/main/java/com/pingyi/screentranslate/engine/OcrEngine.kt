package com.pingyi.screentranslate.engine

import android.graphics.Bitmap
import android.graphics.Rect
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.chinese.ChineseTextRecognizerOptions

data class OcrBlock(val text: String, val box: Rect?)

object OcrEngine {

    private val recognizer by lazy {
        TextRecognition.getClient(ChineseTextRecognizerOptions.Builder().build())
    }

    private val numberOnlyRegex = Regex("^[\\d\\s.,:%+\\-°/]+$")
    private val clockRegex = Regex("^\\d{1,2}[:：]\\d{2}(\\s*[AaPp][Mm])?$")
    private val percentRegex = Regex("^\\d{1,3}\\s*%$")

    fun isCjkLetter(c: Char): Boolean =
        c.code in 0x4E00..0x9FFF || c.code in 0x3400..0x4DBF

    private fun isCjkLike(c: Char): Boolean =
        isCjkLetter(c) || c.code in 0x3000..0x303F || c.code in 0xFF00..0xFFEF

    /**
     * 按 ML Kit 文本块（段落）返回 OCR 结果：
     * 同一文本块内的多行会智能合并成一段，保证翻译时有完整上下文，提高译文准确度。
     */
    suspend fun recognizeBlocks(bitmap: Bitmap): List<OcrBlock> {
        val image = InputImage.fromBitmap(bitmap, 0)
        val result = recognizer.process(image).await()
        val out = ArrayList<OcrBlock>()
        for (block in result.textBlocks) {
            val lines = block.lines.map { it.text.trim() }.filter { it.isNotEmpty() }
            if (lines.isEmpty()) continue
            val text = joinLines(lines)
            if (!isTranslatable(text)) continue
            val box = block.boundingBox ?: unionBox(block.lines.mapNotNull { it.boundingBox })
            out.add(OcrBlock(text, box))
        }
        return out
    }

    suspend fun recognize(bitmap: Bitmap): String {
        val image = InputImage.fromBitmap(bitmap, 0)
        return recognizer.process(image).await().text
    }

    /** 过滤时间、电量、纯数字等无需翻译的干扰文本 */
    fun isTranslatable(text: String): Boolean {
        val s = text.trim()
        if (s.length < 2) return false
        if (numberOnlyRegex.matches(s) || clockRegex.matches(s) || percentRegex.matches(s)) return false
        val cjk = s.count { isCjkLetter(it) }
        if (cjk >= 2) return true
        val letters = s.count { it.isLetter() }
        return letters >= 2
    }

    private fun joinLines(lines: List<String>): String {
        val sb = StringBuilder()
        for (raw in lines) {
            val line = raw.trim()
            if (line.isEmpty()) continue
            if (sb.isNotEmpty()) {
                val prev = sb[sb.length - 1]
                if (prev == '-' && sb.length >= 2 && sb[sb.length - 2].isLetter() && line[0].isLowerCase()) {
                    // 英文行尾断词连字符：直接拼接
                    sb.setLength(sb.length - 1)
                } else if (!isCjkLike(prev) && !isCjkLike(line[0])) {
                    sb.append(' ')
                } else if (isCjkLike(prev) && isCjkLike(line[0])) {
                    // 中文换行不补空格
                } else {
                    sb.append(' ')
                }
            }
            sb.append(line)
        }
        return sb.toString().trim()
    }

    private fun unionBox(rects: List<Rect>): Rect? {
        if (rects.isEmpty()) return null
        var left = Int.MAX_VALUE
        var top = Int.MAX_VALUE
        var right = Int.MIN_VALUE
        var bottom = Int.MIN_VALUE
        for (r in rects) {
            left = minOf(left, r.left)
            top = minOf(top, r.top)
            right = maxOf(right, r.right)
            bottom = maxOf(bottom, r.bottom)
        }
        return Rect(left, top, right, bottom)
    }
}
