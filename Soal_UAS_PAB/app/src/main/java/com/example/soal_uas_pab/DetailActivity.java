package com.example.soal_uas_pab;

import android.os.Bundle;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;

public class DetailActivity extends AppCompatActivity {

    private TextView tvHasilNim, tvHasilNama, tvHasilJk, tvHasilTgl, tvHasilProdi, tvHasilMinat;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // Mengarah ke file activity_detail.xml kamu
        setContentView(R.layout.detail_activity);

        // Hubungkan view dengan ID dari XML
        tvHasilNim = findViewById(R.id.tvHasilNim);
        tvHasilNama = findViewById(R.id.tvHasilNama);
        tvHasilJk = findViewById(R.id.tvHasilJk);
        tvHasilTgl = findViewById(R.id.tvHasilTgl);
        tvHasilProdi = findViewById(R.id.tvHasilProdi);
        tvHasilMinat = findViewById(R.id.tvHasilMinat);

        // Ambil data kiriman dari MainActivity via Intent
        Bundle extras = getIntent().getExtras();
        if (extras != null) {
            String nim = extras.getString("EXTRA_NIM");
            String nama = extras.getString("EXTRA_NAMA");
            String jk = extras.getString("EXTRA_JK");
            String tgl = extras.getString("EXTRA_TGL");
            String prodi = extras.getString("EXTRA_PRODI");
            String minat = extras.getString("EXTRA_MINAT");

            // Set data tersebut ke dalam masing-masing TextView
            tvHasilNim.setText("NIM: " + nim);
            tvHasilNama.setText("Nama: " + nama);
            tvHasilJk.setText("Jenis Kelamin: " + jk);
            tvHasilTgl.setText("Tanggal Lahir: " + tgl);
            tvHasilProdi.setText("Prodi: " + prodi);
            tvHasilMinat.setText("Minat Pemrograman: " + (minat.isEmpty() ? "-" : minat));
        }
    }
}