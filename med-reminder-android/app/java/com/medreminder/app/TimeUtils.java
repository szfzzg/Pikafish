package com.medreminder.app;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;

public class TimeUtils {
    public static final DateTimeFormatter HM =
            DateTimeFormatter.ofPattern("HH:mm", Locale.CHINA);
    public static final DateTimeFormatter DATE_CN =
            DateTimeFormatter.ofPattern("yyyy年 M月d日", Locale.CHINA);

    private static final String[] WEEK_CN = {
            "星期日", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六"
    };

    public static String weekdayCn(LocalDate date) {
        return WEEK_CN[date.getDayOfWeek().getValue() % 7];
    }

    public static LocalDateTime nextOccurrence(Med med, LocalDateTime after) {
        if (med == null) return null;
        LocalTime time;
        try {
            time = LocalTime.parse(med.time);
        } catch (Exception e) {
            return null;
        }
        for (int offset = 0; offset < 8; offset++) {
            LocalDate date = after.toLocalDate().plusDays(offset);
            if (!med.appliesOn(date)) continue;
            LocalDateTime candidate = LocalDateTime.of(date, time);
            if (candidate.isAfter(after)) return candidate;
        }
        return null;
    }

    public static LocalDateTime nextForAll(List<Med> meds, LocalDateTime after) {
        LocalDateTime best = null;
        for (Med med : meds) {
            LocalDateTime next = nextOccurrence(med, after);
            if (next == null) continue;
            if (best == null || next.isBefore(best)) best = next;
        }
        return best;
    }

    public static long millis(LocalDateTime time) {
        return time.atZone(ZoneId.systemDefault()).toInstant().toEpochMilli();
    }
}
