package com.medreminder.app;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.Space;
import android.widget.TextView;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

public class ReminderActivity extends Activity {
    private final Handler handler = new Handler(Looper.getMainLooper());
    private TextView timeView;
    private TextView dateView;
    private List<String> group;
    private String sessionDate;
    private BroadcastReceiver closeReceiver;
    private boolean receiverRegistered;

    private final Runnable ticker = createTicker();

    private Runnable createTicker() {
        return new Runnable() {
            @Override
            public void run() {
                LocalDateTime now = LocalDateTime.now();
                if (!now.toLocalDate().toString().equals(sessionDate)) {
                    ReminderService.requestMidnightStop(ReminderActivity.this);
                    finish();
                    return;
                }
                timeView.setText(TimeUtils.HM.format(now));
                dateView.setText(TimeUtils.DATE_CN.format(now) + "　"
                        + TimeUtils.weekdayCn(now.toLocalDate()));
                handler.postDelayed(this, 1000);
            }
        };
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        Store store = new Store(this);
        group = Store.splitIds(getIntent().getStringExtra("group"));
        if (group.isEmpty()) group = store.getActiveGroup();
        if (group.isEmpty()) {
            finish();
            return;
        }

        sessionDate = LocalDate.now().toString();

        if (Build.VERSION.SDK_INT >= 27) {
            setShowWhenLocked(true);
            setTurnScreenOn(true);
        }
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                | WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                | WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON);

        buildUi();
        Ui.hideSystemBars(this);
        registerCloseReceiver();
        ticker.run();
    }

    private void buildUi() {
        int height = getResources().getDisplayMetrics().heightPixels;
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.BLACK);
        root.setPadding(Ui.dp(this, 20),
                (int) (height * 0.13f),
                Ui.dp(this, 20),
                (int) (height * 0.09f));

        timeView = Ui.text(this, "--:--", 96, Color.WHITE);
        timeView.setGravity(Gravity.CENTER);
        timeView.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        timeView.setSingleLine(true);
        timeView.setLetterSpacing(-0.02f);
        timeView.setAutoSizeTextTypeUniformWithConfiguration(
                40, 96, 1, TypedValue.COMPLEX_UNIT_SP);
        LinearLayout.LayoutParams timeParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 132));
        root.addView(timeView, timeParams);

        dateView = Ui.text(this, "", 18, Color.WHITE);
        dateView.setGravity(Gravity.CENTER);
        dateView.setSingleLine(true);
        dateView.setAutoSizeTextTypeUniformWithConfiguration(
                12, 20, 1, TypedValue.COMPLEX_UNIT_SP);
        LinearLayout.LayoutParams dateParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 30));
        dateParams.topMargin = Ui.dp(this, 14);
        root.addView(dateView, dateParams);

        Space flexible = new Space(this);
        root.addView(flexible, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        TextView snooze = actionButton("稍后提醒");
        root.addView(snooze, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 72)));
        snooze.setOnClickListener(v -> {
            ReminderService.requestSnooze(this, group);
            finish();
        });

        Space gap = new Space(this);
        root.addView(gap, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 36)));

        TextView stop = actionButton("停止");
        root.addView(stop, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 72)));
        stop.setOnClickListener(v -> {
            new Store(this).markTaken(group, LocalDate.now());
            ReminderService.requestStop(this, group);
            finish();
        });

        setContentView(root);
    }

    private TextView actionButton(String label) {
        TextView view = Ui.text(this, label, 46, Color.WHITE);
        view.setGravity(Gravity.CENTER);
        view.setSingleLine(true);
        view.setLetterSpacing(0.1f);
        view.setClickable(true);
        view.setFocusable(true);
        view.setAutoSizeTextTypeUniformWithConfiguration(
                28, 46, 1, TypedValue.COMPLEX_UNIT_SP);
        Ui.pressAlpha(view);
        return view;
    }

    private void registerCloseReceiver() {
        closeReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                finish();
            }
        };
        IntentFilter filter = new IntentFilter(ReminderService.ACTION_CLOSED);
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(closeReceiver, filter, Context.RECEIVER_NOT_EXPORTED);
        } else {
            registerReceiver(closeReceiver, filter);
        }
        receiverRegistered = true;
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        List<String> next = Store.splitIds(intent.getStringExtra("group"));
        if (!next.isEmpty()) group = next;
    }

    @Override
    public void onBackPressed() {
        // 必须由用户选择“稍后提醒”或“停止”
    }

    @Override
    protected void onDestroy() {
        handler.removeCallbacks(ticker);
        if (receiverRegistered && closeReceiver != null) {
            try {
                unregisterReceiver(closeReceiver);
            } catch (Exception ignored) {
            }
        }
        super.onDestroy();
    }
}
