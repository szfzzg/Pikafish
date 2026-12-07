package com.medreminder.app;

import android.app.NotificationManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class AlarmReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null || intent.getAction() == null) return;
        String action = intent.getAction();

        if (AlarmScheduler.ACTION_MIDNIGHT.equals(action)) {
            handleMidnight(context);
            return;
        }

        Store store = new Store(context);
        if (!store.isPowerOn()) {
            store.clearActiveGroup();
            return;
        }

        if (AlarmScheduler.ACTION_MED.equals(action)) {
            handleMedicationAlarm(context, store, intent.getStringExtra(AlarmScheduler.EXTRA_MED_ID));
        } else if (AlarmScheduler.ACTION_REPEAT.equals(action)
                || AlarmScheduler.ACTION_SNOOZE.equals(action)) {
            handleReminderGroup(context, store,
                    Store.splitIds(intent.getStringExtra(AlarmScheduler.EXTRA_GROUP)));
        }
    }

    private void handleMedicationAlarm(Context context, Store store, String medId) {
        Med fired = store.findMed(medId);
        if (fired == null) {
            AlarmScheduler.scheduleAll(context);
            return;
        }

        LocalDate today = LocalDate.now();
        if (!fired.appliesOn(today) || fired.isTakenOn(today) || store.wasFiredToday(fired)) {
            AlarmScheduler.scheduleAll(context);
            return;
        }

        List<String> group = new ArrayList<>();
        for (Med med : store.getMeds()) {
            if (!med.time.equals(fired.time)) continue;
            if (!med.appliesOn(today)) continue;
            if (med.isTakenOn(today)) continue;
            if (store.wasFiredToday(med)) continue;

            group.add(med.id);
            store.setFiredDate(med.id, today.toString());
        }

        // Move all pending medication alarms to their next occurrence.
        AlarmScheduler.scheduleAll(context);

        if (group.isEmpty()) return;

        store.setActiveGroup(group);
        ReminderService.start(context, group);
    }

    private void handleReminderGroup(Context context, Store store, List<String> ids) {
        LocalDate today = LocalDate.now();
        List<String> valid = new ArrayList<>();

        for (String id : ids) {
            Med med = store.findMed(id);
            if (med == null) continue;
            if (med.isTakenOn(today)) continue;
            if (!med.appliesOn(today)) continue;
            valid.add(id);
        }

        if (valid.isEmpty()) {
            store.clearActiveGroup();
            return;
        }

        store.setActiveGroup(valid);
        ReminderService.start(context, valid);
    }

    private void handleMidnight(Context context) {
        AlarmScheduler.cancelFollowUps(context);
        new Store(context).clearActiveGroup();

        try {
            context.stopService(new Intent(context, ReminderService.class));
        } catch (Exception ignored) {
        }

        NotificationManager nm =
                (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm != null) {
            nm.cancel(ReminderService.NOTIFICATION_ID);
        }

        ReminderService.broadcastCloseAndRefresh(context);
    }
}
