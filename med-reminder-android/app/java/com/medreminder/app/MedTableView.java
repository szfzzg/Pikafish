package com.medreminder.app;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.View;

import java.util.ArrayList;
import java.util.List;

public class MedTableView extends View {
    private static final int ROWS_PER_PAGE = 10;

    private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint linePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint textPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final Paint headerPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    private List<Med> meds = new ArrayList<>();
    private int page = 0;
    private String today = "";

    public MedTableView(Context context) {
        super(context);
        setWillNotDraw(false);
        setBackgroundColor(Color.TRANSPARENT);
        textPaint.setTypeface(Typeface.DEFAULT);
        headerPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
    }

    public void setData(List<Med> list, int pageIndex, String todayKey) {
        meds = list == null ? new ArrayList<>() : list;
        page = Math.max(0, pageIndex);
        today = todayKey == null ? "" : todayKey;
        invalidate();
    }

    private float dp(float value) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value,
                getResources().getDisplayMetrics());
    }

    private float sp(float value) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, value,
                getResources().getDisplayMetrics());
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int width = getWidth();
        int height = getHeight();
        if (width <= 0 || height <= 0) return;

        float border = dp(1);
        float padding = dp(10);
        float headerHeight = dp(42);
        float innerLeft = border;
        float innerTop = border;
        float innerRight = width - border;
        float innerBottom = height - border;
        float innerWidth = innerRight - innerLeft;
        float x1 = innerLeft + innerWidth * 0.45f;
        float x2 = innerLeft + innerWidth * 0.76f;
        float dataHeight = Math.max(1, innerBottom - innerTop - headerHeight);
        float rowHeight = dataHeight / ROWS_PER_PAGE;

        fillPaint.setStyle(Paint.Style.FILL);
        fillPaint.setColor(Ui.TABLE_BG);
        canvas.drawRect(0, 0, width, height, fillPaint);

        fillPaint.setColor(0xFFFBFBFB);
        canvas.drawRect(innerLeft, innerTop, innerRight, innerTop + headerHeight, fillPaint);

        linePaint.setStyle(Paint.Style.STROKE);
        linePaint.setStrokeWidth(border);
        linePaint.setColor(Ui.TABLE_BORDER);
        canvas.drawRect(border / 2f, border / 2f,
                width - border / 2f, height - border / 2f, linePaint);

        linePaint.setStrokeWidth(dp(1));
        linePaint.setColor(Ui.TABLE_LINE);
        for (int i = 0; i <= ROWS_PER_PAGE; i++) {
            float y = innerTop + headerHeight + rowHeight * i;
            canvas.drawLine(innerLeft, y, innerRight, y, linePaint);
        }
        canvas.drawLine(x1, innerTop, x1, innerBottom, linePaint);
        canvas.drawLine(x2, innerTop, x2, innerBottom, linePaint);

        headerPaint.setColor(0xFF111111);
        headerPaint.setTextSize(sp(16));
        float headerBaseline = innerTop + headerHeight / 2f
                - (headerPaint.ascent() + headerPaint.descent()) / 2f;

        canvas.drawText("药　类", innerLeft + padding, headerBaseline, headerPaint);
        canvas.drawText("提醒时间", x1 + padding, headerBaseline, headerPaint);
        canvas.drawText("标　识", x2 + padding, headerBaseline, headerPaint);

        textPaint.setTextSize(sp(16));
        textPaint.setTypeface(Typeface.DEFAULT);
        int startIndex = page * ROWS_PER_PAGE;

        for (int slot = 0; slot < ROWS_PER_PAGE; slot++) {
            int index = startIndex + slot;
            if (index >= meds.size()) break;

            Med med = meds.get(index);
            if (med == null) continue;

            float rowTop = innerTop + headerHeight + rowHeight * slot;
            float baseline = rowTop + rowHeight / 2f
                    - (textPaint.ascent() + textPaint.descent()) / 2f;

            String fullName = (index + 1) + "：" + med.name;
            CharSequence name = TextUtils.ellipsize(fullName, textPaint,
                    Math.max(0, x1 - innerLeft - padding * 2), TextUtils.TruncateAt.END);

            textPaint.setColor(0xFF111111);
            canvas.drawText(name.toString(), innerLeft + padding, baseline, textPaint);
            canvas.drawText(med.time, x1 + padding, baseline, textPaint);

            boolean taken = today.equals(med.takenDate);
            textPaint.setColor(taken ? Ui.STATUS_GREEN : Ui.STATUS_RED);
            textPaint.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            canvas.drawText(taken ? "已服" : "未服", x2 + padding, baseline, textPaint);
            textPaint.setTypeface(Typeface.DEFAULT);
        }
    }
}
