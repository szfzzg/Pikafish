package com.medreminder.diag;

import android.app.Activity;
import android.app.AlertDialog;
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
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

public class MainActivity extends Activity {
    private static final String ACTION_REFRESH = "com.medreminder.diag.REFRESH";
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable ticker = createTicker();
    private Store store;
    private String today;
    private TextView clock;
    private MedTableView table;
    private TextView nextTime;
    private TextView powerBtn;
    private LinearLayout mainLayer;
    private FrameLayout idleLayer;
    private TextView idleClock;
    private TextView pageText;
    private TextView prevBtn;
    private TextView nextBtn;
    private int page = 0;
    private boolean idle = false;
    private String diagApi = "未测试";
    private String diagReceiver = "未测试";
    private String diagUi = "未测试";

    @Override protected void onCreate(Bundle savedInstanceState) {
        try {
            super.onCreate(savedInstanceState);
            diagApi = testOriginalApi30();
            store = new Store(this);
            today = LocalDate.now().toString();
            buildUi();
            Ui.hideSystemBars(this);
            diagUi = "主界面创建成功";
        } catch (Throwable t) {
            showCrash(t);
        }
    }

    private String testOriginalApi30() {
        if (Build.VERSION.SDK_INT < 30) return "Android 10 及以下，跳过";
        try {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController controller = getWindow().getInsetsController();
            if (controller != null) {
                controller.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                controller.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
            }
            return "正常（没有异常）";
        } catch (Throwable t) {
            return "异常：" + Log.getStackTraceString(t);
        }
    }

    private String testReceiver() {
        try {
            IntentFilter filter = new IntentFilter(ACTION_REFRESH);
            BroadcastReceiver r = new BroadcastReceiver() {
                @Override public void onReceive(Context context, Intent intent) {
                }
            };
            if (Build.VERSION.SDK_INT >= 33) {
                registerReceiver(r, filter, Context.RECEIVER_NOT_EXPORTED);
            } else {
                registerReceiver(r, filter);
            }
            try {
                unregisterReceiver(r);
            } catch (Throwable ignored) {
            }
            return "正常（没有异常）";
        } catch (Throwable t) {
            return "异常：" + Log.getStackTraceString(t);
        }
    }

    private Runnable createTicker() {
        return new Runnable() {
            @Override public void run() {
                try {
                    LocalDateTime now = LocalDateTime.now();
                    String day = now.toLocalDate().toString();
                    if (!day.equals(today)) {
                        today = day;
                        refresh();
                    }
                    String hhmm = String.format(java.util.Locale.US, "%02d:%02d", now.getHour(), now.getMinute());
                    if (clock != null) clock.setText(hhmm);
                    if (idle && idleClock != null) idleClock.setText(hhmm);
                    if (!idle) updateNextTime();
                    handler.postDelayed(this, 5000);
                } catch (Throwable ignored) {
                }
            }
        };
    }

