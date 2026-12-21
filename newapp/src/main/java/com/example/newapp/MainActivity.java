package com.example.newapp;

import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import java.util.ArrayList;

public class MainActivity extends AppCompatActivity {
    private static final int BG = Color.rgb(11, 9, 18);
    private static final int CARD = Color.rgb(25, 20, 36);
    private static final int PURPLE = Color.rgb(155, 109, 255);
    private static final int MUTED = Color.rgb(170, 163, 184);
    private static final int WHITE = Color.WHITE;

    private final ArrayList<Task> tasks = new ArrayList<>();
    private LinearLayout root;
    private LinearLayout page;
    private String selectedTab = "Home";
    private String displayName = "Alex";

    private static class Task {
        String title;
        String time;
        boolean done;
        Task(String title, String time, boolean done) {
            this.title = title;
            this.time = time;
            this.done = done;
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(BG);
        getWindow().setNavigationBarColor(BG);

        tasks.add(new Task("Morning workout", "7:00 AM", true));
        tasks.add(new Task("Read 10 pages", "10:00 AM", true));
        tasks.add(new Task("Learn something new", "2:00 PM", true));
        tasks.add(new Task("Practice coding", "5:00 PM", false));
        tasks.add(new Task("Plan tomorrow", "9:00 PM", false));

        render();
    }

    private int dp(float value) {
        return (int) (value * getResources().getDisplayMetrics().density + 0.5f);
    }

    private GradientDrawable rounded(int color, int radius) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(dp(radius));
        return shape;
    }

    private TextView text(String value, int size, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        if (bold) view.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        return view;
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(this);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private LinearLayout.LayoutParams params(int width, int height) {
        return new LinearLayout.LayoutParams(width < 0 ? width : dp(width), height < 0 ? height : dp(height));
    }

    private void render() {
        root = column();
        root.setBackgroundColor(BG);
        root.setPadding(dp(22), dp(20), dp(22), dp(12));

        TextView brand = text("NEWAPP", 12, PURPLE, true);
        brand.setLetterSpacing(0.16f);
        root.addView(brand);

        TextView heading = text(pageTitle(), 27, WHITE, true);
        LinearLayout.LayoutParams headingParams = params(-1, -2);
        headingParams.topMargin = dp(10);
        root.addView(heading, headingParams);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(false);
        page = column();
        LinearLayout.LayoutParams pageParams = new LinearLayout.LayoutParams(-1, -2);
        pageParams.topMargin = dp(20);
        page.setPadding(0, 0, 0, dp(14));
        buildPage();
        scroll.addView(page);
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1f));

