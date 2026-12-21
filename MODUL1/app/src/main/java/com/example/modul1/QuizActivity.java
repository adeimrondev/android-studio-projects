package com.example.modul1;

import android.os.Bundle;
import android.widget.*;
import androidx.appcompat.app.AppCompatActivity;

public class QuizActivity extends AppCompatActivity {

    RadioGroup jawaban;
    Button cek;
    TextView hasil;
    int skor = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_quiz);

        jawaban = findViewById(R.id.jawaban);
        cek = findViewById(R.id.cek);
        hasil = findViewById(R.id.hasil);

        cek.setOnClickListener(v -> {

            int selected = jawaban.getCheckedRadioButtonId();

            if(selected == R.id.a){
                skor = 100;
                hasil.setText("Benar! Nilai: " + skor);
            } else {
                hasil.setText("Salah!");
            }
        });
    }
}