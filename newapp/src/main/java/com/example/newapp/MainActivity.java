package com.example.newapp;

import android.os.Bundle;
import android.widget.CheckBox;
import android.widget.ProgressBar;
import android.widget.TextView;

import androidx.appcompat.app.AppCompatActivity;

public class MainActivity extends AppCompatActivity {
    private CheckBox[] tasks;
    private ProgressBar progressBar;
    private TextView progressLabel;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        progressBar = findViewById(R.id.dailyProgress);
        progressLabel = findViewById(R.id.progressLabel);

        tasks = new CheckBox[] {
                findViewById(R.id.taskWorkout),
                findViewById(R.id.taskReading),
                findViewById(R.id.taskLearning),
                findViewById(R.id.taskCoding),
                findViewById(R.id.taskPlanning)
        };

        for (CheckBox task : tasks) {
            task.setOnCheckedChangeListener((button, checked) -> updateProgress());
        }
        updateProgress();
    }

    private void updateProgress() {
        int completed = 0;
        for (CheckBox task : tasks) {
            if (task.isChecked()) completed++;
        }
        progressBar.setProgress(completed * 20);
        progressLabel.setText(completed + " of " + tasks.length + " tasks completed");
    }
}