package com.medreminder.diag;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

import java.util.ArrayList;
import java.util.List;

public class MedTableView extends View {
    private static final String[] HEADERS = {"药类名称", "提醒时间", "是否服用"};
    private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint linePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint headerPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint cellPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint timePaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint checkPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private List<Med> meds = new ArrayList<>();
    private int page = 0;
    private String today = "";

    public MedTableView(Context context) {
        super(context);
        setLayerType(LAYER_TYPE_HARDWARE, null);
        fillPaint.setColor(Ui.CARD);
        linePaint.setColor(Ui.LINE);
        linePaint.setStrokeWidth(Ui.dp(context, 1));
        headerPaint.setColor(Ui.MUTED);
        headerPaint.setTextSize(Ui.dp(context, 13));
        headerPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        cellPaint.setColor(Ui.TEXT);
        cellPaint.setTextSize(Ui.dp(context, 15));
        timePaint.setColor(Ui.TEXT);
        timePaint.setTextSize(Ui.dp(context, 17));
        timePaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        checkPaint.setColor(Ui.GREEN);
        checkPaint.setTextSize(Ui.dp(context, 20));
        checkPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
    }

    public void setData(List<Med> meds, int page, String today) {
        this.meds = meds == null ? new ArrayList<>() : new ArrayList<>(meds);
        this.page = page;
        this.today = today == null ? "" : today;
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int width = getWidth();
        int height = getHeight();
        if (width <= 0 || height <= 0) return;
        Context c = getContext();
        int outerPad = Ui.dp(c, 14);
        int radius = Ui.dp(c, 16);
        int innerLeft = outerPad;
        int innerRight = width - outerPad;
        int innerTop = outerPad;
        int innerBottom = height - outerPad;
        if (innerRight <= innerLeft || innerBottom <= innerTop) return;
        canvas.drawRoundRect(innerLeft, innerTop, innerRight, innerBottom, radius, radius, fillPaint);
        int headerHeight = Ui.dp(c, 46);
        int dataHeight = innerBottom - innerTop - headerHeight;
        int rowHeight = Math.max(1, dataHeight / 10);
        int headerBaseline = innerTop + (headerHeight - (int) ((headerPaint.descent() + headerPaint.ascent()) / 2));
        int[] weights = {5, 4, 3};
        int[] colLeft = new int[3];
        int[] colRight = new int[3];
        int x = innerLeft;
        for (int i = 0; i < 3; i++) {
            int w = (innerRight - innerLeft) * weights[i] / 12;
            colLeft[i] = x;
            colRight[i] = (i == 2) ? innerRight : x + w;
            x = colRight[i];
        }
        for (int i = 1; i < 10; i++) {
            float y = innerTop + headerHeight + (float) rowHeight * i;
            canvas.drawLine(innerLeft, y, innerRight, y, linePaint);
        }
        canvas.drawLine(innerLeft, innerTop + headerHeight, innerRight, innerTop + headerHeight, linePaint);
        for (int i = 0; i < 3; i++) {
            float cx = (colLeft[i] + colRight[i]) / 2f;
            float tw = headerPaint.measureText(HEADERS[i]);
            canvas.drawText(HEADERS[i], cx - tw / 2f, headerBaseline, headerPaint);
            if (i < 2) canvas.drawLine(colRight[i], innerTop, colRight[i], innerBottom, linePaint);
        }
        int start = page * 10;
        for (int i = 0; i < 10; i++) {
            int idx = start + i;
            int top = innerTop + headerHeight + rowHeight * i;
            int cy = top + rowHeight / 2;
            boolean has = idx < meds.size();
            String name = "";
            String time = "";
            boolean taken = false;
            if (has) {
                Med m = meds.get(idx);
                name = m.name == null ? "" : m.name;
                time = m.time == null ? "" : m.time;
                taken = m.taken && today.equals(m.takenDate);
            }
            float baseline = cy - (cellPaint.descent() + cellPaint.ascent()) / 2f;
            String shown = TextUtils.ellipsize(name, cellPaint, colRight[0] - colLeft[0] - Ui.dp(c, 18), TextUtils.TruncateAt.END).toString();
            float nw = cellPaint.measureText(shown);
            canvas.drawText(shown, (colLeft[0] + colRight[0]) / 2f - nw / 2f, baseline, cellPaint);
            String t = time.isEmpty() ? "--:--" : time;
            float tBaseline = cy - (timePaint.descent() + timePaint.ascent()) / 2f;
            float tw2 = timePaint.measureText(t);
            canvas.drawText(t, (colLeft[1] + colRight[1]) / 2f - tw2 / 2f, tBaseline, timePaint);
            String mark = taken ? "✓" : "○";
            float mw = checkPaint.measureText(mark);
            float mBaseline = cy - (checkPaint.descent() + checkPaint.ascent()) / 2f;
            canvas.drawText(mark, (colLeft[2] + colRight[2]) / 2f - mw / 2f, mBaseline, checkPaint);
        }
    }
}
