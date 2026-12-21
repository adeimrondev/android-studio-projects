package com.example.prak_uas_pab

import android.R
import android.app.DatePickerDialog
import android.app.DatePickerDialog.OnDateSetListener
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.widget.Button
import android.widget.CheckBox
import android.widget.DatePicker
import android.widget.EditText
import android.widget.RadioButton
import android.widget.RadioGroup
import android.widget.Spinner
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import java.util.Calendar


class MainActivity : AppCompatActivity() {
    private var etNim: EditText? = null
    private var etNama: EditText? = null
    private var rgJenisKelamin: RadioGroup? = null
    private var btnDatePicker: Button? = null
    private var btnSimpan: Button? = null
    private var tvTanggalTerpilih: TextView? = null
    private var spProdi: Spinner? = null
    private var cbDesktop: CheckBox? = null
    private var cbWeb: CheckBox? = null
    private var cbAndroid: CheckBox? = null
    private var cbIos: CheckBox? = null

    private var tanggalLahir = ""

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.main_activity)

        // Inisialisasi komponen view
        etNim = findViewById<EditText?>(R.id.etNim)
        etNama = findViewById<EditText?>(R.id.etNama)
        rgJenisKelamin = findViewById<RadioGroup?>(R.id.rgJenisKelamin)
        btnDatePicker = findViewById<Button?>(R.id.btnDatePicker)
        tvTanggalTerpilih = findViewById<TextView?>(R.id.tvTanggalTerpilih)
        spProdi = findViewById<Spinner?>(R.id.spProdi)
        cbDesktop = findViewById<CheckBox?>(R.id.cbDesktop)
        cbWeb = findViewById<CheckBox?>(R.id.cbWeb)
        cbAndroid = findViewById<CheckBox?>(R.id.cbAndroid)
        cbIos = findViewById<CheckBox?>(R.id.cbIos)
        btnSimpan = findViewById<Button?>(R.id.btnSimpan)

        // Aksi saat Tombol Date Picker diklik
        btnDatePicker!!.setOnClickListener(object : View.OnClickListener {
            override fun onClick(v: View?) {
                val c = Calendar.getInstance()
                val year = c.get(Calendar.YEAR)
                val month = c.get(Calendar.MONTH)
                val day = c.get(Calendar.DAY_OF_MONTH)

                val datePickerDialog = DatePickerDialog(
                    this@MainActivity,
                    object : OnDateSetListener {
                        public override fun onClick(
                            view: DatePicker?,
                            year: Int,
                            monthOfYear: Int,
                            dayOfMonth: Int
                        ) {
                            tanggalLahir =
                                dayOfMonth.toString() + "-" + (monthOfYear + 1) + "-" + year
                            tvTanggalTerpilih!!.setText(tanggalLahir)
                        }
                    }, year, month, day
                )
                datePickerDialog.show()
            }
        })

        // Aksi saat Tombol Simpan diklik
        btnSimpan!!.setOnClickListener(object : View.OnClickListener {
            override fun onClick(v: View?) {
                // 1. Ambil data teks
                val nim = etNim!!.getText().toString()
                val nama = etNama!!.getText().toString()

                // 2. Ambil data Jenis Kelamin (Radio Button)
                val selectedRbId = rgJenisKelamin!!.getCheckedRadioButtonId()
                var jenisKelamin = ""
                if (selectedRbId != -1) {
                    val rb = findViewById<RadioButton?>(selectedRbId)
                    jenisKelamin = rb.getText().toString()
                }

                // 3. Ambil data Prodi (Spinner)
                val prodi = spProdi!!.getSelectedItem().toString()

                // 4. Ambil data Minat (Checkbox - Bisa multi-select)
                val minat = StringBuilder()
                if (cbDesktop!!.isChecked()) minat.append("Desktop ")
                if (cbWeb!!.isChecked()) minat.append("Web ")
                if (cbAndroid!!.isChecked()) minat.append("Android ")
                if (cbIos!!.isChecked()) minat.append("iOS ")

                // Validasi sederhana agar input tidak kosong
                if (nim.isEmpty() || nama.isEmpty() || jenisKelamin.isEmpty() || tanggalLahir.isEmpty()) {
                    Toast.makeText(
                        this@MainActivity,
                        "Mohon lengkapi semua data!",
                        Toast.LENGTH_SHORT
                    ).show()
                    return
                }

                // 5. Kirim data ke DetailActivity menggunakan Intent
                val intent: Intent = Intent(this@MainActivity, DetailActivity::class.java)
                intent.putExtra("EXTRA_NIM", nim)
                intent.putExtra("EXTRA_NAMA", nama)
                intent.putExtra("EXTRA_JK", jenisKelamin)
                intent.putExtra("EXTRA_TGL", tanggalLahir)
                intent.putExtra("EXTRA_PRODI", prodi)
                intent.putExtra("EXTRA_MINAT", minat.toString().trim { it <= ' ' })
                startActivity(intent)
            }
        })
    }
}