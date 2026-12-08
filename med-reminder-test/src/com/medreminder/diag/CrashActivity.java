package com.medreminder.diag;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

public class CrashActivity extends Activity {
    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        String text = getIntent().getStringExtra("stack");
        if (text == null) {
            try {
                File f = new File(getFilesDir(), "last_crash.txt");
                if (f.exists()) {
                    text = new String(Files.readAllBytes(f.toPath()), StandardCharsets.UTF_8);
                }
            } catch (Throwable ignored) {
            }
        }
        if (text == null) text = "没有捕获到错误信息。";
        final String crashText = text;

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.BLACK);
        root.setPadding(dp(20), dp(28), dp(20), dp(20));

        TextView title = new TextView(this);
        title.setText("测试版启动异常");
        title.setTextColor(Color.WHITE);
        title.setTextSize(20);
        title.setGravity(Gravity.CENTER);
        root.addView(title);

        TextView hint = new TextView(this);
        hint.setText("请截图这一页发给开发者；也可以点下面按钮复制错误信息。");
        hint.setTextColor(0xFFBBBBBB);
        hint.setTextSize(13);
        hint.setPadding(0, dp(10), 0, dp(10));
        root.addView(hint);

        ScrollView scroll = new ScrollView(this);
        TextView tv = new TextView(this);
        tv.setText(crashText);
        tv.setTextColor(0xFFE0E0E0);
        tv.setTextSize(11);
        tv.setTypeface(Typeface.MONOSPACE);
        tv.setTextIsSelectable(true);
        scroll.addView(tv);
        root.addView(scroll, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        Button copy = new Button(this);
        copy.setText("复制错误信息");
        copy.setOnClickListener(v -> {
            try {
                ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
                cm.setPrimaryClip(ClipData.newPlainText("crash", crashText));
                Toast.makeText(this, "已复制", Toast.LENGTH_SHORT).show();
            } catch (Throwable ignored) {
            }
        });
        root.addView(copy);
        setContentView(root);
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }
}
