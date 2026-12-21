package com.example.modul1;

import android.os.Bundle;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;

public class LeaderboardActivity extends AppCompatActivity {

    TextView leaderboard;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_leaderboard);

        leaderboard = findViewById(R.id.leaderboardText);

        leaderboard.setText(
                "1. Ade - 100\n" +
                        "2. Budi - 90\n" +
                        "3. Siti - 80"
        );
    }
}