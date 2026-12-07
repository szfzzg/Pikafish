package com.medreminder.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.content.res.AssetFileDescriptor;
import android.graphics.drawable.Icon;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class ReminderService extends Service {
    public static final String CHANNEL_ID = "med_reminder_alarm";
    public static final int NOTIFICATION_ID = 2001;

    public static final String ACTION_START = "com.medreminder.app.SERVICE_START";
    public static final String ACTION_STOP = "com.medreminder.app.SERVICE_STOP";
    public static final String ACTION_SNOOZE = "com.medreminder.app.SERVICE_SNOOZE";
    public static final String ACTION_MIDNIGHT = "com.medreminder.app.SERVICE_MIDNIGHT";
    public static final String ACTION_CLOSED = "com.medreminder.app.REMINDER_CLOSED";
    public static final String ACTION_REFRESH = "com.medreminder.app.REFRESH";

    private static final String EXTRA_GROUP = "group";
    private static final int REQ_FULLSCREEN = 7001;
    private static final int REQ_STOP = 7002;
    private static final int REQ_SNOOZE = 7003;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private Store store;
    private List<String> group = new ArrayList<>();
    private boolean active;
    private MediaPlayer player;
    private PowerManager.WakeLock wakeLock;

    private final Runnable audioEndRunnable = createAudioEndRunnable();

    private Runnable createAudioEndRunnable() {
        return new Runnable() {
            @Override
            public void run() {
                stopAudio();
                if (active && store.isPowerOn()) {
                    AlarmScheduler.scheduleRepeat(ReminderService.this, group,
                            store.getDelayMinutes());
                }
            }
        };
    }

    public static void start(Context context, List<String> ids) {
        Intent intent = new Intent(context, ReminderService.class)
                .setAction(ACTION_START)
                .putExtra(EXTRA_GROUP, Store.joinIds(ids));
        try {
            context.startForegroundService(intent);
        } catch (Exception ignored) {
        }
    }

    public static void requestStop(Context context, List<String> ids) {
        try {
            context.startService(new Intent(context, ReminderService.class)
                    .setAction(ACTION_STOP)
                    .putExtra(EXTRA_GROUP, Store.joinIds(ids)));
        } catch (Exception ignored) {
        }
    }

    public static void requestSnooze(Context context, List<String> ids) {
        try {
            context.startService(new Intent(context, ReminderService.class)
                    .setAction(ACTION_SNOOZE)
                    .putExtra(EXTRA_GROUP, Store.joinIds(ids)));
        } catch (Exception ignored) {
        }
    }

    public static void requestMidnightStop(Context context) {
        try {
            context.startService(new Intent(context, ReminderService.class)
                    .setAction(ACTION_MIDNIGHT));
        } catch (Exception ignored) {
        }
    }

    public static void broadcastCloseAndRefresh(Context context) {
        Context app = context.getApplicationContext();
        Intent closed = new Intent(ACTION_CLOSED).setPackage(app.getPackageName());
        Intent refresh = new Intent(ACTION_REFRESH).setPackage(app.getPackageName());
        app.sendBroadcast(closed);
        app.sendBroadcast(refresh);
    }

    public static void broadcastRefresh(Context context) {
        Context app = context.getApplicationContext();
        app.sendBroadcast(new Intent(ACTION_REFRESH).setPackage(app.getPackageName()));
    }

    @Override
    public void onCreate() {
        super.onCreate();
        store = new Store(this);
        createNotificationChannel();
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent == null) {
            if (store.isPowerOn()) {
                List<String> saved = store.getActiveGroup();
                if (!saved.isEmpty()) {
                    group = saved;
                    active = true;
                    startAsForeground();
                    AlarmScheduler.scheduleMidnightStop(this);
                    playVoice();
                    return START_STICKY;
                }
            }
            stopSelf();
            return START_NOT_STICKY;
        }

        String action = intent.getAction();
        if (ACTION_START.equals(action)) {
            List<String> ids = Store.splitIds(intent.getStringExtra(EXTRA_GROUP));
            if (ids.isEmpty()) ids = store.getActiveGroup();
            if (ids.isEmpty() || !store.isPowerOn()) {
                stopSelf();
                return START_NOT_STICKY;
            }

            group = ids;
            store.setActiveGroup(group);
            active = true;

            startAsForeground();
            AlarmScheduler.scheduleMidnightStop(this);
            playVoice();
            maybeShowActivity();
            return START_STICKY;
        }

        if (ACTION_STOP.equals(action)) {
            List<String> ids = Store.splitIds(intent.getStringExtra(EXTRA_GROUP));
            if (!ids.isEmpty()) group = ids;
            handleStop();
            return START_NOT_STICKY;
        }

        if (ACTION_SNOOZE.equals(action)) {
            List<String> ids = Store.splitIds(intent.getStringExtra(EXTRA_GROUP));
            if (!ids.isEmpty()) group = ids;
            handleSnooze();
            return START_NOT_STICKY;
        }

        if (ACTION_MIDNIGHT.equals(action)) {
            handleMidnight();
            return START_NOT_STICKY;
        }

        stopSelf();
        return START_NOT_STICKY;
    }

    private void startAsForeground() {
        Notification notification = buildNotification();
        if (Build.VERSION.SDK_INT >= 29) {
            startForeground(NOTIFICATION_ID, notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK);
        } else {
            startForeground(NOTIFICATION_ID, notification);
        }
    }

    private void maybeShowActivity() {
        try {
            Intent ui = new Intent(this, ReminderActivity.class)
                    .putExtra("group", Store.joinIds(group))
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                            | Intent.FLAG_ACTIVITY_CLEAR_TOP
                            | Intent.FLAG_ACTIVITY_SINGLE_TOP);
            startActivity(ui);
        } catch (Exception ignored) {
        }
    }

    private void createNotificationChannel() {
        NotificationManager nm =
                (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) return;

        NotificationChannel channel = new NotificationChannel(
                CHANNEL_ID,
                getString(R.string.channel_name),
                NotificationManager.IMPORTANCE_HIGH);
        channel.setDescription(getString(R.string.channel_desc));
        channel.setSound(null, null);
        channel.enableVibration(false);
        channel.setLockscreenVisibility(Notification.VISIBILITY_PUBLIC);
        nm.createNotificationChannel(channel);
    }

    private Notification buildNotification() {
        Intent fullIntent = new Intent(this, ReminderActivity.class)
                .putExtra("group", Store.joinIds(group))
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                        | Intent.FLAG_ACTIVITY_CLEAR_TOP
                        | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        PendingIntent fullPi = PendingIntent.getActivity(this, REQ_FULLSCREEN, fullIntent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        Intent stopIntent = new Intent(this, ReminderService.class)
                .setAction(ACTION_STOP)
                .putExtra(EXTRA_GROUP, Store.joinIds(group));
        PendingIntent stopPi = PendingIntent.getService(this, REQ_STOP, stopIntent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        Intent snoozeIntent = new Intent(this, ReminderService.class)
                .setAction(ACTION_SNOOZE)
                .putExtra(EXTRA_GROUP, Store.joinIds(group));
        PendingIntent snoozePi = PendingIntent.getService(this, REQ_SNOOZE, snoozeIntent,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

        Notification.Action snoozeAction = new Notification.Action.Builder(
                Icon.createWithResource(this, R.drawable.ic_notify), "稍后提醒", snoozePi).build();
        Notification.Action stopAction = new Notification.Action.Builder(
                Icon.createWithResource(this, R.drawable.ic_notify), "停止", stopPi).build();

        Notification.Builder builder = new Notification.Builder(this, CHANNEL_ID)
                .setSmallIcon(R.drawable.ic_notify)
                .setContentTitle("该服药了")
                .setContentText("请及时服药，点击查看提醒")
                .setCategory(Notification.CATEGORY_ALARM)
                .setVisibility(Notification.VISIBILITY_PUBLIC)
                .setPriority(Notification.PRIORITY_MAX)
                .setOngoing(true)
                .setAutoCancel(false)
                .setShowWhen(true)
                .setWhen(System.currentTimeMillis())
                .setFullScreenIntent(fullPi, true)
                .setContentIntent(fullPi)
                .addAction(snoozeAction)
                .addAction(stopAction);

        if (Build.VERSION.SDK_INT >= 31) {
            builder.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE);
        }
        return builder.build();
    }

    private void playVoice() {
        stopAudio();
        try {
            AssetFileDescriptor afd = getResources().openRawResourceFd(R.raw.voice);
            if (afd == null) return;

            MediaPlayer mp = new MediaPlayer();
            mp.setAudioAttributes(new AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ALARM)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                    .build());
            mp.setDataSource(afd.getFileDescriptor(), afd.getStartOffset(), afd.getLength());
            afd.close();
            mp.setLooping(true);
            mp.prepare();
            mp.start();

            player = mp;
            acquireWakeLock();

            int seconds = store.getVoiceSeconds();
            handler.postDelayed(audioEndRunnable, seconds * 1000L);
        } catch (Exception e) {
            stopAudio();
        }
    }

    private void acquireWakeLock() {
        releaseWakeLock();
        try {
            PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
            if (pm == null) return;
            wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "MedReminder:Voice");
            wakeLock.setReferenceCounted(false);
            wakeLock.acquire((store.getVoiceSeconds() + 10) * 1000L);
        } catch (Exception ignored) {
        }
    }

    private void releaseWakeLock() {
        if (wakeLock != null) {
            try {
                if (wakeLock.isHeld()) wakeLock.release();
            } catch (Exception ignored) {
            }
            wakeLock = null;
        }
    }

    private void stopAudio() {
        handler.removeCallbacks(audioEndRunnable);
        if (player != null) {
            try {
                if (player.isPlaying()) player.stop();
            } catch (Exception ignored) {
            }
            try {
                player.release();
            } catch (Exception ignored) {
            }
            player = null;
        }
        releaseWakeLock();
    }

    private void handleStop() {
        List<String> ids = group.isEmpty() ? store.getActiveGroup() : group;
        if (!ids.isEmpty()) {
            store.markTaken(ids, LocalDate.now());
        }
        store.clearActiveGroup();
        active = false;
        AlarmScheduler.cancelFollowUps(this);
        stopAudio();
        stopForegroundCompat();
        broadcastCloseAndRefresh(this);
        stopSelf();
    }

    private void handleSnooze() {
        List<String> ids = group.isEmpty() ? store.getActiveGroup() : group;
        int delay = store.getDelayMinutes();
        active = false;
        AlarmScheduler.cancelFollowUps(this);
        stopAudio();

        if (!ids.isEmpty() && store.isPowerOn()) {
            AlarmScheduler.scheduleSnooze(this, ids, delay);
            AlarmScheduler.scheduleMidnightStop(this);
        }

        store.clearActiveGroup();
        stopForegroundCompat();
        broadcastCloseAndRefresh(this);
        stopSelf();
    }

    private void handleMidnight() {
        active = false;
        AlarmScheduler.cancelFollowUps(this);
        stopAudio();
        store.clearActiveGroup();
        stopForegroundCompat();
        broadcastCloseAndRefresh(this);
        stopSelf();
    }

    private void stopForegroundCompat() {
        if (Build.VERSION.SDK_INT >= 24) {
            stopForeground(Service.STOP_FOREGROUND_REMOVE);
        } else {
            stopForeground(true);
        }
    }

    @Override
    public void onDestroy() {
        stopAudio();
        handler.removeCallbacksAndMessages(null);
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
}
