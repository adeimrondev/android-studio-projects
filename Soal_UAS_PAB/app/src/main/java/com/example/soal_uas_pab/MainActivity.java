package com.example.soal_uas_pab;

import android.app.DatePickerDialog;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import java.util.Calendar;

public class MainActivity extends AppCompatActivity {

    private EditText etNim, etNama;
    private RadioGroup rgJenisKelamin;
    private Button btnDatePicker, btnSimpan;
    private TextView tvTanggalTerpilih;
    private Spinner spProdi;
    private CheckBox cbDesktop, cbWeb, cbAndroid, cbIos;

    private String tanggalLahir = "";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        // Mengarah ke activity_main.xml bawaan project kamu
        setContentView(R.layout.activity_main);

        // Inisialisasi komponen view dari XML
        etNim = findViewById(R.id.etNim);
        etNama = findViewById(R.id.etNama);

        btnDatePicker = findViewById(R.id.btnDatePicker);
        tvTanggalTerpilih = findViewById(R.id.tvTanggalTerpilih);
        spProdi = findViewById(R.id.spProdi);
        cbDesktop = findViewById(R.id.cbDesktop);
        cbWeb = findViewById(R.id.cbWeb);
        cbAndroid = findViewById(R.id.cbAndroid);
        cbIos = findViewById(R.id.cbIos);
        btnSimpan = findViewById(R.id.btnSimpan);

        // Aksi saat Tombol Date Picker diklik
        btnDatePicker.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Calendar c = Calendar.getInstance();
                int year = c.get(Calendar.YEAR);
                int month = c.get(Calendar.MONTH);
                int day = c.get(Calendar.DAY_OF_MONTH);

                DatePickerDialog datePickerDialog = new DatePickerDialog(MainActivity.this,
                        new DatePickerDialog.OnDateSetListener() {
                            @Override
                            public void onDateSet(DatePicker view, int year, int monthOfYear, int dayOfMonth) {
                                tanggalLahir = dayOfMonth + "-" + (monthOfYear + 1) + "-" + year;
                                tvTanggalTerpilih.setText(tanggalLahir);
                            }
                        }, year, month, day);
                datePickerDialog.show();
            }
        });

        // Aksi saat Tombol Simpan diklik
        btnSimpan.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String nim = etNim.getText().toString();
                String nama = etNama.getText().toString();

                // Ambil data Jenis Kelamin (Radio Button)
                int selectedRbId = rgJenisKelamin.getCheckedRadioButtonId();
                String jenisKelamin = "";
                if (selectedRbId != -1) {
                    RadioButton rb = findViewById(selectedRbId);
                    jenisKelamin = rb.getText().toString();
                }

                // Ambil data Prodi (Spinner)
                String prodi = spProdi.getSelectedItem().toString();

                // Ambil data Minat (Checkbox - Bisa multi-select)
                StringBuilder minat = new StringBuilder();
                if (cbDesktop.isChecked()) minat.append("Desktop ");
                if (cbWeb.isChecked()) minat.append("Web ");
                if (cbAndroid.isChecked()) minat.append("Android ");
                if (cbIos.isChecked()) minat.append("iOS ");

                // Validasi input kosong
                if(nim.isEmpty() || nama.isEmpty() || jenisKelamin.isEmpty() || tanggalLahir.isEmpty()) {
                    Toast.makeText(MainActivity.this, "Mohon lengkapi semua data!", Toast.LENGTH_SHORT).show();
                    return;
                }

                // Kirim data ke DetailActivity menggunakan Intent
                Intent intent = new Intent(MainActivity.this, DetailActivity.class);
                intent.putExtra("EXTRA_NIM", nim);
                intent.putExtra("EXTRA_NAMA", nama);
                intent.putExtra("EXTRA_JK", jenisKelamin);
                intent.putExtra("EXTRA_TGL", tanggalLahir);
                intent.putExtra("EXTRA_PRODI", prodi);
                intent.putExtra("EXTRA_MINAT", minat.toString().trim());
                startActivity(intent);
            }
        });
    }
}