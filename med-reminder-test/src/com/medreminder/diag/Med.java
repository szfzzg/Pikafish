package com.medreminder.diag;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.UUID;

public class Med {
    public String id;
    public String name;
    public String time;
    public boolean[] days;
    public boolean taken;
    public String takenDate;
    public String activeGroup;

    public Med() {
        id = UUID.randomUUID().toString();
        name = "";
        time = "";
        days = new boolean[]{true, true, true, true, true, true, true};
    }

    public static Med fromJson(JSONObject o) {
        Med m = new Med();
        m.id = o.optString("id", UUID.randomUUID().toString());
        m.name = o.optString("name", "");
        m.time = o.optString("time", "");
        m.taken = o.optBoolean("taken", false);
        m.takenDate = o.optString("takenDate", "");
        m.activeGroup = o.optString("activeGroup", "");
        m.days = new boolean[]{true, true, true, true, true, true, true};
        JSONArray a = o.optJSONArray("days");
        if (a != null) {
            for (int i = 0; i < 7 && i < a.length(); i++) m.days[i] = a.optBoolean(i, true);
        }
        return m;
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("id", id);
        o.put("name", name);
        o.put("time", time);
        o.put("taken", taken);
        o.put("takenDate", takenDate == null ? "" : takenDate);
        o.put("activeGroup", activeGroup == null ? "" : activeGroup);
        JSONArray a = new JSONArray();
        for (boolean d : days) a.put(d);
        o.put("days", a);
        return o;
    }

    public String daysSummary() {
        String[] names = {"一", "二", "三", "四", "五", "六", "日"};
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 7; i++) {
            if (days != null && i < days.length && days[i]) sb.append("周").append(names[i]).append(" ");
        }
        if (sb.length() == 0) return "未选择";
        return sb.toString().trim();
    }
}
