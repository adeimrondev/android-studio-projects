package com.example.modul4_intent_eksplisit

import android.os.Bundle
import android.widget.TextView
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat

class ActivityKedua : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_kedua)

        // mengambil data dari intent
        val data_universitas = intent.getStringExtra("Kampus")
        val data_fakultas = intent.getStringExtra("Fakultas")
        val data_prodi = intent.getStringExtra("Prodi")
        val data_matkul = intent.getStringExtra("Matkul")

        // menghubungkan ke TextView
        val univ_tampil = findViewById<TextView>(R.id.univ)
        val fakultas_tampil = findViewById<TextView>(R.id.fakultas)
        val prodi_tampil = findViewById<TextView>(R.id.prodi)
        val matkul_tampil = findViewById<TextView>(R.id.matkul)

        // menampilkan data ke layout (pakai ?: biar tidak null)
        univ_tampil.text = data_universitas ?: "-"
        fakultas_tampil.text = data_fakultas ?: "-"
        prodi_tampil.text = data_prodi ?: "-"
        matkul_tampil.text = data_matkul ?: "-"

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main)) { v, insets ->
            val systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom)
            insets
        }
    }
}