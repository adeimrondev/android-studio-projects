package com.example.kalkulatorbangunruang

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        val btnPersegi = findViewById<Button>(R.id.btn_persegi)
        val btnSegitiga = findViewById<Button>(R.id.btn_segitiga)
        val btnKubus = findViewById<Button>(R.id.btn_kubus)
        val btnTabung = findViewById<Button>(R.id.btn_tabung)

        btnPersegi.setOnClickListener {
            startActivity(Intent(this, PersegiActivity::class.java))
        }

        btnSegitiga.setOnClickListener {
            startActivity(Intent(this, SegitigaActivity::class.java))
        }

        btnKubus.setOnClickListener {
            startActivity(Intent(this, KubusActivity::class.java))
        }

        btnTabung.setOnClickListener {
            startActivity(Intent(this, TabungActivity::class.java))
        }
    }
}