    private void buildUi() {
        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(Ui.BG);
        buildMainLayer();
        buildIdleLayer();
        root.addView(mainLayer, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        root.addView(idleLayer, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
        idleLayer.setVisibility(View.GONE);
        setContentView(root);
    }

    private void buildMainLayer() {
        mainLayer = new LinearLayout(this);
        mainLayer.setOrientation(LinearLayout.VERTICAL);
        mainLayer.setBackgroundColor(Ui.BG);
        int pad = dp(24);
        mainLayer.setPadding(pad, pad, pad, dp(18));

        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        clock = Ui.text(this, "--:--", 30, Ui.TEXT);
        clock.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        clock.setLetterSpacing(0.04f);
        top.addView(clock);
        View spacer = new View(this);
        top.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
        powerBtn = Ui.text(this, "关", 16, Color.WHITE);
        powerBtn.setGravity(Gravity.CENTER);
        powerBtn.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        powerBtn.setBackground(Ui.circle(this, Ui.RED, 0, 0));
        top.addView(powerBtn, new LinearLayout.LayoutParams(dp(44), dp(44)));
        powerBtn.setOnClickListener(v -> Toast.makeText(this, "测试版暂不启用提醒功能", Toast.LENGTH_SHORT).show());
        mainLayer.addView(top, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        TextView caption = Ui.text(this, "今日服药提醒 · 时间与药品", 13, Ui.MUTED);
        LinearLayout.LayoutParams cap = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cap.topMargin = dp(6);
        mainLayer.addView(caption, cap);

        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(Ui.roundFill(this, Ui.CARD, 18));
        card.setPadding(dp(18), dp(16), dp(18), dp(14));
        card.setElevation(dp(1));
        card.addView(Ui.text(this, "下一次提醒", 12, Ui.MUTED));
        nextTime = Ui.text(this, "--:--", 40, Ui.TEXT);
        nextTime.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        nextTime.setLetterSpacing(0.03f);
        LinearLayout.LayoutParams nt = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        nt.topMargin = dp(2);
        card.addView(nextTime, nt);
        TextView nextCaption = Ui.text(this, "测试版：仅验证启动与主界面", 12, Ui.MUTED);
        LinearLayout.LayoutParams nc = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        nc.topMargin = dp(2);
        card.addView(nextCaption, nc);
        LinearLayout.LayoutParams cardParams = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cardParams.topMargin = dp(20);
        mainLayer.addView(card, cardParams);

        table = new MedTableView(this);
        LinearLayout.LayoutParams tableParams = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
        tableParams.topMargin = dp(16);
        mainLayer.addView(table, tableParams);

        LinearLayout bottom = new LinearLayout(this);
        bottom.setOrientation(LinearLayout.HORIZONTAL);
        bottom.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams bottomParams = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        bottomParams.topMargin = dp(14);
        mainLayer.addView(bottom, bottomParams);

        TextView menu = addBarButton("≡", 22);
        menu.setOnClickListener(v -> showDiagnostics());
        bottom.addView(menu);
        View bspacer = new View(this);
        bottom.addView(bspacer, new LinearLayout.LayoutParams(0, 1, 1f));
        prevBtn = addBarButton("◀", 16);
        bottom.addView(prevBtn);
        pageText = Ui.text(this, "1", 16, Ui.TEXT);
        pageText.setGravity(Gravity.CENTER);
        pageText.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        bottom.addView(pageText, new LinearLayout.LayoutParams(dp(36), dp(36)));
        nextBtn = addBarButton("▶", 16);
        bottom.addView(nextBtn);
        TextView hide = Ui.text(this, "隐藏", 12, Color.WHITE);
        hide.setGravity(Gravity.CENTER);
        hide.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        hide.setBackground(Ui.roundFill(this, Ui.RED, 10));
        LinearLayout.LayoutParams hp = new LinearLayout.LayoutParams(dp(64), dp(36));
        hp.leftMargin = dp(10);
        bottom.addView(hide, hp);
        hide.setOnClickListener(v -> setIdle(true));
        prevBtn.setOnClickListener(v -> {
            if (page > 0) {
                page--;
                refresh();
            }
        });
        nextBtn.setOnClickListener(v -> {
            if ((page + 1) * 10 < store.getMeds().size()) {
                page++;
                refresh();
            }
        });
    }

    private TextView addBarButton(String text, float size) {
        TextView v = Ui.text(this, text, size, Ui.TEXT);
        v.setGravity(Gravity.CENTER);
        v.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        v.setBackground(Ui.circle(this, 0xFF151515, Ui.LINE, 1));
        v.setLayoutParams(new LinearLayout.LayoutParams(dp(36), dp(36)));
        return v;
    }

    private void buildIdleLayer() {
        idleLayer = new FrameLayout(this);
        idleLayer.setBackground(Ui.roundFill(this, 0xFF070707, 22));
        idleLayer.setPadding(dp(24), dp(24), dp(24), dp(24));
        idleLayer.setVisibility(View.GONE);
        LinearLayout center = new LinearLayout(this);
        center.setOrientation(LinearLayout.VERTICAL);
        center.setGravity(Gravity.CENTER);
        TextView label = Ui.text(this, "点击任意位置返回", 13, Ui.MUTED);
        label.setGravity(Gravity.CENTER);
        center.addView(label);
        idleClock = Ui.text(this, "00:00", 64, Ui.TEXT);
        idleClock.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        idleClock.setLetterSpacing(0.03f);
        idleClock.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cp.topMargin = dp(4);
        center.addView(idleClock, cp);
        TextView caption = Ui.text(this, "服药语音提醒运行中", 13, Ui.MUTED);
        caption.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams ccp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        ccp.topMargin = dp(6);
        center.addView(caption, ccp);
        idleLayer.addView(center, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT, Gravity.CENTER));
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.addView(Ui.text(this, "下一次提醒", 13, Ui.MUTED));
        View sp = new View(this);
        bar.addView(sp, new LinearLayout.LayoutParams(0, 1, 1f));
        TextView next = Ui.text(this, "--:--", 24, Ui.TEXT);
        next.setTypeface(Typeface.create(Typeface.MONOSPACE, Typeface.BOLD));
        bar.addView(next);
        FrameLayout.LayoutParams bp = new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT);
        bp.gravity = Gravity.BOTTOM;
        idleLayer.addView(bar, bp);
        idleLayer.setOnClickListener(v -> setIdle(false));
    }

    private void setIdle(boolean value) {
        idle = value;
        mainLayer.setVisibility(value ? View.GONE : View.VISIBLE);
        idleLayer.setVisibility(value ? View.VISIBLE : View.GONE);
        if (value) {
            idleClock.setText(TimeUtils.format(LocalTime.now()));
        }
    }

    private void refresh() {
        List<Med> meds = store.getMeds();
        if (page * 10 >= meds.size()) page = Math.max(0, (meds.size() - 1) / 10);
        table.setData(meds, page, today);
        int pages = Math.max(1, (meds.size() + 9) / 10);
        pageText.setText(String.valueOf(page + 1));
        prevBtn.setEnabled(page > 0);
        nextBtn.setEnabled(page + 1 < pages);
        prevBtn.setAlpha(page > 0 ? 1f : 0.35f);
        nextBtn.setAlpha(page + 1 < pages ? 1f : 0.35f);
        updateNextTime();
        updatePowerUi();
    }

    private void updateNextTime() {
        LocalDateTime next = TimeUtils.nextForAll(store.getMeds(), LocalDateTime.now());
        if (next == null) {
            nextTime.setText("--:--");
        } else {
            nextTime.setText(TimeUtils.format(next.toLocalTime()));
        }
    }

    private void updatePowerUi() {
        boolean on = store.isPowerOn();
        powerBtn.setText(on ? "开" : "关");
        powerBtn.setBackground(Ui.circle(this, on ? Ui.GREEN : Ui.RED, 0, 0));
    }

    private void showDiagnostics() {
        String msg = "设备：" + Build.MANUFACTURER + " " + Build.MODEL
            + "\nAndroid：" + Build.VERSION.RELEASE + "（API " + Build.VERSION.SDK_INT + "）"
            + "\n\n主界面创建：" + diagUi
            + "\n\n旧版全屏代码（原版 App 启动时调用）：\n" + diagApi
            + "\n\n动态注册刷新广播：\n" + diagReceiver
            + "\n\n测试版不包含提醒、设置和语音功能。请把这一页截图发给开发者。";
        new AlertDialog.Builder(this)
            .setTitle("测试版诊断")
            .setMessage(msg)
            .setPositiveButton("关闭", null)
            .show();
    }

    private void showCrash(Throwable t) {
        try {
            String trace = Log.getStackTraceString(t);
            ScrollView scroll = new ScrollView(this);
            TextView tv = new TextView(this);
            tv.setText("测试版启动异常\n\n" + trace + "\n\n请截图这一页发给开发者。");
            tv.setTextColor(Color.WHITE);
            tv.setTextSize(11);
            tv.setTypeface(Typeface.MONOSPACE);
            tv.setBackgroundColor(Color.BLACK);
            tv.setPadding(dp(16), dp(24), dp(16), dp(16));
            tv.setTextIsSelectable(true);
            scroll.addView(tv);
            setContentView(scroll);
        } catch (Throwable ignored) {
        }
    }

    @Override protected void onResume() {
        super.onResume();
        try {
            refresh();
            handler.removeCallbacks(ticker);
            handler.post(ticker);
            diagReceiver = testReceiver();
        } catch (Throwable t) {
            showCrash(t);
        }
    }

    @Override protected void onPause() {
        super.onPause();
        handler.removeCallbacks(ticker);
    }

    private int dp(int v) {
        return Ui.dp(this, v);
    }
}
