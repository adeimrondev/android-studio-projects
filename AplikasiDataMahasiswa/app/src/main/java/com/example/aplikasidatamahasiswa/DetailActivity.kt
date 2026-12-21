package com.example.aplikasidatamahasiswa

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.widget.Button
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

class DetailActivity : AppCompatActivity() {

    companion object {
        const val EXTRA_MAHASISWA = "extra_mahasiswa"
    }

    private var mahasiswa: Mahasiswa? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_detail)

        val tvNama: TextView = findViewById(R.id.tv_nama)
        val tvNim: TextView = findViewById(R.id.tv_nim)
        val tvEmail: TextView = findViewById(R.id.tv_email)
        val tvKota: TextView = findViewById(R.id.tv_kota)
        val tvUsia: TextView = findViewById(R.id.tv_usia)
        val btnEmail: Button = findViewById(R.id.btn_email)
        val btnWebsite: Button = findViewById(R.id.btn_website)

        mahasiswa = if (Build.VERSION.SDK_INT >= 33) {
            intent.getParcelableExtra(EXTRA_MAHASISWA, Mahasiswa::class.java)
        } else {
            @Suppress("DEPRECATION")
            intent.getParcelableExtra(EXTRA_MAHASISWA)
        }

        mahasiswa?.let {
            tvNama.text = "Nama: ${it.nama}"
            tvNim.text = "NIM: ${it.nim}"
            tvEmail.text = "Email: ${it.email}"
            tvKota.text = "Kota: ${it.kota}"
            tvUsia.text = "Usia: ${it.usia}"
        }

        btnEmail.setOnClickListener {
            val emailIntent = Intent(Intent.ACTION_SENDTO)
            emailIntent.data = Uri.parse("mailto:${mahasiswa?.email}")
            startActivity(emailIntent)
        }

        btnWebsite.setOnClickListener {
            val webIntent = Intent(Intent.ACTION_VIEW)
            webIntent.data = Uri.parse("https://www.google.com")
            startActivity(webIntent)
        }
    }
}