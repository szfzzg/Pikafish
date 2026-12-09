package com.medreminder.app;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.NotificationManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

public class MainActivity extends Activity {
    private static final int REQ_NOTIFICATIONS = 1001;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private Store store;
    private MedTableView table;
    private TextView nextTime;
    private TextView powerBtn;
    private TextView pageText;
    private TextView prevBtn;
    private TextView nextBtn;
    private TextView idleClock;
    private LinearLayout mainLayer;
    private FrameLayout idleLayer;
    private BroadcastReceiver refreshReceiver;
    private boolean refreshReceiverRegistered;
    private boolean hiddenMode;
    private boolean waitingForPermissionReturn;
    private boolean pNotif;
    private boolean pExact;
    private boolean pFull;
    private boolean pBattery;
    private int page;
    private String today;

    private final Runnable ticker = createTicker();

    private Runnable createTicker() {
        return new Runnable() {
            @Override
            public void run() {
                LocalDateTime now = LocalDateTime.now();
                String day = now.toLocalDate().toString();
                if (!day.equals(today)) {
                    today = day;
                    refresh();
                }

                idleClock.setText(TimeUtils.HM.format(now));
                if (!hiddenMode) {
                    updateNextTime();
                }
                handler.postDelayed(this, 1000);
            }
        };
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        store = new Store(this);
        today = LocalDate.now().toString();
        buildUi();
        Ui.hideSystemBars(this);
    }