        LinearLayout nav = new LinearLayout(this);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        nav.setGravity(Gravity.CENTER);
        nav.setBackground(rounded(CARD, 18));
        String[] tabs = {"Home", "Tasks", "Stats", "Profile"};
        String[] icons = {"⌂", "＋", "◷", "◎"};
        for (int i = 0; i < tabs.length; i++) {
            final String tab = tabs[i];
            LinearLayout item = column();
            item.setGravity(Gravity.CENTER);
            TextView icon = text(icons[i], 20, selectedTab.equals(tab) ? PURPLE : MUTED, true);
            TextView label = text(tab, 11, selectedTab.equals(tab) ? PURPLE : MUTED, selectedTab.equals(tab));
            item.addView(icon);
            item.addView(label);
            item.setPadding(0, dp(8), 0, dp(7));
            item.setOnClickListener(v -> {
                selectedTab = tab;
                render();
            });
            nav.addView(item, new LinearLayout.LayoutParams(0, -1, 1f));
        }
        LinearLayout.LayoutParams navParams = params(-1, 58);
        navParams.topMargin = dp(10);
        root.addView(nav, navParams);
        setContentView(root);
    }

    private String pageTitle() {
        switch (selectedTab) {
            case "Tasks": return "Your tasks";
            case "Stats": return "Your progress";
            case "Profile": return "Your profile";
            default: return "Good evening 👋";
        }
    }

    private void buildPage() {
        switch (selectedTab) {
            case "Tasks": buildTasksPage(); break;
            case "Stats": buildStatsPage(); break;
            case "Profile": buildProfilePage(); break;
            default: buildHomePage();
        }
    }

    private void addGap(int height) {
        View gap = new View(this);
        page.addView(gap, params(1, height));
    }

    private TextView addSectionTitle(String value) {
        TextView title = text(value, 19, WHITE, true);
        page.addView(title);
        return title;
    }

    private LinearLayout card() {
        LinearLayout box = column();
        box.setPadding(dp(17), dp(17), dp(17), dp(17));
        box.setBackground(rounded(CARD, 19));
        page.addView(box, params(-1, -2));
        return box;
    }

    private void buildHomePage() {
        TextView date = text("YOUR DAILY RESET  •  MONDAY", 11, MUTED, true);
        date.setLetterSpacing(0.08f);
        page.addView(date);
        addGap(7);
        page.addView(text("Small steps make big changes.", 14, MUTED, false));
        addGap(22);

        LinearLayout progressCard = card();
        progressCard.addView(text("TODAY'S PROGRESS", 11, MUTED, true));
        addGapTo(progressCard, 9);
        TextView count = text(completedCount() + " of " + tasks.size() + " tasks completed", 21, WHITE, true);
        progressCard.addView(count);
        ProgressBar bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(100);
        bar.setProgress(tasks.isEmpty() ? 0 : completedCount() * 100 / tasks.size());
        bar.setProgressTintList(android.content.res.ColorStateList.valueOf(PURPLE));
        bar.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(Color.rgb(55, 45, 68)));
        LinearLayout.LayoutParams bp = params(-1, 8);
        bp.topMargin = dp(15);
        progressCard.addView(bar, bp);

        addGap(25);
        addSectionTitle("Today's tasks");
        addGap(10);
        addTaskRows(3);
        addGap(12);
        Button allTasks = actionButton("View all tasks");
        allTasks.setOnClickListener(v -> {
            selectedTab = "Tasks";
            render();
        });
        page.addView(allTasks, params(-1, 48));
    }

    private void buildTasksPage() {
        page.addView(text("Check off each small win as you complete it.", 14, MUTED, false));
        addGap(16);
        addTaskRows(tasks.size());
        addGap(16);
        Button add = actionButton("+  Add a task");
        add.setOnClickListener(v -> showAddTaskDialog());
        page.addView(add, params(-1, 50));
    }

    private void addTaskRows(int limit) {
        int shown = Math.min(limit, tasks.size());
        for (int i = 0; i < shown; i++) {
            final int index = i;
            Task task = tasks.get(i);
            LinearLayout row = new LinearLayout(this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(dp(12), dp(7), dp(12), dp(7));
            row.setBackground(rounded(CARD, 15));
            CheckBox check = new CheckBox(this);
            check.setButtonTintList(android.content.res.ColorStateList.valueOf(PURPLE));
            check.setChecked(task.done);
            check.setOnCheckedChangeListener((button, checked) -> {
                tasks.get(index).done = checked;
                if (selectedTab.equals("Home")) render();
                else render();
            });
            row.addView(check);
            LinearLayout labels = column();
            labels.setPadding(dp(5), dp(7), 0, dp(7));
            TextView title = text(task.title, 15, task.done ? MUTED : WHITE, true);
            if (task.done) title.setPaintFlags(title.getPaintFlags() | 0x10);
            labels.addView(title);
            TextView time = text(task.time, 12, MUTED, false);
            LinearLayout.LayoutParams tp = params(-2, -2);
            tp.topMargin = dp(3);
            labels.addView(time, tp);
            row.addView(labels, new LinearLayout.LayoutParams(0, -2, 1f));
            LinearLayout.LayoutParams rp = params(-1, -2);
            rp.bottomMargin = dp(9);
            page.addView(row, rp);
        }
    }

    private void buildStatsPage() {
        page.addView(text("A quick look at how you're doing.", 14, MUTED, false));
        addGap(18);
        LinearLayout box = card();
        box.addView(text("COMPLETED TODAY", 11, MUTED, true));
        addGapTo(box, 8);
        box.addView(text(completedCount() + " / " + tasks.size(), 34, PURPLE, true));
        ProgressBar bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(100);
        bar.setProgress(tasks.isEmpty() ? 0 : completedCount() * 100 / tasks.size());
        bar.setProgressTintList(android.content.res.ColorStateList.valueOf(PURPLE));
        LinearLayout.LayoutParams bp = params(-1, 8);
        bp.topMargin = dp(14);
        box.addView(bar, bp);

        addGap(14);
        LinearLayout second = card();
        second.addView(text("TASKS LEFT", 11, MUTED, true));
        addGapTo(second, 8);
        second.addView(text(String.valueOf(tasks.size() - completedCount()), 28, WHITE, true));
        addGap(14);
        LinearLayout third = card();
        third.addView(text("COMPLETION RATE", 11, MUTED, true));
        addGapTo(third, 8);
        int percent = tasks.isEmpty() ? 0 : completedCount() * 100 / tasks.size();
        third.addView(text(percent + "%", 28, WHITE, true));
    }

    private void buildProfilePage() {
        page.addView(text("YOUR ACCOUNT", 11, MUTED, true));
        addGap(12);
        LinearLayout profile = card();
        TextView avatar = text(initials(), 27, WHITE, true);
        avatar.setGravity(Gravity.CENTER);
        avatar.setBackground(rounded(PURPLE, 40));
        profile.addView(avatar, params(64, 64));
        addGapTo(profile, 13);
        profile.addView(text(displayName, 22, WHITE, true));
        addGapTo(profile, 5);
        profile.addView(text("Personal productivity space", 13, MUTED, false));

        addGap(15);
        Button edit = actionButton("Edit profile name");
        edit.setOnClickListener(v -> showEditNameDialog());
        page.addView(edit, params(-1, 49));

        addGap(12);
        Button about = actionButton("About NewApp");
        about.setOnClickListener(v -> new AlertDialog.Builder(this)
                .setTitle("About NewApp")
                .setMessage("A simple space to track your daily tasks, build habits and celebrate small wins.")
                .setPositiveButton("Got it", null)
                .show());
        page.addView(about, params(-1, 49));
    }

    private void addGapTo(LinearLayout parent, int height) {
        View gap = new View(this);
        parent.addView(gap, params(1, height));
    }

    private Button actionButton(String label) {
        Button button = new Button(this);
        button.setText(label);
        button.setTextColor(WHITE);
        button.setTextSize(14);
        button.setAllCaps(false);
        button.setBackground(rounded(PURPLE, 14));
        return button;
    }

    private int completedCount() {
        int count = 0;
        for (Task task : tasks) if (task.done) count++;
        return count;
    }

    private String initials() {
        String trimmed = displayName.trim();
        return trimmed.isEmpty() ? "A" : trimmed.substring(0, 1).toUpperCase();
    }

    private void showAddTaskDialog() {
        EditText input = new EditText(this);
        input.setSingleLine(true);
        input.setHint("e.g. Go for a walk");
        int padding = dp(20);
        input.setPadding(padding, padding, padding, padding);
        new AlertDialog.Builder(this)
                .setTitle("Add a new task")
                .setView(input)
                .setNegativeButton("Cancel", null)
                .setPositiveButton("Add", (dialog, which) -> {
                    String title = input.getText().toString().trim();
                    if (title.isEmpty()) {
                        Toast.makeText(this, "Enter a task name first", Toast.LENGTH_SHORT).show();
                    } else {
                        tasks.add(new Task(title, "Anytime", false));
                        render();
                        Toast.makeText(this, "Task added", Toast.LENGTH_SHORT).show();
                    }
                })
                .show();
    }

    private void showEditNameDialog() {
        EditText input = new EditText(this);
        input.setSingleLine(true);
        input.setText(displayName);
        input.setSelection(input.getText().length());
        input.setPadding(dp(20), dp(16), dp(20), dp(16));
        new AlertDialog.Builder(this)
                .setTitle("Edit your name")
                .setView(input)
                .setNegativeButton("Cancel", null)
                .setPositiveButton("Save", (dialog, which) -> {
                    String name = input.getText().toString().trim();
                    if (!name.isEmpty()) {
                        displayName = name;
                        render();
                        Toast.makeText(this, "Profile updated", Toast.LENGTH_SHORT).show();
                    }
                })
                .show();
    }
}
