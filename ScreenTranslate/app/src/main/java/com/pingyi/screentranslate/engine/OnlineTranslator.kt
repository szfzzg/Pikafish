package com.pingyi.screentranslate.engine

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder

object OnlineTranslator {

    /** src/dst 取 "zh-CN" / "en"；优先 Google 翻译（质量更高），失败再用 MyMemory */
    suspend fun translate(text: String, src: String, dst: String): String = withContext(Dispatchers.IO) {
        val t = text.trim()
        if (t.isEmpty()) return@withContext ""
        val chunks = splitChunks(t, 450)
        val sb = StringBuilder()
        for (chunk in chunks) {
            val res = tryGoogle(chunk, src, dst).ifBlank { tryMyMemory(chunk, src, dst) }
            if (res.isNotBlank()) {
                if (sb.isNotEmpty()) {
                    if (!dst.startsWith("zh")) sb.append(' ')
                }
                sb.append(res)
            }
        }
        sb.toString().trim()
    }

    /** 按句子边界切分长文本，避免在线接口长度限制导致截断 */
    private fun splitChunks(text: String, maxLen: Int): List<String> {
        if (text.length <= maxLen) return listOf(text)
        val out = ArrayList<String>()
        val sentences = text.split(Regex("(?<=[。！？!?.;；\\n])"))
        val cur = StringBuilder()
        for (sentence in sentences) {
            val seg = sentence.trim()
            if (seg.isEmpty()) continue
            if (seg.length > maxLen) {
                if (cur.isNotEmpty()) {
                    out.add(cur.toString())
                    cur.setLength(0)
                }
                var i = 0
                while (i < seg.length) {
                    val end = (i + maxLen).coerceAtMost(seg.length)
                    out.add(seg.substring(i, end))
                    i = end
                }
                continue
            }
            if (cur.isNotEmpty() && cur.length + seg.length > maxLen) {
                out.add(cur.toString())
                cur.setLength(0)
            }
            if (cur.isNotEmpty() && !isCjkLike(cur.last()) && !isCjkLike(seg.first())) {
                cur.append(' ')
            }
            cur.append(seg)
        }
        if (cur.isNotEmpty()) out.add(cur.toString())
        return out
    }

    private fun isCjkLike(c: Char): Boolean = OcrEngine.isCjkLetter(c)

    private fun tryMyMemory(text: String, src: String, dst: String): String {
        return try {
            val q = URLEncoder.encode(text, "UTF-8")
            val pair = URLEncoder.encode("$src|$dst", "UTF-8")
            val url = "https://api.mymemory.translated.net/get?q=$q&langpair=$pair"
            val body = httpGet(url) ?: return ""
            val json = JSONObject(body)
            if (json.optInt("responseStatus", 0) != 200) return ""
            val data = json.optJSONObject("responseData") ?: return ""
            val tr = data.optString("translatedText", "").trim()
            if (tr.contains("MYMEMORY WARNING", ignoreCase = true)) "" else tr
        } catch (_: Exception) {
            ""
        }
    }

    private fun tryGoogle(text: String, src: String, dst: String): String {
        return try {
            val q = URLEncoder.encode(text, "UTF-8")
            val sl = if (src.startsWith("zh")) "zh-CN" else "en"
            val tl = if (dst.startsWith("zh")) "zh-CN" else "en"
            val url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=$sl&tl=$tl&dt=t&q=$q"
            val body = httpGet(url) ?: return ""
            val arr = JSONArray(body)
            val segments = arr.optJSONArray(0) ?: return ""
            val sb = StringBuilder()
            for (i in 0 until segments.length()) {
                val seg = segments.optJSONArray(i) ?: continue
                val s = seg.optString(0, "")
                if (s.isNotEmpty()) sb.append(s)
            }
            sb.toString().trim()
        } catch (_: Exception) {
            ""
        }
    }

    private fun httpGet(urlStr: String): String? {
        var conn: HttpURLConnection? = null
        return try {
            conn = (URL(urlStr).openConnection() as HttpURLConnection).apply {
                requestMethod = "GET"
                connectTimeout = 8000
                readTimeout = 10000
                setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 13) PingYi/1.3")
                setRequestProperty("Accept", "application/json,text/plain,*/*")
            }
            if (conn.responseCode !in 200..299) return null
            BufferedReader(InputStreamReader(conn.inputStream, "UTF-8")).use { it.readText() }
        } catch (_: Exception) {
            null
        } finally {
            conn?.disconnect()
        }
    }
}
