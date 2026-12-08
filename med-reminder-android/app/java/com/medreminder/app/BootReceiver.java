package com.medreminder.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

public class BootReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null || intent.getAction() == null) return;
        String action = intent.getAction();
        Store store = new Store(context);

        if (Intent.ACTION_BOOT_COMPLETED.equals(action)
                || Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)) {
            store.clearActiveGroup();
            ReminderService.broadcastRefresh(context);
        }

        if (store.isPowerOn()) {
            AlarmScheduler.scheduleAll(context);
        }
    }
}
