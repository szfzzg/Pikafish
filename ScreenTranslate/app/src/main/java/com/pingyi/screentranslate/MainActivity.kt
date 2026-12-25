package com.pingyi.screentranslate

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.media.projection.MediaProjectionManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import com.pingyi.screentranslate.service.ScreenTranslateService

class MainActivity : AppCompatActivity() {

    private var pendingProjectionStart = false

    private val projectionLauncher =
        registerForActivityResult(ActivityResultContracts.StartActivityForResult()) { res ->
            if (res.resultCode == RESULT_OK && res.data != null) {
                val svc = Intent(this, ScreenTranslateService::class.java).apply {
                    action = ScreenTranslateService.ACTION_START
                    putExtra(ScreenTranslateService.EXTRA_RESULT_CODE, res.resultCode)
                    putExtra(ScreenTranslateService.EXTRA_RESULT_DATA, res.data)
                }
                ContextCompat.startForegroundService(this, svc)
                Toast.makeText(this, R.string.float_started, Toast.LENGTH_LONG).show()
                moveTaskToBack(true)
            } else {
                Toast.makeText(this, R.string.projection_stopped, Toast.LENGTH_SHORT).show()
            }
        }

    private val overlayPermissionLauncher =
        registerForActivityResult(ActivityResultContracts.StartActivityForResult()) {
            if (Settings.canDrawOverlays(this)) {
                startFloatFlow()
            } else {
                Toast.makeText(this, R.string.ball_permission_desc, Toast.LENGTH_LONG).show()
            }
        }

    private val notifPermissionLauncher =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) {
            if (pendingProjectionStart) {
                pendingProjectionStart = false
                launchProjection()
            }
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        findViewById<android.view.View>(R.id.btn_float_translate).setOnClickListener {
            startFloatFlow()
        }
        findViewById<android.view.View>(R.id.btn_text_translate).setOnClickListener {
            startActivity(Intent(this, FullScreenActivity::class.java))
        }
        findViewById<android.view.View>(R.id.btn_scan).setOnClickListener {
            startActivity(Intent(this, ScanActivity::class.java))
        }
    }

    private fun startFloatFlow() {
        if (!Settings.canDrawOverlays(this)) {
            Toast.makeText(this, R.string.ball_permission_desc, Toast.LENGTH_LONG).show()
            overlayPermissionLauncher.launch(
                Intent(
                    Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:$packageName")
                )
            )
            return
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS)
            != PackageManager.PERMISSION_GRANTED
        ) {
            pendingProjectionStart = true
            notifPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
            return
        }
        launchProjection()
    }

    private fun launchProjection() {
        val mpm = getSystemService(MEDIA_PROJECTION_SERVICE) as MediaProjectionManager
        projectionLauncher.launch(mpm.createScreenCaptureIntent())
    }
}
