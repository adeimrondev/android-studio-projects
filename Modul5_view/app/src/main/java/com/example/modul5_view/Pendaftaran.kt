package com.example.modul5_view

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import android.widget.CheckBox
import android.widget.Toast
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat

class Pendaftaran : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_pendaftaran)

        val btnKembali = findViewById<Button>(R.id.btn_kembali)
        val btnSimpan = findViewById<Button>(R.id.btn_simpan)
        val checkBox = findViewById<CheckBox>(R.id.checkBox)

        btnKembali.setOnClickListener {
            val kembali = Intent(this, MainActivity::class.java)
            startActivity(kembali)
        }

        btnSimpan.setOnClickListener {
            if (checkBox.isChecked) {
                Toast.makeText(this, "Data berhasil disimpan", Toast.LENGTH_SHORT).show()
            } else {
                Toast.makeText(this, "Centang dulu data sudah benar!", Toast.LENGTH_SHORT).show()
            }
        }

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main)) { v, insets ->
            val systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom)
            insets
        }
    }
}