package com.example.aplikasidatamahasiswa

import android.content.Intent
import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {

    private lateinit var edtNama: EditText
    private lateinit var edtNim: EditText
    private lateinit var edtEmail: EditText
    private lateinit var edtKota: EditText
    private lateinit var edtUsia: EditText
    private lateinit var btnKirim: Button

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        edtNama = findViewById(R.id.edt_nama)
        edtNim = findViewById(R.id.edt_nim)
        edtEmail = findViewById(R.id.edt_email)
        edtKota = findViewById(R.id.edt_kota)
        edtUsia = findViewById(R.id.edt_usia)
        btnKirim = findViewById(R.id.btn_kirim)

        btnKirim.setOnClickListener {
            val mahasiswa = Mahasiswa(
                edtNama.text.toString(),
                edtNim.text.toString(),
                edtEmail.text.toString(),
                edtKota.text.toString(),
                edtUsia.text.toString().toIntOrNull() ?: 0
            )

            val intent = Intent(this, DetailActivity::class.java)
            intent.putExtra(DetailActivity.EXTRA_MAHASISWA, mahasiswa)
            startActivity(intent)
        }
    }
}