package com.example.modul1;

import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {

    Button materi, quiz, leaderboard;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        materi = findViewById(R.id.materi);
        quiz = findViewById(R.id.quiz);
        leaderboard = findViewById(R.id.leaderboard);

        materi.setOnClickListener(v ->
                startActivity(new Intent(this, MateriActivity.class)));

        quiz.setOnClickListener(v ->
                startActivity(new Intent(this, QuizActivity.class)));

        leaderboard.setOnClickListener(v ->
                startActivity(new Intent(this, LeaderboardActivity.class)));
    }
}