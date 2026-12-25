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

    suspend fun recognizeBlocks(bitmap: Bitmap): List<OcrBlock> {
        val image = InputImage.fromBitmap(bitmap, 0)
        val result = recognizer.process(image).await()
        val blocks = ArrayList<OcrBlock>()
        for (block in result.textBlocks) {
            for (line in block.lines) {
                val t = line.text.trim()
                if (t.isNotEmpty()) blocks.add(OcrBlock(t, line.boundingBox))
            }
        }
        return blocks
    }

    suspend fun recognize(bitmap: Bitmap): String {
        val image = InputImage.fromBitmap(bitmap, 0)
        return recognizer.process(image).await().text
    }

    fun isTranslatable(text: String): Boolean {
        val s = text.trim()
        if (s.length < 2) return false
        return s.any { it.isLetter() }
    }
}
