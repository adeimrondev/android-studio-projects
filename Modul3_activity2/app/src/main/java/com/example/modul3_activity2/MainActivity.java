package com.example.modul3_activity2;

import android.content.Intent; //
import android.os.Bundle;
import android.view.View; //
import android.widget.Button;

import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;

public class MainActivity extends AppCompatActivity {

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_main);

        // 1. Inisialisasikan button (Pastikan ID sesuai dengan di XML)
        Button btnPindah = findViewById(R.id.btn_pindah_halaman);

        // 2. Aksi ketika button diklik menggunakan Java Listener
        btnPindah.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                // Parameter Intent: (Context, Kelas Tujuan)
                Intent intent = new Intent(MainActivity.this, ActivityKedua.class);
                startActivity(intent);
            }
        });

        // Pengaturan Insets untuk EdgeToEdge
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main), (v, insets) -> {
            Insets systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars());
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom);
            return insets;
        });
    }
}