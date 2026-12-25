package com.pingyi.screentranslate.engine

import android.text.Html
import org.json.JSONArray
import org.json.JSONObject
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder

/**
 * 在线翻译兜底（无需密钥），仅在 ML Kit 离线翻译不可用时调用。
 * 依次尝试 MyMemory 与 Google 公共接口，任一成功即返回。
 */
object OnlineTranslator {

    private const val MAX_BYTES_PER_REQUEST = 450

    fun translate(text: String, source: String, target: String): String {
        val chunks = chunkByBytes(text, MAX_BYTES_PER_REQUEST)
        val providers: List<(String, String, String) -> String> =
            listOf(::requestMyMemory, ::requestGoogle)
        var lastError: Exception? = null
        for (provider in providers) {
            try {
                val sb = StringBuilder()
                for (chunk in chunks) {
                    val part = provider(chunk, source, target)
                    if (sb.isNotEmpty() && target != "zh-CN") sb.append(' ')
                    sb.append(part)
                }
                val result = sb.toString().trim()
                if (result.isNotEmpty()) return result
            } catch (e: Exception) {
                lastError = e
            }
        }
        throw IOException("Online translate failed", lastError)
    }

    private fun utf8Length(ch: Char): Int = when {
        ch.code < 0x80 -> 1
        ch.code < 0x800 -> 2
        else -> 3
    }

    private fun chunkByBytes(text: String, maxBytes: Int): List<String> {
        if (text.toByteArray(Charsets.UTF_8).size <= maxBytes) return listOf(text)
        val out = ArrayList<String>()
        val sb = StringBuilder()
        var bytes = 0
        var lastBreak = -1
        for (ch in text) {
            val charBytes = utf8Length(ch)
            if (bytes + charBytes > maxBytes && sb.isNotEmpty()) {
                if (lastBreak in 1 until sb.length) {
                    out.add(sb.substring(0, lastBreak))
                    val rest = sb.substring(lastBreak)
                    sb.setLength(0)
                    sb.append(rest)
                    bytes = rest.sumOf { utf8Length(it) }
                    lastBreak = -1
                } else {
                    out.add(sb.toString())
                    sb.setLength(0)
                    bytes = 0
                    lastBreak = -1
                }
            }
            sb.append(ch)
            bytes += charBytes
            if (ch in "。！？!?.;；\n ,，") lastBreak = sb.length
        }
        if (sb.isNotEmpty()) out.add(sb.toString())
        return out.map { it.trim() }.filter { it.isNotEmpty() }
    }

    private fun openConnection(url: String): HttpURLConnection {
        return (URL(url).openConnection() as HttpURLConnection).apply {
            connectTimeout = 8_000
            readTimeout = 12_000
            setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 14) PingYi/1.0")
            setRequestProperty("Accept", "application/json, text/plain, */*")
        }
    }

    private fun readBody(conn: HttpURLConnection, code: Int): String {
        val stream = if (code in 200..299) conn.inputStream else conn.errorStream
        return stream?.bufferedReader(Charsets.UTF_8)?.use { it.readText() }.orEmpty()
    }

    private fun requestMyMemory(text: String, source: String, target: String): String {
        val encodedText = URLEncoder.encode(text, "UTF-8")
        val encodedPair = URLEncoder.encode("$source|$target", "UTF-8")
        val url = "https://api.mymemory.translated.net/get?q=$encodedText&langpair=$encodedPair"
        val conn = openConnection(url)
        try {
            val code = conn.responseCode
            val body = readBody(conn, code)
            if (code !in 200..299) throw IOException("MyMemory HTTP $code")
            val json = JSONObject(body)
            val status = json.optInt("responseStatus", 0)
            val translated = json.optJSONObject("responseData")?.optString("translatedText").orEmpty()
            if (status != 200 || translated.isBlank() ||
                translated.contains("MYMEMORY WARNING", ignoreCase = true)
            ) {
                throw IOException("MyMemory failed: $status")
            }
            val out = Html.fromHtml(translated, Html.FROM_HTML_MODE_LEGACY).toString().trim()
            if (out.isEmpty()) throw IOException("MyMemory empty result")
            return out
        } finally {
            conn.disconnect()
        }
    }

    private fun requestGoogle(text: String, source: String, target: String): String {
        val encodedText = URLEncoder.encode(text, "UTF-8")
        val url = "https://translate.googleapis.com/translate_a/single?client=gtx" +
            "&sl=${URLEncoder.encode(source, "UTF-8")}" +
            "&tl=${URLEncoder.encode(target, "UTF-8")}" +
            "&dt=t&q=$encodedText"
        val conn = openConnection(url)
        try {
            val code = conn.responseCode
            val body = readBody(conn, code)
            if (code !in 200..299) throw IOException("Google HTTP $code")
            val json = JSONArray(body)
            val segments = json.optJSONArray(0) ?: throw IOException("Google bad response")
            val sb = StringBuilder()
            for (i in 0 until segments.length()) {
                val seg = segments.optJSONArray(i) ?: continue
                sb.append(seg.optString(0))
            }
            val out = Html.fromHtml(sb.toString(), Html.FROM_HTML_MODE_LEGACY).toString().trim()
            if (out.isEmpty()) throw IOException("Google empty result")
            return out
        } finally {
            conn.disconnect()
        }
    }
}
