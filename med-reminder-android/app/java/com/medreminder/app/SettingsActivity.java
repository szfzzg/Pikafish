package com.medreminder.app;

import android.app.Activity;
import android.app.TimePickerDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;

public class SettingsActivity extends Activity {
    private static final int PAGE_SIZE = 4;

    private Store store;
    private EditText voiceInput;
    private EditText delayInput;
    private EditText nameInput;
    private TextView timeValue;
    private TextView dailyCheck;
    private LinearLayout dailyCell;
    private LinearLayout storageBox;
    private TextView pageText;
    private TextView prevBtn;
    private TextView nextBtn;
    private TextView confirmBtn;

    private final TextView[] dayButtons = new TextView[7];
    private final boolean[] formDays = new boolean[7];
    private boolean formDaily;
    private String selectedTime = "";
    private int storagePage;
    private final Set<String> selectedIds = new HashSet<>();

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        store = new Store(this);
        Ui.hideSystemBars(this);
        buildUi();
        loadTiming();
        updateDaysUi();
        renderStorage();
    }

    private void buildUi() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.BLACK);
        root.setPadding(Ui.dp(this, 16), Ui.dp(this, 20),
                Ui.dp(this, 16), Ui.dp(this, 10));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(false);
        scroll.setVerticalScrollBarEnabled(false);

        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);

        LinearLayout.LayoutParams firstCaptionParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        firstCaptionParams.topMargin = Ui.dp(this, 2);
        firstCaptionParams.bottomMargin = Ui.dp(this, 10);
        content.addView(caption("自定义设置框"), firstCaptionParams);

        content.addView(buildForm(), new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));

        TextView storageCaption = caption("添加存储管理显示框");
        LinearLayout.LayoutParams capParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        capParams.topMargin = Ui.dp(this, 18);
        capParams.bottomMargin = Ui.dp(this, 10);
        content.addView(storageCaption, capParams);

        content.addView(buildStorageBox(), new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));

        scroll.addView(content, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT));
        root.addView(scroll, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        LinearLayout bottomBar = buildBottomBar();
        LinearLayout.LayoutParams bottomParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        bottomParams.topMargin = Ui.dp(this, 14);
        root.addView(bottomBar, bottomParams);

        setContentView(root);
    }

    private TextView caption(String text) {
        TextView view = Ui.text(this, text, 19, Color.WHITE);
        view.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        view.setLetterSpacing(0.03f);
        return view;
    }

    private LinearLayout buildForm() {
        LinearLayout frame = new LinearLayout(this);
        frame.setOrientation(LinearLayout.HORIZONTAL);
        frame.setBackground(Ui.fill(Color.WHITE));
        frame.setPadding(Ui.dp(this, 2), Ui.dp(this, 2),
                Ui.dp(this, 2), Ui.dp(this, 2));

        LinearLayout body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setBackgroundColor(Color.WHITE);

        LinearLayout durationRow = new LinearLayout(this);
        durationRow.setOrientation(LinearLayout.HORIZONTAL);
        durationRow.setBackgroundColor(Color.WHITE);
        LinearLayout.LayoutParams durationParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 62));
        durationParams.bottomMargin = Ui.dp(this, 2);
        addCell(durationRow, buildDurationCell("语音时长", true), 1f);
        addCell(durationRow, buildDurationCell("延时间隔", false), 1f);
        body.addView(durationRow, durationParams);

        LinearLayout fieldsRow = new LinearLayout(this);
        fieldsRow.setOrientation(LinearLayout.HORIZONTAL);
        fieldsRow.setBackgroundColor(Color.WHITE);
        LinearLayout.LayoutParams fieldsParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 64));
        fieldsParams.bottomMargin = Ui.dp(this, 2);

        addCell(fieldsRow, buildNameField(), 1.15f);
        addCell(fieldsRow, buildTimeField(), 1f);
        addCell(fieldsRow, buildDailyField(), 0.72f);
        body.addView(fieldsRow, fieldsParams);

        LinearLayout weekRow = new LinearLayout(this);
        weekRow.setOrientation(LinearLayout.HORIZONTAL);
        weekRow.setBackgroundColor(Color.WHITE);
        LinearLayout.LayoutParams weekParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 44));
        weekParams.bottomMargin = Ui.dp(this, 2);

        String[] labels = {"一", "二", "三", "四", "五", "六", "七"};
        for (int i = 0; i < 7; i++) {
            final int index = i;
            TextView day = Ui.text(this, labels[i], 16, Color.WHITE);
            day.setGravity(Gravity.CENTER);
            day.setClickable(true);
            day.setFocusable(true);
            day.setBackgroundColor(Color.BLACK);
            day.setOnClickListener(v -> {
                formDays[index] = !formDays[index];
                if (formDays[index]) formDaily = false;
                updateDaysUi();
            });
            dayButtons[i] = day;
            addCell(weekRow, day, 1f);
        }
        body.addView(weekRow, weekParams);

        TextView add = Ui.text(this, "添\n加", 19, Color.WHITE);
        add.setGravity(Gravity.CENTER);
        add.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        add.setLineSpacing(0, 1.35f);
        add.setClickable(true);
        add.setFocusable(true);
        add.setBackgroundColor(Color.BLACK);
        add.setOnClickListener(v -> addMedication());
        Ui.pressAlpha(add);
        LinearLayout.LayoutParams addParams = new LinearLayout.LayoutParams(
                Ui.dp(this, 50), Ui.dp(this, 176));
        addParams.leftMargin = Ui.dp(this, 2);

        frame.addView(body, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        frame.addView(add, addParams);
        return frame;
    }

    private void addCell(LinearLayout row, View cell, float weight) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.MATCH_PARENT, weight);
        params.rightMargin = Ui.dp(this, 2);
        row.addView(cell, params);
    }

    private LinearLayout buildDurationCell(String label, boolean voice) {
        LinearLayout cell = new LinearLayout(this);
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.setBackgroundColor(Color.BLACK);
        cell.setGravity(Gravity.CENTER_HORIZONTAL);
        cell.setPadding(Ui.dp(this, 5), Ui.dp(this, 6),
                Ui.dp(this, 5), Ui.dp(this, 6));

        TextView title = Ui.text(this, label, 11, Ui.GRAY_TEXT);
        cell.addView(title, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));

        LinearLayout valueRow = new LinearLayout(this);
        valueRow.setOrientation(LinearLayout.HORIZONTAL);
        valueRow.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams valueParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        valueParams.topMargin = Ui.dp(this, 3);

        TextView open = Ui.text(this, "(", 14, Color.WHITE);
        EditText input = new EditText(this);
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        input.setTextSize(16);
        input.setTextColor(Color.WHITE);
        input.setGravity(Gravity.CENTER);
        input.setBackground(null);
        input.setPadding(0, 0, 0, 0);
        input.setMinHeight(0);
        input.setMinimumHeight(0);
        input.setIncludeFontPadding(false);
        if (voice) {
            voiceInput = input;
        } else {
            delayInput = input;
        }
        LinearLayout.LayoutParams inputParams = new LinearLayout.LayoutParams(
                Ui.dp(this, 32), Ui.dp(this, 32));

        TextView close = Ui.text(this, ")", 14, Color.WHITE);
        TextView unit = Ui.text(this, voice ? "秒钟" : "分钟", 12, Color.WHITE);
        LinearLayout.LayoutParams unitParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        unitParams.leftMargin = Ui.dp(this, 2);

        valueRow.addView(open);
        valueRow.addView(input, inputParams);
        valueRow.addView(close);
        valueRow.addView(unit, unitParams);

        cell.addView(valueRow, valueParams);
        return cell;
    }

    private LinearLayout buildNameField() {
        LinearLayout cell = fieldCell("药类");
        nameInput = new EditText(this);
        nameInput.setSingleLine(true);
        nameInput.setTextSize(16);
        nameInput.setTextColor(Color.WHITE);
        nameInput.setHintTextColor(Color.parseColor("#666666"));
        nameInput.setHint("输入药名");
        nameInput.setBackground(null);
        nameInput.setPadding(0, 0, 0, 0);
        nameInput.setMinHeight(0);
        nameInput.setMinimumHeight(0);
        nameInput.setIncludeFontPadding(false);
        nameInput.setFilters(new InputFilter[]{new InputFilter.LengthFilter(20)});
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 32));
        params.topMargin = Ui.dp(this, 4);
        cell.addView(nameInput, params);
        return cell;
    }

    private LinearLayout buildTimeField() {
        LinearLayout cell = fieldCell("提醒时间");
        timeValue = Ui.text(this, "选择时间", 15, Ui.GRAY_TEXT);
        timeValue.setGravity(Gravity.CENTER_VERTICAL);
        timeValue.setSingleLine(true);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 32));
        params.topMargin = Ui.dp(this, 4);
        cell.addView(timeValue, params);
        cell.setClickable(true);
        cell.setOnClickListener(v -> showTimePicker());
        return cell;
    }

    private LinearLayout buildDailyField() {
        dailyCell = fieldCell("每天");
        dailyCell.setClickable(true);
        dailyCell.setFocusable(true);
        dailyCheck = Ui.text(this, "", 18, Color.WHITE);
        dailyCheck.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 22));
        params.topMargin = Ui.dp(this, 6);
        dailyCell.addView(dailyCheck, params);
        dailyCell.setOnClickListener(v -> {
            formDaily = !formDaily;
            if (formDaily) {
                for (int i = 0; i < 7; i++) formDays[i] = false;
            }
            updateDaysUi();
        });
        return dailyCell;
    }

    private LinearLayout fieldCell(String label) {
        LinearLayout cell = new LinearLayout(this);
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.setBackgroundColor(Color.BLACK);
        cell.setPadding(Ui.dp(this, 6), Ui.dp(this, 8),
                Ui.dp(this, 4), Ui.dp(this, 6));
        TextView title = Ui.text(this, label, 11, Ui.GRAY_TEXT);
        cell.addView(title, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));
        return cell;
    }

    private LinearLayout buildStorageBox() {
        LinearLayout outer = new LinearLayout(this);
        outer.setOrientation(LinearLayout.VERTICAL);
        outer.setBackground(Ui.fill(Color.WHITE));
        outer.setPadding(Ui.dp(this, 2), Ui.dp(this, 2),
                Ui.dp(this, 2), Ui.dp(this, 2));

        storageBox = new LinearLayout(this);
        storageBox.setOrientation(LinearLayout.VERTICAL);
        storageBox.setBackgroundColor(Color.BLACK);
        storageBox.setPadding(Ui.dp(this, 8), Ui.dp(this, 8),
                Ui.dp(this, 8), Ui.dp(this, 8));
        storageBox.setMinimumHeight(Ui.dp(this, 236));

        outer.addView(storageBox, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));
        return outer;
    }

    private LinearLayout buildBottomBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);

        TextView back = Ui.whiteButton(this, "返回", 14);
        back.setOnClickListener(v -> {
            saveTiming();
            finish();
        });
        addBottomButton(bar, back);

        prevBtn = Ui.whiteButton(this, "上一页", 14);
        prevBtn.setOnClickListener(v -> {
            if (storagePage > 0) {
                storagePage--;
                renderStorage();
            }
        });
        addBottomButton(bar, prevBtn);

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

        nextBtn = Ui.whiteButton(this, "下一页", 14);
        nextBtn.setOnClickListener(v -> {
            storagePage++;
            renderStorage();
        });
        addBottomButton(bar, nextBtn);

        confirmBtn = Ui.whiteButton(this, "确定", 14);
        confirmBtn.setOnClickListener(v -> confirmDelete());
        addBottomButton(bar, confirmBtn);

        return bar;
    }

    private void addBottomButton(LinearLayout bar, TextView button) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                0, Ui.dp(this, 45), 1f);
        params.leftMargin = Ui.dp(this, 7);
        bar.addView(button, params);
    }

    private void loadTiming() {
        if (voiceInput != null) voiceInput.setText(String.valueOf(store.getVoiceSeconds()));
        if (delayInput != null) delayInput.setText(String.valueOf(store.getDelayMinutes()));
    }

    private void saveTiming() {
        if (voiceInput == null || delayInput == null) return;
        int voice = parseClamped(voiceInput.getText().toString(), 1, 600,
                store.getVoiceSeconds());
        int delay = parseClamped(delayInput.getText().toString(), 1, 720,
                store.getDelayMinutes());
        voiceInput.setText(String.valueOf(voice));
        delayInput.setText(String.valueOf(delay));
        store.setTiming(voice, delay);
    }

    private int parseClamped(String raw, int min, int max, int fallback) {
        try {
            int value = Integer.parseInt(raw.trim());
            return Math.max(min, Math.min(max, value));
        } catch (Exception e) {
            return fallback;
        }
    }

    private void showTimePicker() {
        int hour = 12;
        int minute = 0;
        if (!selectedTime.isEmpty()) {
            String[] pieces = selectedTime.split(":");
            try {
                hour = Integer.parseInt(pieces[0]);
                minute = Integer.parseInt(pieces[1]);
            } catch (Exception ignored) {
            }
        } else {
            LocalTime now = LocalTime.now();
            hour = now.getHour();
            minute = now.getMinute();
        }

        TimePickerDialog dialog = new TimePickerDialog(this, (view, h, m) -> {
            selectedTime = String.format(Locale.CHINA, "%02d:%02d", h, m);
            timeValue.setText(selectedTime);
            timeValue.setTextColor(Color.WHITE);
        }, hour, minute, true);
        dialog.show();
    }

    private void updateDaysUi() {
        for (int i = 0; i < 7; i++) {
            TextView day = dayButtons[i];
            if (day == null) continue;
            boolean selected = formDays[i];
            day.setBackgroundColor(selected ? Color.WHITE : Color.BLACK);
            day.setTextColor(selected ? Color.BLACK : Color.WHITE);
            day.setTypeface(selected
                    ? Typeface.create(Typeface.DEFAULT, Typeface.BOLD)
                    : Typeface.DEFAULT);
        }

        if (dailyCell != null) {
            dailyCell.setBackgroundColor(formDaily ? Color.WHITE : Color.BLACK);
            View label = dailyCell.getChildAt(0);
            if (label instanceof TextView) {
                ((TextView) label).setTextColor(formDaily
                        ? Color.parseColor("#444444") : Ui.GRAY_TEXT);
            }
            dailyCheck.setText(formDaily ? "✓" : "");
            dailyCheck.setTextColor(formDaily ? Color.BLACK : Color.WHITE);
        }
    }

    private void addMedication() {
        saveTiming();

        String name = nameInput.getText().toString().trim();
        if (name.isEmpty()) {
            Toast.makeText(this, "请输入药类名称", Toast.LENGTH_SHORT).show();
            nameInput.requestFocus();
            return;
        }
        if (selectedTime.isEmpty()) {
            Toast.makeText(this, "请选择提醒时间", Toast.LENGTH_SHORT).show();
            return;
        }
        if (!formDaily && !hasSelectedDay()) {
            Toast.makeText(this, "请选择提醒日期", Toast.LENGTH_SHORT).show();
            return;
        }

        Med med = new Med(UUID.randomUUID().toString(), name, selectedTime,
                formDays.clone(), formDaily, System.currentTimeMillis());
        store.addMed(med);

        List<Med> sorted = store.getMeds();
        for (int i = 0; i < sorted.size(); i++) {
            if (sorted.get(i).id.equals(med.id)) {
                storagePage = i / PAGE_SIZE;
                break;
            }
        }

        AlarmScheduler.scheduleAll(this);

        nameInput.setText("");
        selectedTime = "";
        timeValue.setText("选择时间");
        timeValue.setTextColor(Ui.GRAY_TEXT);
        for (int i = 0; i < 7; i++) formDays[i] = false;
        formDaily = false;
        updateDaysUi();
        renderStorage();

        InputMethodManager imm =
                (InputMethodManager) getSystemService(INPUT_METHOD_SERVICE);
        if (imm != null) imm.hideSoftInputFromWindow(nameInput.getWindowToken(), 0);

        Toast.makeText(this, "已添加：" + med.name + " " + med.time,
                Toast.LENGTH_SHORT).show();
    }

    private boolean hasSelectedDay() {
        for (boolean day : formDays) {
            if (day) return true;
        }
        return false;
    }

    private void confirmDelete() {
        if (selectedIds.isEmpty()) {
            Toast.makeText(this, "请先点击「删除」选择要删除的项目",
                    Toast.LENGTH_SHORT).show();
            return;
        }

        int count = selectedIds.size();
        for (String id : selectedIds) {
            AlarmScheduler.cancelMed(this, id);
        }
        store.deleteMeds(new ArrayList<>(selectedIds));
        selectedIds.clear();

        AlarmScheduler.scheduleAll(this);
        renderStorage();
        Toast.makeText(this, "已删除 " + count + " 项", Toast.LENGTH_SHORT).show();
    }

    private void renderStorage() {
        List<Med> meds = store.getMeds();
        int pages = Math.max(1, (meds.size() + PAGE_SIZE - 1) / PAGE_SIZE);
        if (storagePage >= pages) storagePage = pages - 1;
        if (storagePage < 0) storagePage = 0;

        storageBox.removeAllViews();
        if (meds.isEmpty()) {
            TextView empty = Ui.text(this, "暂无添加项", 15, Color.parseColor("#666666"));
            empty.setGravity(Gravity.CENTER);
            empty.setLetterSpacing(0.08f);
            storageBox.addView(empty, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 218)));
        } else {
            int start = storagePage * PAGE_SIZE;
            int end = Math.min(meds.size(), start + PAGE_SIZE);
            for (int i = start; i < end; i++) {
                View card = buildStorageCard(meds.get(i));
                LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT,
                        LinearLayout.LayoutParams.WRAP_CONTENT);
                if (i < end - 1) params.bottomMargin = Ui.dp(this, 10);
                storageBox.addView(card, params);
            }
        }

        pageText.setText(String.valueOf(storagePage + 1));
        prevBtn.setEnabled(storagePage > 0);
        prevBtn.setAlpha(storagePage > 0 ? 1f : 0.32f);
        nextBtn.setEnabled(storagePage < pages - 1);
        nextBtn.setAlpha(storagePage < pages - 1 ? 1f : 0.32f);
        updateConfirmStyle();
    }

    private View buildStorageCard(Med med) {
        boolean selected = selectedIds.contains(med.id);

        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setBackground(Ui.stroke(this, Color.BLACK,
                selected ? Ui.RED : Color.WHITE, 2));
        card.setPadding(Ui.dp(this, 2), Ui.dp(this, 2),
                Ui.dp(this, 2), Ui.dp(this, 2));

        LinearLayout table = new LinearLayout(this);
        table.setOrientation(LinearLayout.VERTICAL);
        table.setBackgroundColor(Color.BLACK);

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setBackgroundColor(Color.BLACK);
        addStorageCell(header, "药类", 1.6f, true, 9);
        addStorageCell(header, "时间", 1f, false, 9);
        String[] dayLabels = {"一", "二", "三", "四", "五", "六", "七"};
        for (String label : dayLabels) {
            addStorageCell(header, label, 0.42f, false, 9);
        }
        addStorageCell(header, "每天", 0.62f, false, 9);
        table.addView(header, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 26)));

        View divider = new View(this);
        divider.setBackgroundColor(Color.WHITE);
        table.addView(divider, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 1)));

        LinearLayout data = new LinearLayout(this);
        data.setOrientation(LinearLayout.HORIZONTAL);
        data.setBackgroundColor(Color.BLACK);

        TextView name = Ui.text(this, med.name, 12, Color.WHITE);
        name.setGravity(Gravity.CENTER);
        name.setSingleLine(true);
        name.setEllipsize(TextUtils.TruncateAt.END);
        name.setPadding(Ui.dp(this, 4), 0, Ui.dp(this, 4), 0);
        addStorageDataCell(data, name, 1.6f, true);

        TextView timeText = Ui.text(this, med.time, 11, Color.WHITE);
        timeText.setGravity(Gravity.CENTER);
        addStorageDataCell(data, timeText, 1f, false);

        for (int i = 0; i < 7; i++) {
            boolean on = !med.daily && med.days[i];
            TextView check = Ui.text(this, on ? "✓" : "", 12, Color.WHITE);
            check.setGravity(Gravity.CENTER);
            addStorageDataCell(data, check, 0.42f, false);
        }
        TextView daily = Ui.text(this, med.daily ? "✓" : "", 12, Color.WHITE);
        daily.setGravity(Gravity.CENTER);
        addStorageDataCell(data, daily, 0.62f, false);
        table.addView(data, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Ui.dp(this, 32)));

        card.addView(table, new LinearLayout.LayoutParams(
                0, Ui.dp(this, 59), 1f));

        View verticalDivider = new View(this);
        verticalDivider.setBackgroundColor(Color.WHITE);
        card.addView(verticalDivider, new LinearLayout.LayoutParams(
                Ui.dp(this, 1), Ui.dp(this, 59)));

        TextView delete = Ui.text(this, "删\n除", 13,
                selected ? Color.WHITE : Color.parseColor("#E73737"));
        delete.setGravity(Gravity.CENTER);
        delete.setLineSpacing(0, 1.15f);
        delete.setBackgroundColor(selected ? Ui.RED : Color.BLACK);
        delete.setClickable(true);
        delete.setFocusable(true);
        delete.setOnClickListener(v -> {
            if (selectedIds.contains(med.id)) {
                selectedIds.remove(med.id);
            } else {
                selectedIds.add(med.id);
            }
            renderStorage();
        });
        card.addView(delete, new LinearLayout.LayoutParams(
                Ui.dp(this, 40), Ui.dp(this, 59)));

        return card;
    }

    private void addStorageCell(LinearLayout row, String text, float weight,
                                boolean first, float textSize) {
        if (!first) {
            View divider = new View(this);
            divider.setBackgroundColor(Color.WHITE);
            row.addView(divider, new LinearLayout.LayoutParams(
                    Ui.dp(this, 1), LinearLayout.LayoutParams.MATCH_PARENT));
        }
        TextView cell = Ui.text(this, text, textSize, Color.WHITE);
        cell.setGravity(Gravity.CENTER);
        cell.setSingleLine(true);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.MATCH_PARENT, weight);
        row.addView(cell, params);
    }

    private void addStorageDataCell(LinearLayout row, TextView cell,
                                    float weight, boolean first) {
        if (!first) {
            View divider = new View(this);
            divider.setBackgroundColor(Color.WHITE);
            row.addView(divider, new LinearLayout.LayoutParams(
                    Ui.dp(this, 1), LinearLayout.LayoutParams.MATCH_PARENT));
        }
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.MATCH_PARENT, weight);
        row.addView(cell, params);
    }

    private void updateConfirmStyle() {
        if (confirmBtn == null) return;
        if (selectedIds.isEmpty()) {
            confirmBtn.setBackground(Ui.roundFill(this, 0xFFF5F5F5, 1));
            confirmBtn.setTextColor(Color.BLACK);
        } else {
            confirmBtn.setBackground(Ui.roundFill(this, Ui.RED, 1));
            confirmBtn.setTextColor(Color.WHITE);
        }
    }

    @Override
    public void onBackPressed() {
        saveTiming();
        super.onBackPressed();
    }

    @Override
    protected void onPause() {
        saveTiming();
        super.onPause();
    }
}
