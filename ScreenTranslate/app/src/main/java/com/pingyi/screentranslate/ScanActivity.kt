package com.pingyi.screentranslate

import android.Manifest
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.net.Uri
import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.camera.core.Camera
import androidx.camera.core.CameraSelector
import androidx.camera.core.ImageCapture
import androidx.camera.core.ImageCaptureException
import androidx.camera.core.ImageProxy
import androidx.camera.core.Preview
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.core.content.ContextCompat
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.updatePadding
import androidx.lifecycle.lifecycleScope
import com.pingyi.screentranslate.databinding.ActivityScanBinding
import com.pingyi.screentranslate.engine.LangMode
import com.pingyi.screentranslate.engine.OcrEngine
import com.pingyi.screentranslate.engine.TranslateResult
import com.pingyi.screentranslate.engine.TranslationEngine
import com.pingyi.screentranslate.util.BitmapUtils
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

class ScanActivity : AppCompatActivity() {

    private lateinit var binding: ActivityScanBinding
    private var imageCapture: ImageCapture? = null
    private var camera: Camera? = null
    private var torchOn = false
    private var isProcessing = false

    private val cameraPermissionLauncher =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
            if (granted) {
                startCamera()
            } else {
                Toast.makeText(this, R.string.scan_camera_denied, Toast.LENGTH_LONG).show()
            }
        }

    private val galleryLauncher =
        registerForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri: Uri? ->
            if (uri != null) handleGalleryImage(uri)
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityScanBinding.inflate(layoutInflater)
        setContentView(binding.root)

        setupEdgeToEdge()
        setupListeners()
        requestCameraIfNeeded()
    }

    @Suppress("DEPRECATION")
    private fun setupEdgeToEdge() {
        WindowCompat.setDecorFitsSystemWindows(window, false)
        window.statusBarColor = android.graphics.Color.TRANSPARENT
        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.Q) {
            window.navigationBarColor = android.graphics.Color.TRANSPARENT
        }
        WindowCompat.getInsetsController(window, window.decorView).apply {
            isAppearanceLightStatusBars = false
            isAppearanceLightNavigationBars = false
        }
        ViewCompat.setOnApplyWindowInsetsListener(binding.root) { _, insets ->
            val bars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            binding.topBar.updatePadding(top = bars.top + dp(10))
            binding.bottomContainer.updatePadding(bottom = bars.bottom + dp(22))
            insets
        }
    }

    private fun setupListeners() {
        binding.btnBack.setOnClickListener { finish() }
        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                if (isProcessing) return
                finish()
            }
        })
        binding.btnShutter.setOnClickListener { capturePhoto() }
        binding.btnGallery.setOnClickListener {
            if (isProcessing) return@setOnClickListener
            galleryLauncher.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly))
        }
        binding.btnFlash.setOnClickListener {
            val cam = camera ?: return@setOnClickListener
            if (cam.cameraInfo.hasFlashUnit() != true) return@setOnClickListener
            torchOn = !torchOn
            cam.cameraControl.enableTorch(torchOn)
            updateFlashUi()
        }
    }

    private fun updateFlashUi() {
        binding.btnFlash.setImageResource(if (torchOn) R.drawable.ic_flash_on else R.drawable.ic_flash_off)
        binding.btnFlash.contentDescription = getString(
            if (torchOn) R.string.scan_flash_on else R.string.scan_flash_off
        )
    }

    private fun requestCameraIfNeeded() {
        if (ContextCompat.checkSelfPermission(this, Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            startCamera()
        } else {
            cameraPermissionLauncher.launch(Manifest.permission.CAMERA)
        }
    }

    private fun startCamera() {
        val future = ProcessCameraProvider.getInstance(this)
        future.addListener({
            try {
                val provider = future.get()
                val preview = Preview.Builder().build().also {
                    it.setSurfaceProvider(binding.previewView.surfaceProvider)
                }
                imageCapture = ImageCapture.Builder()
                    .setCaptureMode(ImageCapture.CAPTURE_MODE_MINIMIZE_LATENCY)
                    .build()

                val backSelector = CameraSelector.DEFAULT_BACK_CAMERA
                val selector = if (provider.hasCamera(backSelector)) {
                    backSelector
                } else {
                    CameraSelector.DEFAULT_FRONT_CAMERA
                }
                provider.unbindAll()
                camera = provider.bindToLifecycle(this, selector, preview, imageCapture)
                val hasFlash = camera?.cameraInfo?.hasFlashUnit() == true
                binding.btnFlash.visibility = if (hasFlash) View.VISIBLE else View.INVISIBLE
            } catch (e: Exception) {
                Toast.makeText(this, R.string.scan_camera_unavailable, Toast.LENGTH_LONG).show()
            }
        }, ContextCompat.getMainExecutor(this))
    }

    private fun capturePhoto() {
        if (isProcessing) return
        val capture = imageCapture
        if (capture == null) {
            Toast.makeText(this, R.string.scan_camera_unavailable, Toast.LENGTH_SHORT).show()
            return
        }
        setProcessing(true)
        capture.takePicture(ContextCompat.getMainExecutor(this), object : ImageCapture.OnImageCapturedCallback() {
            override fun onCaptureSuccess(image: ImageProxy) {
                val bitmap: Bitmap? = try {
                    val buffer = image.planes[0].buffer
                    buffer.rewind()
                    val bytes = ByteArray(buffer.remaining())
                    buffer.get(bytes)
                    BitmapUtils.decodeByteArraySampled(bytes, 2400)
                        ?.let { BitmapUtils.rotate(it, image.imageInfo.rotationDegrees) }
                } catch (e: Exception) {
                    null
                } finally {
                    image.close()
                }
                if (bitmap == null) {
                    setProcessing(false)
                    Toast.makeText(this@ScanActivity, R.string.scan_capture_failed, Toast.LENGTH_SHORT).show()
                } else {
                    processBitmap(bitmap)
                }
            }

            override fun onError(exception: ImageCaptureException) {
                setProcessing(false)
                Toast.makeText(this@ScanActivity, R.string.scan_capture_failed, Toast.LENGTH_SHORT).show()
            }
        })
    }

    private fun handleGalleryImage(uri: Uri) {
        if (isProcessing) return
        setProcessing(true)
        lifecycleScope.launch {
            val bitmap = withContext(Dispatchers.IO) {
                BitmapUtils.decodeFromUri(this@ScanActivity, uri, 2400)
            }
            if (bitmap == null) {
                setProcessing(false)
                Toast.makeText(this@ScanActivity, R.string.scan_load_failed, Toast.LENGTH_SHORT).show()
            } else {
                processBitmap(bitmap)
            }
        }
    }

    private fun processBitmap(bitmap: Bitmap) {
        setProcessing(true)
        lifecycleScope.launch {
            try {
                val outcome: Pair<Bitmap, TranslateResult>? = withContext(Dispatchers.Default) {
                    val scaled = BitmapUtils.downscale(bitmap, 2400)
                    val texts = OcrEngine.recognize(scaled)
                    if (texts.isEmpty()) {
                        null
                    } else {
                        scaled to TranslationEngine.translateBlocks(texts, LangMode.AUTO)
                    }
                }
                if (outcome == null) {
                    setProcessing(false)
                    Toast.makeText(this@ScanActivity, R.string.scan_no_text, Toast.LENGTH_SHORT).show()
                    return@launch
                }
                val (image, translated) = outcome
                val cacheFile = File(cacheDir, "scan_${System.currentTimeMillis()}.jpg")
                BitmapUtils.saveJpeg(image, cacheFile, 90)
                setProcessing(false)
                startActivity(
                    ScanResultActivity.createIntent(this@ScanActivity, cacheFile.absolutePath, translated)
                )
            } catch (e: CancellationException) {
                throw e
            } catch (e: Exception) {
                setProcessing(false)
                Toast.makeText(this@ScanActivity, R.string.translate_failed, Toast.LENGTH_SHORT).show()
            }
        }
    }

    private fun setProcessing(value: Boolean) {
        isProcessing = value
        binding.loadingOverlay.visibility = if (value) View.VISIBLE else View.GONE
        binding.btnShutter.isEnabled = !value
        binding.btnGallery.isEnabled = !value
        binding.btnShutter.alpha = if (value) 0.5f else 1f
        binding.btnGallery.alpha = if (value) 0.5f else 1f
    }

    private fun dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()

    override fun onDestroy() {
        super.onDestroy()
        // 清理可能残留的大图缓存占用
        try {
            cacheDir.listFiles()?.forEach { f ->
                if (f.name.startsWith("scan_") && System.currentTimeMillis() - f.lastModified() > 24 * 60 * 60 * 1000L) {
                    f.delete()
                }
            }
        } catch (_: Exception) {
        }
    }
}
