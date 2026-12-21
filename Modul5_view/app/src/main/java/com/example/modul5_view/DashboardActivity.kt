package com.example.modul5_view

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import androidx.appcompat.app.AppCompatActivity

class DashboardActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_dashboard)

        val btnProfil = findViewById<Button>(R.id.btn_profil)
        val btnForm = findViewById<Button>(R.id.btn_form)
        val btnLogout = findViewById<Button>(R.id.btn_logout)

        // Data contoh (nanti bisa dari login)
        val dataMahasiswa = Mahasiswa(
            nama = "Ade Imron",
            email = "ade@gmail.com"
        )

        btnProfil.setOnClickListener {
            val intent = Intent(this, ProfilActivity::class.java)
            intent.putExtra("DATA_MHS", dataMahasiswa)
            startActivity(intent)
        }

        btnForm.setOnClickListener {
            startActivity(Intent(this, Pendaftaran::class.java))
        }

        btnLogout.setOnClickListener {
            startActivity(Intent(this, MainActivity::class.java))
            finish()
        }
    }
}