    private void buildUi() {
        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(Color.BLACK);

        buildMainLayer();
        buildIdleLayer();

        root.addView(mainLayer, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));
        root.addView(idleLayer, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));
        idleLayer.setVisibility(View.GONE);

        setContentView(root);
    }

    private void buildMainLayer() {
        mainLayer = new LinearLayout(this);
        mainLayer.setOrientation(LinearLayout.VERTICAL);
        mainLayer.setBackgroundColor(Color.BLACK);
        mainLayer.setPadding(Ui.dp(this, 16), Ui.dp(this, 20),
                Ui.dp(this, 16), Ui.dp(this, 10));

        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.TOP);
        top.setPadding(Ui.dp(this, 6), Ui.dp(this, 2), Ui.dp(this, 6), 0);

        nextTime = Ui.text(this, "--:--", 36, Color.BLACK);
        nextTime.setGravity(Gravity.CENTER);
        nextTime.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        nextTime.setBackground(Ui.circle(this, Color.WHITE, Ui.PINK, 6));
        top.addView(nextTime, new LinearLayout.LayoutParams(
                Ui.dp(this, 150), Ui.dp(this, 150)));

        View spacer = new View(this);
        top.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));

        powerBtn = Ui.text(this, "关", 30, Color.WHITE);
        powerBtn.setGravity(Gravity.CENTER);
        powerBtn.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        powerBtn.setBackground(Ui.circle(this, Ui.RED, 0, 0));
        LinearLayout.LayoutParams powerParams = new LinearLayout.LayoutParams(
                Ui.dp(this, 88), Ui.dp(this, 88));
        powerParams.topMargin = Ui.dp(this, 14);
        top.addView(powerBtn, powerParams);
        powerBtn.setOnClickListener(v -> togglePower());
        Ui.pressAlpha(powerBtn);

        mainLayer.addView(top, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));

        TextView caption = Ui.text(this, "文本展示框", 18, 0xFFF2F2F2);
        caption.setGravity(Gravity.CENTER);
        caption.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams captionParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        captionParams.topMargin = Ui.dp(this, 22);
        captionParams.bottomMargin = Ui.dp(this, 10);
        mainLayer.addView(caption, captionParams);

        table = new MedTableView(this);
        mainLayer.addView(table, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        LinearLayout bottomBar = buildMainBottomBar();
        LinearLayout.LayoutParams bottomParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        bottomParams.topMargin = Ui.dp(this, 14);
        mainLayer.addView(bottomBar, bottomParams);
    }

    private LinearLayout buildMainBottomBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout menu = new LinearLayout(this);
        menu.setOrientation(LinearLayout.VERTICAL);
        menu.setGravity(Gravity.CENTER_VERTICAL);
        menu.setClickable(true);
        menu.setFocusable(true);
        menu.setContentDescription("设置");
        Ui.pressAlpha(menu);
        for (int i = 0; i < 3; i++) {
            View line = new View(this);
            line.setBackgroundColor(Color.WHITE);
            LinearLayout.LayoutParams lineParams = new LinearLayout.LayoutParams(
                    Ui.dp(this, 28), Ui.dp(this, 2));
            if (i < 2) lineParams.bottomMargin = Ui.dp(this, 6);
            menu.addView(line, lineParams);
        }
        menu.setOnClickListener(v ->
                startActivity(new Intent(MainActivity.this, SettingsActivity.class)));
        bar.addView(menu, new LinearLayout.LayoutParams(
                Ui.dp(this, 36), Ui.dp(this, 45)));

        prevBtn = addBarButton(bar, "上一页");
        pageText = new TextView(this);
        pageText.setText("1");
        pageText.setTextSize(14);
        pageText.setTextColor(Color.BLACK);
        pageText.setGravity(Gravity.CENTER);
        pageText.setBackground(Ui.roundFill(this, 0xFFF5F5F5, 1));
        LinearLayout.LayoutParams pageParams = new LinearLayout.LayoutParams(
                Ui.dp(this, 46), Ui.dp(this, 45));
        pageParams.leftMargin = Ui.dp(this, 7);
        bar.addView(pageText, pageParams);

        nextBtn = addBarButton(bar, "下一页");
        TextView hideBtn = addBarButton(bar, "隐藏");

        prevBtn.setOnClickListener(v -> {
            if (page > 0) {
                page--;
                refresh();
            }
        });
        nextBtn.setOnClickListener(v -> {
            page++;
            refresh();
        });
        hideBtn.setOnClickListener(v -> setIdle(true));

        return bar;
    }

    private TextView addBarButton(LinearLayout bar, String label) {
        TextView button = Ui.whiteButton(this, label, 14);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                0, Ui.dp(this, 45), 1f);
        params.leftMargin = Ui.dp(this, 7);
        bar.addView(button, params);
        return button;
    }

    private void buildIdleLayer() {
        idleLayer = new FrameLayout(this);
        idleLayer.setBackground(Ui.roundFill(this, 0xFF070707, 22));
        idleLayer.setPadding(Ui.dp(this, 24), Ui.dp(this, 24),
                Ui.dp(this, 24), Ui.dp(this, 24));
        idleLayer.setVisibility(View.GONE);

        LinearLayout center = new LinearLayout(this);
        center.setOrientation(LinearLayout.VERTICAL);
        center.setGravity(Gravity.CENTER);

        View dot = new View(this);
        dot.setBackground(Ui.circle(this, Ui.GREEN, 0, 0));
        center.addView(dot, new LinearLayout.LayoutParams(
                Ui.dp(this, 9), Ui.dp(this, 9)));

        TextView label = Ui.text(this, "提醒程序运行中", 15, Color.parseColor("#666666"));
        label.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams labelParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        labelParams.topMargin = Ui.dp(this, 18);
        center.addView(label, labelParams);

        idleClock = Ui.text(this, "--:--", 44, Color.parseColor("#2C2C2C"));
        idleClock.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams clockParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        clockParams.topMargin = Ui.dp(this, 10);
        center.addView(idleClock, clockParams);

        TextView hint = Ui.text(this, "点击任意位置显示主界面", 13, Color.parseColor("#555555"));
        hint.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams hintParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        hintParams.topMargin = Ui.dp(this, 18);
        center.addView(hint, hintParams);

        idleLayer.addView(center, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT, Gravity.CENTER));

        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.addView(Ui.text(this, "下一次提醒", 13, Color.parseColor("#666666")));
        View spacer = new View(this);
        bar.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
        TextView next = Ui.text(this, "--:--", 24, Color.parseColor("#AAAAAA"));
        next.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        bar.addView(next);
        FrameLayout.LayoutParams barParams = new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT);
        barParams.gravity = Gravity.BOTTOM;
        idleLayer.addView(bar, barParams);

        idleLayer.setOnClickListener(v -> setIdle(false));
    }

    private void refresh() {
        today = LocalDate.now().toString();
        List<Med> meds = store.getMeds();
        int pages = Math.max(1, (meds.size() + 9) / 10);
        if (page >= pages) page = pages - 1;
        if (page < 0) page = 0;

        table.setData(meds, page, today);
        pageText.setText(String.valueOf(page + 1));

        prevBtn.setEnabled(page > 0);
        prevBtn.setAlpha(page > 0 ? 1f : 0.32f);
        nextBtn.setEnabled(page < pages - 1);
        nextBtn.setAlpha(page < pages - 1 ? 1f : 0.32f);

        updateNextTime();
        updatePowerUi();
    }

    private void updateNextTime() {
        LocalDateTime next = TimeUtils.nextForAll(store.getMeds(), LocalDateTime.now());
        nextTime.setText(next == null ? "--:--" : TimeUtils.HM.format(next));
    }

    private void updatePowerUi() {
        boolean on = store.isPowerOn();
        powerBtn.setText(on ? "开" : "关");
        powerBtn.setBackground(Ui.circle(this, on ? Ui.GREEN : Ui.RED, 0, 0));
    }

    private void togglePower() {
        boolean on = store.isPowerOn();
        if (!on) {
            store.setPowerOn(true);
            updatePowerUi();
            AlarmScheduler.scheduleAll(this);
            pNotif = false;
            pExact = false;
            pFull = false;
            pBattery = false;
            requestCriticalPermissions();
            Toast.makeText(this, "提醒已开启", Toast.LENGTH_SHORT).show();
        } else {
            store.setPowerOn(false);
            updatePowerUi();
            waitingForPermissionReturn = false;
            AlarmScheduler.cancelFollowUps(this);
            AlarmScheduler.scheduleAll(this);
            ReminderService.requestMidnightStop(this);
            Toast.makeText(this, "提醒已关闭", Toast.LENGTH_SHORT).show();
        }
    }

    private void requestCriticalPermissions() {
        if (!store.isPowerOn()) {
            return;
        }

        if (!pNotif) {
            pNotif = true;
            if (Build.VERSION.SDK_INT >= 33
                    && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                    != PackageManager.PERMISSION_GRANTED) {
                requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS},
                        REQ_NOTIFICATIONS);
                return;
            }
        }

        if (!pExact) {
            pExact = true;
            if (!AlarmScheduler.canExact(this)) {
                showPermissionDialog(
                        "开启精确闹钟",
                        "锁屏提醒需要“闹钟和提醒”权限，才能准时响起。",
                        new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM,
                                Uri.parse("package:" + getPackageName())));
                return;
            }
        }

        if (!pFull) {
            pFull = true;
            if (Build.VERSION.SDK_INT >= 34) {
                NotificationManager nm =
                        (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
                if (nm != null && !nm.canUseFullScreenIntent()) {
                    showPermissionDialog(
                            "开启全屏通知",
                            "锁屏提醒需要“全屏通知”权限，才能在锁屏上自动弹出。",
                            new Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT,
                                    Uri.parse("package:" + getPackageName())));
                    return;
                }
            }
        }

        if (!pBattery) {
            pBattery = true;
            PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
            if (pm != null && !pm.isIgnoringBatteryOptimizations(getPackageName())) {
                showPermissionDialog(
                        "保持后台运行",
                        "建议关闭电池优化，避免系统延迟或拦截锁屏提醒。",
                        new Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                                Uri.parse("package:" + getPackageName())));
                return;
            }
        }

        AlarmScheduler.scheduleAll(this);
    }

    private void showPermissionDialog(String title, String message, Intent settingsIntent) {
        if (isFinishing()) return;
        new AlertDialog.Builder(this)
                .setTitle(title)
                .setMessage(message)
                .setPositiveButton("去设置", (dialog, which) -> {
                    waitingForPermissionReturn = true;
                    try {
                        startActivity(settingsIntent);
                    } catch (Exception e) {
                        waitingForPermissionReturn = false;
                        requestCriticalPermissions();
                    }
                })
                .setNegativeButton("稍后", (dialog, which) -> {
                    // 用户可在下次开启提醒时再次授权
                })
                .show();
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions,
                                           int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_NOTIFICATIONS) {
            requestCriticalPermissions();
        }
    }

    private void setIdle(boolean idle) {
        hiddenMode = idle;
        mainLayer.setVisibility(idle ? View.GONE : View.VISIBLE);
        idleLayer.setVisibility(idle ? View.VISIBLE : View.GONE);
        if (!idle) {
            refresh();
        } else {
            idleClock.setText(TimeUtils.HM.format(LocalDateTime.now()));
        }
    }

    private void registerRefreshReceiver() {
        if (refreshReceiverRegistered) return;
        refreshReceiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                refresh();
            }
        };
        IntentFilter filter = new IntentFilter(ReminderService.ACTION_REFRESH);
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                registerReceiver(refreshReceiver, filter, Context.RECEIVER_NOT_EXPORTED);
            } else {
                registerReceiver(refreshReceiver, filter);
            }
            refreshReceiverRegistered = true;
        } catch (Throwable t) {
            refreshReceiverRegistered = false;
            refreshReceiver = null;
        }
    }

    private void unregisterRefreshReceiver() {
        if (!refreshReceiverRegistered) return;
        try {
            unregisterReceiver(refreshReceiver);
        } catch (Exception ignored) {
        }
        refreshReceiverRegistered = false;
        refreshReceiver = null;
    }

    @Override
    protected void onResume() {
        super.onResume();
        refresh();
        handler.removeCallbacks(ticker);
        handler.post(ticker);
        registerRefreshReceiver();
        if (waitingForPermissionReturn) {
            waitingForPermissionReturn = false;
            requestCriticalPermissions();
        }
    }

    @Override
    protected void onPause() {
        handler.removeCallbacks(ticker);
        unregisterRefreshReceiver();
        super.onPause();
    }
}
