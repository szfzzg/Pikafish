package com.medreminder.diag;

import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

public class TimeUtils {
    public static LocalTime parse(String value) {
        try {
            if (value == null) return null;
            String[] p = value.trim().split(":");
            if (p.length != 2) return null;
            int h = Integer.parseInt(p[0]);
            int m = Integer.parseInt(p[1]);
            if (h < 0 || h > 23 || m < 0 || m > 59) return null;
            return LocalTime.of(h, m);
        } catch (Throwable t) {
            return null;
        }
    }

    public static String format(LocalTime t) {
        return t == null ? "--:--" : String.format(java.util.Locale.US, "%02d:%02d", t.getHour(), t.getMinute());
    }

    public static String calendarLabel(int year, int month, int day) {
        return year + "年" + month + "月" + day + "日";
    }

    public static LocalDateTime nextFor(Med med, LocalDateTime now) {
        if (med == null) return null;
        LocalTime t = parse(med.time);
        if (t == null) return null;
        for (int i = 0; i < 8; i++) {
            LocalDateTime candidate = now.toLocalDate().plusDays(i).atTime(t);
            if (!candidate.isAfter(now)) continue;
            int idx = candidate.getDayOfWeek().getValue() - 1;
            if (idx < 0 || idx > 6 || med.days == null || med.days.length < 7) continue;
            if (med.days[idx]) return candidate;
        }
        return null;
    }

    public static LocalDateTime nextForAll(List<Med> meds, LocalDateTime now) {
        LocalDateTime best = null;
        if (meds == null) return null;
        for (Med m : meds) {
            LocalDateTime n = nextFor(m, now);
            if (n != null && (best == null || n.isBefore(best))) best = n;
        }
        return best;
    }
}
