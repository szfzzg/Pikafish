package com.pingyi.screentranslate

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageCapture
import androidx.camera.core.ImageCaptureException
import androidx.camera.core.ImageProxy
import androidx.camera.core.Preview
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.camera.view.PreviewView
import androidx.core.content.ContextCompat
import androidx.lifecycle.lifecycleScope
import com.pingyi.screentranslate.engine.LangMode
import com.pingyi.screentranslate.engine.OcrEngine
import com.pingyi.screentranslate.engine.TranslationEngine
import com.pingyi.screentranslate.util.BitmapUtils
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class ScanActivity : AppCompatActivity() {

    private lateinit var previewView: PreviewView
    private lateinit var loadingPanel: View
    private var imageCapture: ImageCapture? = null
    private var processing = false

    private val pickLauncher =
        registerForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri ->
            if (uri != null) processUri(uri)
        }

    private val cameraPermissionLauncher =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
            if (granted) {
                startCamera()
            } else {
                Toast.makeText(this, R.string.scan_camera_error, Toast.LENGTH_LONG).show()
            }
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_scan)

        previewView = findViewById(R.id.preview_view)
        loadingPanel = findViewById(R.id.loading_panel)

        findViewById<View>(R.id.btn_capture).setOnClickListener { takePhoto() }
        findViewById<View>(R.id.btn_pick).setOnClickListener {
            pickLauncher.launch(
                PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly)
            )
        }

        if (ContextCompat.checkSelfPermission(this, Manifest.permission.CAMERA)
            == PackageManager.PERMISSION_GRANTED
        ) {
            startCamera()
        } else {
            cameraPermissionLauncher.launch(Manifest.permission.CAMERA)
        }
    }

    private fun startCamera() {
        val providerFuture = ProcessCameraProvider.getInstance(this)
        providerFuture.addListener({
            try {
                val provider = providerFuture.get()
                val preview = Preview.Builder().build().also {
                    it.surfaceProvider = previewView.surfaceProvider
                }
                val capture = ImageCapture.Builder()
                    .setCaptureMode(ImageCapture.CAPTURE_MODE_MINIMIZE_LATENCY)
                    .build()
                provider.unbindAll()
                provider.bindToLifecycle(
                    this,
                    CameraSelector.DEFAULT_BACK_CAMERA,
                    preview,
                    capture
                )
                imageCapture = capture
            } catch (_: Exception) {
                Toast.makeText(this, R.string.scan_camera_error, Toast.LENGTH_LONG).show()
            }
        }, ContextCompat.getMainExecutor(this))
    }

    private fun takePhoto() {
        val capture = imageCapture
        if (capture == null) {
            Toast.makeText(this, R.string.scan_camera_error, Toast.LENGTH_SHORT).show()
            return
        }
        if (processing) return
        capture.takePicture(
            ContextCompat.getMainExecutor(this),
            object : ImageCapture.OnImageCapturedCallback() {
                override fun onCaptureSuccess(image: ImageProxy) {
                    val bmp: Bitmap? = try {
                        val raw = image.toBitmap()
                        BitmapUtils.rotateIfNeeded(raw, image.imageInfo.rotationDegrees)
                    } catch (_: Exception) {
                        null
                    } finally {
                        image.close()
                    }
                    if (bmp != null) {
                        processBitmap(bmp)
                    } else {
                        Toast.makeText(
                            this@ScanActivity,
                            R.string.error_ocr_failed,
                            Toast.LENGTH_SHORT
                        ).show()
                    }
                }

                override fun onError(exception: ImageCaptureException) {
                    Toast.makeText(
                        this@ScanActivity,
                        R.string.error_ocr_failed,
                        Toast.LENGTH_SHORT
                    ).show()
                }
            }
        )
    }

    private fun processUri(uri: android.net.Uri) {
        if (processing) return
        setLoading(true)
        lifecycleScope.launch {
            val bmp = withContext(Dispatchers.IO) { BitmapUtils.loadFromUri(this@ScanActivity, uri) }
            if (bmp == null) {
                setLoading(false)
                Toast.makeText(this@ScanActivity, R.string.error_ocr_failed, Toast.LENGTH_SHORT).show()
                return@launch
            }
            runTranslation(bmp)
        }
    }

    private fun processBitmap(bitmap: Bitmap) {
        if (processing) return
        setLoading(true)
        lifecycleScope.launch {
            runTranslation(bitmap)
        }
    }

    private fun setLoading(loading: Boolean) {
        processing = loading
        loadingPanel.visibility = if (loading) View.VISIBLE else View.GONE
    }

    private suspend fun runTranslation(bitmap: Bitmap) {
        try {
            val scaled = BitmapUtils.scaleDown(bitmap, 2048)
            val ocr = OcrEngine.recognizeBlocks(scaled)
            val blocks = ocr.filter { OcrEngine.isTranslatable(it.text) }
            if (blocks.isEmpty()) {
                Toast.makeText(this, R.string.scan_result_empty, Toast.LENGTH_SHORT).show()
                return
            }
            val result = TranslationEngine.translateOcrBlocks(this, blocks, LangMode.AUTO)
            if (result.isEmpty()) {
                Toast.makeText(this, R.string.scan_result_empty, Toast.LENGTH_SHORT).show()
                return
            }
            val sources = ArrayList(result.blocks.map { it.source })
            val translations = ArrayList(result.blocks.map { it.translation })
            val intent = Intent(this, ScanResultActivity::class.java).apply {
                putStringArrayListExtra(ScanResultActivity.EXTRA_SOURCES, sources)
                putStringArrayListExtra(ScanResultActivity.EXTRA_TRANSLATIONS, translations)
            }
            startActivity(intent)
        } catch (_: Exception) {
            Toast.makeText(this, R.string.error_translate_failed, Toast.LENGTH_SHORT).show()
        } finally {
            setLoading(false)
        }
    }
}
