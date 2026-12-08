package com.medreminder.app;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

public final class AlarmScheduler {
    public static final String ACTION_MED = "com.medreminder.app.MED_ALARM";
    public static final String ACTION_REPEAT = "com.medreminder.app.REPEAT_ALARM";
    public static final String ACTION_SNOOZE = "com.medreminder.app.SNOOZE_ALARM";
    public static final String ACTION_MIDNIGHT = "com.medreminder.app.MIDNIGHT_ALARM";
    public static final String EXTRA_MED_ID = "medId";
    public static final String EXTRA_GROUP = "group";

    private static final int REQ_REPEAT = 900001;
    private static final int REQ_SNOOZE = 900002;
    private static final int REQ_MIDNIGHT = 900003;

    private AlarmScheduler() {
    }

    public static void scheduleAll(Context context) {
        Store store = new Store(context);
        List<Med> meds = store.getMeds();
        for (Med med : meds) {
            cancelMed(context, med.id);
        }
        if (!store.isPowerOn()) return;

        LocalDateTime now = LocalDateTime.now();
        for (Med med : meds) {
            LocalDateTime next = TimeUtils.nextOccurrence(med, now);
            if (next == null) continue;
            setAlarm(context, TimeUtils.millis(next), pendingForMed(context, med.id));
        }
    }

    public static void cancelMed(Context context, String medId) {
        PendingIntent pi = pendingForMed(context, medId);
        AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
        if (am != null) am.cancel(pi);
        pi.cancel();
    }

    public static void scheduleRepeat(Context context, List<String> group, int delayMinutes) {
        long at = System.currentTimeMillis() + Math.max(1, delayMinutes) * 60000L;
        PendingIntent pi = pendingForAction(context, ACTION_REPEAT, REQ_REPEAT,
                Store.joinIds(group));
        setAlarm(context, at, pi);
    }

    public static void scheduleSnooze(Context context, List<String> group, int delayMinutes) {
        long at = System.currentTimeMillis() + Math.max(1, delayMinutes) * 60000L;
        PendingIntent pi = pendingForAction(context, ACTION_SNOOZE, REQ_SNOOZE,
                Store.joinIds(group));
        setAlarm(context, at, pi);
    }

    public static void scheduleMidnightStop(Context context) {
        LocalDateTime midnight = LocalDate.now().plusDays(1).atStartOfDay().plusSeconds(1);
        PendingIntent pi = pendingForAction(context, ACTION_MIDNIGHT, REQ_MIDNIGHT, "");
        setAlarm(context, TimeUtils.millis(midnight), pi);
    }

    public static void cancelFollowUps(Context context) {
        cancelAction(context, ACTION_REPEAT, REQ_REPEAT);
        cancelAction(context, ACTION_SNOOZE, REQ_SNOOZE);
        cancelAction(context, ACTION_MIDNIGHT, REQ_MIDNIGHT);
    }

    public static boolean canExact(Context context) {
        if (Build.VERSION.SDK_INT >= 31) {
            AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
            return am != null && am.canScheduleExactAlarms();
        }
        return true;
    }

    private static void cancelAction(Context context, String action, int requestCode) {
        PendingIntent pi = pendingForAction(context, action, requestCode, "");
        AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
        if (am != null) am.cancel(pi);
        pi.cancel();
    }

    private static PendingIntent pendingForMed(Context context, String medId) {
        Intent intent = new Intent(context, AlarmReceiver.class)
                .setAction(ACTION_MED)
                .setData(Uri.parse("medreminder://med/" + Uri.encode(medId)))
                .putExtra(EXTRA_MED_ID, medId);
        int requestCode = 1000 + (medId.hashCode() & 0x3FFFF);
        return PendingIntent.getBroadcast(context, requestCode, intent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    private static PendingIntent pendingForAction(Context context, String action,
                                                  int requestCode, String group) {
        Intent intent = new Intent(context, AlarmReceiver.class)
                .setAction(action)
                .putExtra(EXTRA_GROUP, group);
        return PendingIntent.getBroadcast(context, requestCode, intent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }

    private static void setAlarm(Context context, long at, PendingIntent pi) {
        AlarmManager am = (AlarmManager) context.getSystemService(Context.ALARM_SERVICE);
        if (am == null) return;
        long now = System.currentTimeMillis();
        if (at < now + 1000L) at = now + 1000L;

        try {
            if (canExact(context)) {
                am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi);
            } else {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi);
            }
        } catch (SecurityException e) {
            try {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi);
            } catch (Exception ignored) {
            }
        }
    }
}
