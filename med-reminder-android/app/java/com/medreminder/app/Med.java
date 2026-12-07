package com.medreminder.app;

import org.json.JSONObject;

import java.time.LocalDate;

public class Med {
    public String id;
    public String name;
    public String time; // HH:mm
    public boolean[] days = new boolean[7]; // Monday .. Sunday
    public boolean daily;
    public String takenDate; // yyyy-MM-dd or null
    public long createdAt;

    public Med() {
    }

    public Med(String id, String name, String time, boolean[] days, boolean daily, long createdAt) {
        this.id = id;
        this.name = name;
        this.time = time;
        this.days = days == null || days.length != 7 ? new boolean[7] : days.clone();
        this.daily = daily;
        this.createdAt = createdAt;
    }

    public boolean appliesOn(LocalDate date) {
        if (daily) return true;
        int index = date.getDayOfWeek().getValue() - 1; // Monday=0 .. Sunday=6
        return index >= 0 && index < 7 && days[index];
    }

    public boolean isTakenOn(LocalDate date) {
        return date != null && takenDate != null && takenDate.equals(date.toString());
    }

    public String daysString() {
        StringBuilder sb = new StringBuilder(7);
        for (boolean day : days) sb.append(day ? '1' : '0');
        return sb.toString();
    }

    public JSONObject toJson() {
        JSONObject o = new JSONObject();
        try {
            o.put("id", id);
            o.put("name", name);
            o.put("time", time);
            o.put("days", daysString());
            o.put("daily", daily);
            if (takenDate == null) {
                o.put("takenDate", JSONObject.NULL);
            } else {
                o.put("takenDate", takenDate);
            }
            o.put("createdAt", createdAt);
        } catch (Exception ignored) {
        }
        return o;
    }

    public static Med fromJson(JSONObject o) {
        if (o == null) return null;
        try {
            String name = o.optString("name", "").trim();
            String time = o.optString("time", "");
            if (name.isEmpty() || !time.matches("\\d{2}:\\d{2}")) return null;

            String id = o.optString("id", "");
            if (id.isEmpty()) {
                id = java.util.UUID.randomUUID().toString();
            }

            Med med = new Med();
            med.id = id;
            med.name = name.length() > 20 ? name.substring(0, 20) : name;
            med.time = time;
            String days = o.optString("days", "0000000");
            for (int i = 0; i < 7 && i < days.length(); i++) {
                med.days[i] = days.charAt(i) == '1';
            }
            med.daily = o.optBoolean("daily", false);
            String taken = o.optString("takenDate", "");
            med.takenDate = taken.isEmpty() || "null".equals(taken) ? null : taken;
            med.createdAt = o.optLong("createdAt", System.currentTimeMillis());
            return med;
        } catch (Exception e) {
            return null;
        }
    }
}
