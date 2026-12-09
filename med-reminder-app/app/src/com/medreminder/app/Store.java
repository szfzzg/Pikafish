package com.medreminder.app;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class Store {
    private static final String PREFS = "med_reminder_store";
    private static final String KEY_MEDS = "meds";
    private static final String KEY_VOICE_SECONDS = "voice_seconds";
    private static final String KEY_DELAY_MINUTES = "delay_minutes";
    private static final String KEY_POWER = "power_on";
    private static final String KEY_ACTIVE_GROUP = "active_group";

    private final SharedPreferences sp;

    public Store(Context context) {
        sp = context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public synchronized List<Med> getMeds() {
        List<Med> list = new ArrayList<>();
        String raw = sp.getString(KEY_MEDS, "[]");
        try {
            JSONArray arr = new JSONArray(raw == null ? "[]" : raw);
            for (int i = 0; i < arr.length(); i++) {
                Med med = Med.fromJson(arr.optJSONObject(i));
                if (med != null) list.add(med);
            }
        } catch (Exception ignored) {
        }
        list.sort((a, b) -> {
            int c = a.time.compareTo(b.time);
            if (c != 0) return c;
            return Long.compare(a.createdAt, b.createdAt);
        });
        return list;
    }

    public synchronized void saveMeds(List<Med> meds) {
        JSONArray arr = new JSONArray();
        for (Med med : meds) arr.put(med.toJson());
        sp.edit().putString(KEY_MEDS, arr.toString()).commit();
    }

    public synchronized void addMed(Med med) {
        List<Med> meds = getMeds();
        meds.add(med);
        saveMeds(meds);
    }

    public synchronized void deleteMeds(List<String> ids) {
        List<Med> meds = getMeds();
        List<Med> kept = new ArrayList<>();
        for (Med med : meds) {
            if (!ids.contains(med.id)) kept.add(med);
        }
        saveMeds(kept);
    }

    public synchronized Med findMed(String id) {
        if (id == null) return null;
        for (Med med : getMeds()) {
            if (id.equals(med.id)) return med;
        }
        return null;
    }

    public synchronized void markTaken(List<String> ids, LocalDate date) {
        if (ids == null || ids.isEmpty()) return;
        List<Med> meds = getMeds();
        String day = date.toString();
        for (Med med : meds) {
            if (ids.contains(med.id)) med.takenDate = day;
        }
        saveMeds(meds);
    }

    public int getVoiceSeconds() {
        return Math.max(1, Math.min(600, sp.getInt(KEY_VOICE_SECONDS, 90)));
    }

    public void setVoiceSeconds(int value) {
        sp.edit().putInt(KEY_VOICE_SECONDS, Math.max(1, Math.min(600, value))).apply();
    }

    public int getDelayMinutes() {
        return Math.max(1, Math.min(720, sp.getInt(KEY_DELAY_MINUTES, 10)));
    }

    public void setDelayMinutes(int value) {
        sp.edit().putInt(KEY_DELAY_MINUTES, Math.max(1, Math.min(720, value))).apply();
    }

    public void setTiming(int voiceSeconds, int delayMinutes) {
        sp.edit()
                .putInt(KEY_VOICE_SECONDS, Math.max(1, Math.min(600, voiceSeconds)))
                .putInt(KEY_DELAY_MINUTES, Math.max(1, Math.min(720, delayMinutes)))
                .apply();
    }

    public boolean isPowerOn() {
        return sp.getBoolean(KEY_POWER, false);
    }

    public void setPowerOn(boolean on) {
        sp.edit().putBoolean(KEY_POWER, on).commit();
    }

    public String getFiredDate(String medId) {
        return sp.getString("fired_" + medId, "");
    }

    public void setFiredDate(String medId, String date) {
        sp.edit().putString("fired_" + medId, date == null ? "" : date).commit();
    }

    public boolean wasFiredToday(Med med) {
        return LocalDate.now().toString().equals(getFiredDate(med.id));
    }

    public List<String> getActiveGroup() {
        String raw = sp.getString(KEY_ACTIVE_GROUP, "");
        if (raw == null || raw.isEmpty()) return new ArrayList<>();
        return new ArrayList<>(Arrays.asList(raw.split(",")));
    }

    public void setActiveGroup(List<String> ids) {
        sp.edit().putString(KEY_ACTIVE_GROUP, joinIds(ids)).commit();
    }

    public void clearActiveGroup() {
        sp.edit().remove(KEY_ACTIVE_GROUP).commit();
    }

    public static String joinIds(List<String> ids) {
        if (ids == null || ids.isEmpty()) return "";
        StringBuilder sb = new StringBuilder();
        for (String id : ids) {
            if (id == null || id.isEmpty()) continue;
            if (sb.length() > 0) sb.append(',');
            sb.append(id);
        }
        return sb.toString();
    }

    public static List<String> splitIds(String raw) {
        List<String> ids = new ArrayList<>();
        if (raw == null || raw.isEmpty()) return ids;
        for (String id : raw.split(",")) {
            if (!id.isEmpty()) ids.add(id);
        }
        return ids;
    }
}
