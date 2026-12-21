package com.example.modul10_sensor

import android.content.Context
import android.graphics.Color
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.hardware.camera2.CameraAccessException
import android.hardware.camera2.CameraManager
import android.media.MediaPlayer
import android.os.Build
import android.os.Bundle
import android.os.Vibrator
import android.widget.LinearLayout
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity(), SensorEventListener {

    private lateinit var sensorManager: SensorManager
    private lateinit var accelerometer: Sensor
    private lateinit var cameraManager: CameraManager
    private lateinit var vibrator: Vibrator
    private lateinit var mediaPlayer: MediaPlayer
    private lateinit var mainLayout: LinearLayout
    private lateinit var textView: TextView
    private var cameraId: String? = null

    // Threshold untuk mendeteksi goyangan
    private val shakeThreshold = 12.0f
    private var lastUpdate: Long = 0

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        setupComponents()
    }

    private fun setupComponents() {
        sensorManager = getSystemService(Context.SENSOR_SERVICE) as SensorManager
        accelerometer = sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)!!
        vibrator = getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
        cameraManager = getSystemService(Context.CAMERA_SERVICE) as CameraManager
        mediaPlayer = MediaPlayer.create(this, R.raw.alarm)

        mainLayout = findViewById(R.id.mainLayout)
        textView = findViewById(R.id.warningTextView)

        initCameraId()
    }

    private fun initCameraId() {
        try {
            cameraId = cameraManager.cameraIdList[0]
        } catch (e: CameraAccessException) {
            e.printStackTrace()
        }
    }

    override fun onResume() {
        super.onResume()
        sensorManager.registerListener(this, accelerometer, SensorManager.SENSOR_DELAY_NORMAL)
    }

    override fun onPause() {
        super.onPause()
        sensorManager.unregisterListener(this)
        turnOffFlash()
    }

    // Mendeteksi goyangan berdasarkan percepatan
    override fun onSensorChanged(event: SensorEvent) {
        val currentTime = System.currentTimeMillis()

        if ((currentTime - lastUpdate) > 500) {
            val x = event.values[0]
            val y = event.values[1]
            val z = event.values[2]

            // Menghitung percepatan total
            val acceleration = Math.sqrt((x * x + y * y + z * z).toDouble()).toFloat()

            if (acceleration > shakeThreshold) {
                // HP digoyangkan, aktifkan alarm
                lastUpdate = currentTime
                triggerShakeAlerts()
            } else {
                resetUI()
            }
        }
    }

    // Mengaktifkan alarm saat goyangan terdeteksi
    private fun triggerShakeAlerts() {
        turnOnFlash()
        vibrator.vibrate(500)
        mainLayout.setBackgroundColor(Color.RED)
        textView.text = "Goyangan Terdeteksi!"
        playAlarmSound()
    }

    private fun resetUI() {
        turnOffFlash()
        mainLayout.setBackgroundColor(Color.WHITE)
        textView.text = "Accelerometer Sensor Active"
    }

    override fun onAccuracyChanged(sensor: Sensor, accuracy: Int) {}

    private fun turnOnFlash() = setFlashlight(true)

    private fun turnOffFlash() = setFlashlight(false)

    private fun setFlashlight(status: Boolean) {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                cameraManager.setTorchMode(cameraId!!, status)
            }
        } catch (e: CameraAccessException) {
            e.printStackTrace()
        }
    }

    private fun playAlarmSound() {
        if (!mediaPlayer.isPlaying) {
            mediaPlayer.start()
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        mediaPlayer.release()
    }
}