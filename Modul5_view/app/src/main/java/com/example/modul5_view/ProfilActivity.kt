package com.example.modul5_view

import android.os.Bundle
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class ProfilActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_profil)

        val tvNama = findViewById<TextView>(R.id.tv_nama)
        val tvEmail = findViewById<TextView>(R.id.tv_email)

        val data = intent.getParcelableExtra<Mahasiswa>("DATA_MHS")

        data?.let {
            tvNama.text = "Nama: ${it.nama}"
            tvEmail.text = "Email: ${it.email}"
        }
    }
}