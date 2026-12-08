package com.medreminder.diag;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

public class Store {
    private final SharedPreferences sp;

    public Store(Context context) {
        sp = context.getApplicationContext().getSharedPreferences("med_reminder", Context.MODE_PRIVATE);
    }

    public List<Med> getMeds() {
        List<Med> list = new ArrayList<>();
        try {
            String raw = sp.getString("meds", "[]");
            JSONArray a = new JSONArray(raw == null ? "[]" : raw);
            for (int i = 0; i < a.length(); i++) {
                JSONObject o = a.optJSONObject(i);
                if (o != null) list.add(Med.fromJson(o));
            }
        } catch (Throwable ignored) {
        }
        list.sort((a, b) -> {
            String ta = a.time == null ? "" : a.time;
            String tb = b.time == null ? "" : b.time;
            int c = ta.compareTo(tb);
            return c != 0 ? c : (a.name == null ? "" : a.name).compareTo(b.name == null ? "" : b.name);
        });
        return list;
    }

    public void saveMeds(List<Med> meds) {
        try {
            JSONArray a = new JSONArray();
            for (Med m : meds) a.put(m.toJson());
            sp.edit().putString("meds", a.toString()).apply();
        } catch (Throwable ignored) {
        }
    }

    public boolean isPowerOn() { return sp.getBoolean("power", false); }
    public void setPowerOn(boolean on) { sp.edit().putBoolean("power", on).apply(); }
    public int getVoiceSeconds() { return sp.getInt("voice_seconds", 5); }
    public void setVoiceSeconds(int v) { sp.edit().putInt("voice_seconds", v).apply(); }
    public int getDelayMinutes() { return sp.getInt("delay_minutes", 10); }
    public void setDelayMinutes(int v) { sp.edit().putInt("delay_minutes", v).apply(); }
    public String getActiveGroup() { return sp.getString("active_group", ""); }
    public void setActiveGroup(String g) { sp.edit().putString("active_group", g).apply(); }
    public boolean getOneShot() { return sp.getBoolean("one_shot", false); }
    public void setOneShot(boolean v) { sp.edit().putBoolean("one_shot", v).apply(); }
    public String getLastDay() { return sp.getString("last_day", ""); }
    public void setLastDay(String d) { sp.edit().putString("last_day", d).apply(); }
    public String getLastFire() { return sp.getString("last_fire", ""); }
    public void setLastFire(String f) { sp.edit().putString("last_fire", f).apply(); }
}
