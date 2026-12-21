package com.example.modul4_intent_parcelable

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)

        val btnPindah = findViewById<Button>(R.id.btn_pindah_objek)

        btnPindah.setOnClickListener {

            val mahasiswa = Mahasiswa(
                "Dede Husen",
                "dedehusen@uniku.ac.id",
                "215551068",
                25,
                "Kuningan"
            )

            val intent = Intent(this@MainActivity, PindahDenganObjek::class.java)
            intent.putExtra(PindahDenganObjek.EXTRA_MAHASISWA, mahasiswa)

            startActivity(intent)
        }
    }
}