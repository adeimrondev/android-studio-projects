package com.example.kalkulatorbangunruang

import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class PersegiActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_persegi)

        val btnHitung = findViewById<Button>(R.id.btn_hitung)
        val sisi = findViewById<EditText>(R.id.edt_sisi)
        val hasil = findViewById<TextView>(R.id.hasil)

        btnHitung.setOnClickListener {
            val input = sisi.text.toString()

            if (input.isNotEmpty()) {
                val s = input.toDouble()
                val luas = s * s
                hasil.text = luas.toString()
            } else {
                hasil.text = "Input dulu!"
            }
        }
    }
}