package com.example.kalkulatorbangunruang

import android.os.Bundle
import android.widget.*
import androidx.appcompat.app.AppCompatActivity

class KubusActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_kubus)

        val sisi = findViewById<EditText>(R.id.edt_sisi)
        val btn = findViewById<Button>(R.id.btn_hitung)
        val hasil = findViewById<TextView>(R.id.hasil)

        btn.setOnClickListener {
            val s = sisi.text.toString().toDouble()
            val volume = s * s * s
            hasil.text = volume.toString()
        }
    }
}