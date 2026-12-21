package com.example.kalkulatorbangunruang

import android.os.Bundle
import android.widget.*
import androidx.appcompat.app.AppCompatActivity

class TabungActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_tabung)

        val jari = findViewById<EditText>(R.id.edt_jari)
        val tinggi = findViewById<EditText>(R.id.edt_tinggi)
        val btn = findViewById<Button>(R.id.btn_hitung)
        val hasil = findViewById<TextView>(R.id.hasil)

        btn.setOnClickListener {
            val r = jari.text.toString().toDouble()
            val t = tinggi.text.toString().toDouble()
            val volume = 3.14 * r * r * t
            hasil.text = volume.toString()
        }
    }
}