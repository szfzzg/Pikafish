package com.pingyi.screentranslate.engine

import android.graphics.Bitmap
import com.google.mlkit.vision.common.InputImage
import com.google.mlkit.vision.text.TextRecognition
import com.google.mlkit.vision.text.TextRecognizer
import com.google.mlkit.vision.text.chinese.ChineseTextRecognizerOptions

/**
 * 本地 OCR：使用 ML Kit 中文识别模型（同时支持中文与拉丁字母），完全离线。
 */
object OcrEngine {

    private val recognizer: TextRecognizer by lazy {
        TextRecognition.getClient(ChineseTextRecognizerOptions.Builder().build())
    }

    suspend fun recognize(bitmap: Bitmap): List<String> {
        val image = InputImage.fromBitmap(bitmap, 0)
        val result = recognizer.process(image).awaitTask()
        return result.textBlocks
            .map { it.text.trim() }
            .filter { isTranslatable(it) }
    }

    /** 过滤纯数字、符号等无翻译价值的识别块 */
    private fun isTranslatable(text: String): Boolean {
        if (text.isBlank()) return false
        var letters = 0
        for (ch in text) {
            if (ch.isLetter()) letters++
        }
        return letters >= 2
    }
}
