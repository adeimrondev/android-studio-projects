package com.example.modul4_inten_implisit

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.Toast
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)

        // Inisialisasi
        val btnBukaBrowser = findViewById<Button>(R.id.btn_buka_browser)
        val edtUrl = findViewById<EditText>(R.id.edt_url)

        val btnKirimEmail = findViewById<Button>(R.id.btn_kirim_email)
        val edtEmail = findViewById<EditText>(R.id.edt_email)
        val edtSubject = findViewById<EditText>(R.id.edt_subject)
        val edtIsiEmail = findViewById<EditText>(R.id.edt_isi_email)

        val btnBukaTelepon = findViewById<Button>(R.id.btn_buka_telepon)
        val edtTelepon = findViewById<EditText>(R.id.edt_telepon)

        // =========================
        // 🌐 BUKA BROWSER
        // =========================
        btnBukaBrowser.setOnClickListener {
            var url = edtUrl.text.toString()

            if (url.isNotEmpty()) {
                if (!url.startsWith("http://") && !url.startsWith("https://")) {
                    url = "https://$url"
                }

                val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url))
                startActivity(intent)
            } else {
                Toast.makeText(this, "URL tidak boleh kosong", Toast.LENGTH_SHORT).show()
            }
        }

        // =========================
        // 📧 KIRIM EMAIL
        // =========================
        btnKirimEmail.setOnClickListener {
            val email = edtEmail.text.toString()
            val subject = edtSubject.text.toString()
            val isi = edtIsiEmail.text.toString()

            if (email.isNotEmpty()) {
                val intent = Intent(Intent.ACTION_SENDTO).apply {
                    data = Uri.parse("mailto:")
                    putExtra(Intent.EXTRA_EMAIL, arrayOf(email))
                    putExtra(Intent.EXTRA_SUBJECT, subject)
                    putExtra(Intent.EXTRA_TEXT, isi)
                }

                startActivity(intent)
            } else {
                Toast.makeText(this, "Email tidak boleh kosong", Toast.LENGTH_SHORT).show()
            }
        }

        // =========================
        // 📞 TELEPON
        // =========================
        btnBukaTelepon.setOnClickListener {
            val nomor = edtTelepon.text.toString()

            if (nomor.isNotEmpty()) {
                val intent = Intent(Intent.ACTION_DIAL, Uri.parse("tel:$nomor"))
                startActivity(intent)
            } else {
                Toast.makeText(this, "Nomor tidak boleh kosong", Toast.LENGTH_SHORT).show()
            }
        }
    }
}