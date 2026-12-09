package com.medreminder.app;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;

public final class Ui {
    public static final int BLACK = 0xFF000000;
    public static final int WHITE = 0xFFFFFFFF;
    public static final int RED = 0xFFD92F2F;
    public static final int GREEN = 0xFF1F9D4D;
    public static final int PINK = 0xFFE7A6A6;
    public static final int TABLE_BG = 0xFFF3F3F3;
    public static final int TABLE_LINE = 0xFFB8B8B8;
    public static final int TABLE_BORDER = 0xFF8F8F8F;
    public static final int STATUS_RED = 0xFFDF0000;
    public static final int STATUS_GREEN = 0xFF019A3D;
    public static final int GRAY_TEXT = 0xFFB9B9B9;
    public static final int DIM_TEXT = 0xFF666666;

    private Ui() {
    }

    public static int dp(Context context, float value) {
        return Math.round(TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, value,
                context.getResources().getDisplayMetrics()));
    }

    public static GradientDrawable fill(int color) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(color);
        return drawable;
    }

    public static GradientDrawable roundFill(Context context, int color, float radiusDp) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(color);
        drawable.setCornerRadius(dp(context, radiusDp));
        return drawable;
    }

    public static GradientDrawable stroke(Context context, int fillColor,
                                          int strokeColor, float strokeDp) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(fillColor);
        drawable.setStroke(dp(context, strokeDp), strokeColor);
        return drawable;
    }

    public static GradientDrawable circle(Context context, int fillColor,
                                          int strokeColor, float strokeDp) {
        GradientDrawable drawable = new GradientDrawable();
        drawable.setShape(GradientDrawable.OVAL);
        drawable.setColor(fillColor);
        if (strokeDp > 0) {
            drawable.setStroke(dp(context, strokeDp), strokeColor);
        }
        return drawable;
    }

    public static TextView text(Context context, CharSequence value, float sizeSp, int color) {
        TextView view = new TextView(context);
        view.setText(value);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        view.setTextColor(color);
        view.setIncludeFontPadding(false);
        return view;
    }

    public static TextView whiteButton(Context context, String label, float sizeSp) {
        TextView view = text(context, label, sizeSp, Color.BLACK);
        view.setGravity(Gravity.CENTER);
        view.setBackground(roundFill(context, 0xFFF5F5F5, 1));
        view.setClickable(true);
        view.setFocusable(true);
        pressAlpha(view);
        return view;
    }

    public static void pressAlpha(View view) {
        view.setOnTouchListener((v, event) -> {
            int action = event.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                v.setAlpha(0.6f);
            } else if (action == MotionEvent.ACTION_UP
                    || action == MotionEvent.ACTION_CANCEL) {
                v.setAlpha(1f);
            }
            return false;
        });
    }

    public static void hideSystemBars(Activity activity) {
        try {
            View decor = activity.getWindow().getDecorView();
            decor.setSystemUiVisibility(
                    View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                            | View.SYSTEM_UI_FLAG_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                            | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                            | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
            activity.getWindow().setStatusBarColor(0xFF000000);
            activity.getWindow().setNavigationBarColor(0xFF000000);
        } catch (Throwable ignored) {
        }
    }
}
