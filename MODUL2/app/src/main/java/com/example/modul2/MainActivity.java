package com.example.modul2;

import android.os.Bundle;
import android.view.View; // WAJIB
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.RadioGroup;
import android.widget.TextView;

import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {

    int gajiStatus, gajiGolongan;
    RadioGroup golongan;
    CheckBox status;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_main);
    }

    public void hitung(View v){
        // Ambil nama
        EditText nama = findViewById(R.id.nama);
        TextView outputNama = findViewById(R.id.outputNama);
        String name = nama.getText().toString();
        outputNama.setText("Nama: " + name);

        // Status menikah
        status = findViewById(R.id.cbMenikah);
        TextView outputStatus = findViewById(R.id.outputStatus);

        if(status.isChecked()) {
            gajiStatus = 500000;
            outputStatus.setText("Status: Menikah");
        } else {
            gajiStatus = 0;
            outputStatus.setText("Status: Belum Menikah");
        }

        // Golongan
        golongan = findViewById(R.id.rgGolongan);
        int gol = golongan.getCheckedRadioButtonId();

        if (gol == R.id.rbGolongan1){
            gajiGolongan = 1000000;
        } else if (gol == R.id.rbGolongan2){
            gajiGolongan = 2000000;
        }

        // Total gaji
        int totalGaji = gajiStatus + gajiGolongan;

        TextView total = findViewById(R.id.outputGaji);
        total.setText("Rp " + totalGaji);
    }
}