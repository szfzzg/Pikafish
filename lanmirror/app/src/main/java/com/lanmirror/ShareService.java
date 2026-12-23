package com.lanmirror;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.graphics.Point;
import android.hardware.display.DisplayManager;
import android.media.MediaCodec;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * 被控端后台服务：采集屏幕并编码，通过 TCP 推送给观看端；
 * 同时接收观看端的手势/按键指令并注入到系统。
 */
public class ShareService extends Service implements VideoEncoder.Callback {

    private static final String TAG = "ShareService";
    public static final String ACTION_START = "com.lanmirror.action.START";
    public static final String ACTION_STOP = "com.lanmirror.action.STOP";

    private static final String CHANNEL_ID = "lanmirror_share";
    private static final int NOTIFICATION_ID = 1001;

    /** 由 Activity 传入的录屏授权结果（避免大对象走 Intent）。 */
    private static int pendingResultCode;
    private static Intent pendingResultData;

    public static volatile boolean running;
    public static volatile int viewerCount;
    public static volatile String lastError;

    private static final List<Runnable> listeners = new ArrayList<>();

    public static void addStateListener(Runnable listener) {
        synchronized (listeners) {
            listeners.add(listener);
        }
    }

    public static void removeStateListener(Runnable listener) {
        synchronized (listeners) {
            listeners.remove(listener);
        }
    }

    private static void notifyState() {
        final List<Runnable> copy;
        synchronized (listeners) {
            copy = new ArrayList<>(listeners);
        }
        new Handler(Looper.getMainLooper()).post(() -> {
            for (Runnable r : copy) {
                r.run();
            }
        });
    }

    public static void startCapture(Context context, int resultCode, Intent data) {
        pendingResultCode = resultCode;
        pendingResultData = data;
        Intent intent = new Intent(context, ShareService.class).setAction(ACTION_START);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            context.startForegroundService(intent);
        } else {
            context.startService(intent);
        }
    }

    public static void stopCapture(Context context) {
        try {
            context.startService(new Intent(context, ShareService.class).setAction(ACTION_STOP));
        } catch (Exception e) {
            context.stopService(new Intent(context, ShareService.class));
        }
    }

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final List<Client> clients = new ArrayList<>();
    private boolean stopping;

    private MediaProjection projection;
    private VideoEncoder encoder;
    private ServerSocket controlServer;
    private PowerManager.WakeLock wakeLock;
    private WifiManager.WifiLock wifiLock;

    private byte[] currentSps;
    private byte[] currentPps;
    private volatile int captureWidth;
    private volatile int captureHeight;
    private int captureDensity;

    private final Runnable restartCaptureRunnable = this::restartCaptureIfNeeded;

    private final DisplayManager.DisplayListener displayListener = new DisplayManager.DisplayListener() {
        @Override
        public void onDisplayAdded(int displayId) {
        }

        @Override
        public void onDisplayRemoved(int displayId) {
        }

        @Override
        public void onDisplayChanged(int displayId) {
            if (displayId != Display.DEFAULT_DISPLAY) {
                return;
            }
            handler.removeCallbacks(restartCaptureRunnable);
            handler.postDelayed(restartCaptureRunnable, 400);
        }
    };

    @Override
    public void onCreate() {
        super.onCreate();
        createChannel();
        startControlServer();
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        String action = intent == null ? ACTION_START : intent.getAction();
        if (ACTION_STOP.equals(action)) {
            shutdown();
            return START_NOT_STICKY;
        }
        startForegroundCompat(buildNotification("正在准备屏幕共享…"));
        if (!startProjection()) {
            shutdown();
            return START_NOT_STICKY;
        }
        return START_NOT_STICKY;
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public void onDestroy() {
        shutdown();
        super.onDestroy();
    }

    private void startForegroundCompat(Notification notification) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(NOTIFICATION_ID, notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PROJECTION);
        } else {
            startForeground(NOTIFICATION_ID, notification);
        }
    }

    private boolean startProjection() {
        if (projection != null) {
            return true;
        }
        Intent data = pendingResultData;
        if (data == null) {
            lastError = "缺少录屏授权";
            return false;
        }
        try {
            MediaProjectionManager manager =
                    (MediaProjectionManager) getSystemService(Context.MEDIA_PROJECTION_SERVICE);
            projection = manager.getMediaProjection(pendingResultCode, data);
        } catch (Exception e) {
            Log.w(TAG, "获取 MediaProjection 失败", e);
            lastError = "获取录屏权限失败：" + e.getMessage();
            return false;
        }
        if (projection == null) {
            lastError = "录屏权限被拒绝";
            return false;
        }
        pendingResultData = null;
        projection.registerCallback(new MediaProjection.Callback() {
            @Override
            public void onStop() {
                handler.post(ShareService.this::shutdown);
            }
        }, handler);

        acquireLocks();
        DisplayManager dm = (DisplayManager) getSystemService(Context.DISPLAY_SERVICE);
        dm.registerDisplayListener(displayListener, handler);

        running = true;
        if (!startEncoder()) {
            return false;
        }
        updateNotification();
        notifyState();
        return true;
    }

    private boolean startEncoder() {
        Point size = realScreenSize();
        DisplayMetrics metrics = new DisplayMetrics();
        Display display = ((DisplayManager) getSystemService(Context.DISPLAY_SERVICE))
                .getDisplay(Display.DEFAULT_DISPLAY);
        if (display == null) {
            lastError = "无法获取屏幕信息";
            return false;
        }
        display.getRealMetrics(metrics);
        captureDensity = metrics.densityDpi;
        captureWidth = size.x;
        captureHeight = size.y;

        encoder = new VideoEncoder(projection, this);
        try {
            encoder.start(captureWidth, captureHeight, captureDensity);
            return true;
        } catch (Exception e) {
            Log.w(TAG, "启动编码器失败", e);
            lastError = "启动编码器失败：" + e.getMessage();
            return false;
        }
    }

    private void restartCaptureIfNeeded() {
        if (projection == null) {
            return;
        }
        Point size = realScreenSize();
        if (size.x == captureWidth && size.y == captureHeight) {
            return;
        }
        Log.i(TAG, "屏幕方向/尺寸变化，重新启动编码 " + size.x + "x" + size.y);
        if (encoder != null) {
            encoder.stop();
            encoder = null;
        }
        currentSps = null;
        currentPps = null;
        if (!startEncoder()) {
            shutdown();
        }
    }

    private Point realScreenSize() {
        Point point = new Point();
        DisplayManager dm = (DisplayManager) getSystemService(Context.DISPLAY_SERVICE);
        Display display = dm.getDisplay(Display.DEFAULT_DISPLAY);
        if (display != null) {
            display.getRealSize(point);
        }
        if (point.x == 0 || point.y == 0) {
            DisplayMetrics metrics = getResources().getDisplayMetrics();
            point.x = metrics.widthPixels;
            point.y = metrics.heightPixels;
        }
        return point;
    }

    private void acquireLocks() {
        try {
            PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
            wakeLock = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "lanmirror:share");
            wakeLock.setReferenceCounted(false);
            wakeLock.acquire();
        } catch (Exception ignored) {
        }
        try {
            WifiManager wifi = (WifiManager) getApplicationContext()
                    .getSystemService(Context.WIFI_SERVICE);
            if (wifi != null) {
                wifiLock = wifi.createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "lanmirror:wifi");
                wifiLock.setReferenceCounted(false);
                wifiLock.acquire();
            }
        } catch (Exception ignored) {
        }
    }

    private void releaseLocks() {
        try {
            if (wakeLock != null && wakeLock.isHeld()) {
                wakeLock.release();
            }
        } catch (Exception ignored) {
        }
        wakeLock = null;
        try {
            if (wifiLock != null && wifiLock.isHeld()) {
                wifiLock.release();
            }
        } catch (Exception ignored) {
        }
        wifiLock = null;
    }

    // ---------------- 控制通道 ----------------

    private void startControlServer() {
        new Thread(() -> {
            try {
                ServerSocket server = new ServerSocket();
                server.setReuseAddress(true);
                server.bind(new InetSocketAddress(Protocol.CONTROL_PORT));
                controlServer = server;
                while (!server.isClosed()) {
                    Socket socket = server.accept();
                    try {
                        acceptClient(socket);
                    } catch (Exception e) {
                        Log.w(TAG, "接入观看端失败", e);
                        try {
                            socket.close();
                        } catch (Exception ignored) {
                        }
                    }
                }
            } catch (Exception e) {
                if (controlServer != null && !controlServer.isClosed()) {
                    Log.w(TAG, "控制端口监听失败", e);
                    lastError = "控制端口被占用：" + e.getMessage();
                }
            }
        }, "control-server").start();
    }

    private void acceptClient(Socket socket) throws IOException {
        socket.setTcpNoDelay(true);
        socket.setSoTimeout(6000);
        DataInputStream in = new DataInputStream(new BufferedInputStream(socket.getInputStream(), 8192));
        DataOutputStream out = new DataOutputStream(
                new BufferedOutputStream(socket.getOutputStream(), 128 * 1024));

        byte type = in.readByte();
        if (type != Protocol.C2H_HELLO) {
            socket.close();
            return;
        }
        int magic = in.readInt();
        int version = in.readInt();
        String name = in.readUTF();
        if (magic != Protocol.MAGIC || version != Protocol.VERSION) {
            socket.close();
            return;
        }
        socket.setSoTimeout(0);

        Client client = new Client(socket, in, out, name);
        synchronized (clients) {
            clients.add(client);
        }
        viewerCount = clients.size();
        Log.i(TAG, "观看端接入：" + name);

        if (currentSps != null) {
            client.offerConfig(Protocol.configPacket(captureWidth, captureHeight, currentSps, currentPps));
        }
        VideoEncoder enc = encoder;
        if (enc != null) {
            enc.requestKeyFrame();
        }
        client.start();
        updateNotification();
        notifyState();
    }

    private class Client {
        private final Socket socket;
        private final DataInputStream in;
        private final DataOutputStream out;
        private final String name;
        private final LinkedBlockingQueue<byte[]> queue = new LinkedBlockingQueue<>(4);
        private volatile boolean alive = true;

        Client(Socket socket, DataInputStream in, DataOutputStream out, String name) {
            this.socket = socket;
            this.in = in;
            this.out = out;
            this.name = name;
        }

        void start() {
            new Thread(this::readLoop, "client-read").start();
            new Thread(this::writeLoop, "client-write").start();
        }

        void offerConfig(byte[] packet) {
            queue.clear();
            queue.offer(packet);
        }

        void offerFrame(byte[] packet, boolean keyFrame) {
            if (queue.size() >= 4) {
                if (!keyFrame) {
                    return; // 丢帧优先保证实时性
                }
                queue.clear();
            }
            queue.offer(packet);
        }

        private void writeLoop() {
            try {
                while (alive) {
                    byte[] packet = queue.poll(1, TimeUnit.SECONDS);
                    if (packet == null) {
                        continue;
                    }
                    out.write(packet);
                    out.flush();
                }
            } catch (Exception e) {
                close();
            }
        }

        private void readLoop() {
            try {
                while (alive) {
                    byte type = in.readByte();
                    if (type == Protocol.C2H_GESTURE) {
                        int count = in.readInt();
                        long duration = in.readLong();
                        float[] xy = new float[count * 2];
                        for (int i = 0; i < xy.length; i++) {
                            xy[i] = in.readFloat();
                        }
                        RemoteAccessibilityService.injectGesture(xy, duration);
                    } else if (type == Protocol.C2H_KEY) {
                        RemoteAccessibilityService.injectGlobalAction(in.readInt());
                    } else if (type == Protocol.C2H_REQUEST_KEY) {
                        VideoEncoder enc = encoder;
                        if (enc != null) {
                            enc.requestKeyFrame();
                        }
                    } else {
                        break;
                    }
                }
            } catch (Exception ignored) {
            }
            close();
        }

        void close() {
            if (!alive) {
                return;
            }
            alive = false;
            try {
                socket.close();
            } catch (Exception ignored) {
            }
            synchronized (clients) {
                clients.remove(this);
            }
            viewerCount = clients.size();
            Log.i(TAG, "观看端断开：" + name);
            handler.post(() -> {
                updateNotification();
                notifyState();
            });
        }
    }

    // ---------------- VideoEncoder.Callback ----------------

    @Override
    public void onConfig(int width, int height, byte[] sps, byte[] pps) {
        currentSps = sps;
        currentPps = pps;
        captureWidth = width;
        captureHeight = height;
        byte[] packet = Protocol.configPacket(width, height, sps, pps);
        Client[] array;
        synchronized (clients) {
            array = clients.toArray(new Client[0]);
        }
        for (Client client : array) {
            client.offerConfig(packet);
        }
        Log.i(TAG, "编码参数就绪 " + width + "x" + height);
    }

    @Override
    public void onFrame(long ptsUs, int flags, byte[] data) {
        Client[] array;
        synchronized (clients) {
            array = clients.toArray(new Client[0]);
        }
        if (array.length == 0) {
            return;
        }
        byte[] packet = Protocol.framePacket(ptsUs, flags, data);
        boolean keyFrame = (flags & MediaCodec.BUFFER_FLAG_KEY_FRAME) != 0;
        for (Client client : array) {
            client.offerFrame(packet, keyFrame);
        }
    }

    // ---------------- 通知 ----------------

    private void createChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
            NotificationChannel channel = new NotificationChannel(
                    CHANNEL_ID, "屏幕共享", NotificationManager.IMPORTANCE_LOW);
            channel.setShowBadge(false);
            nm.createNotificationChannel(channel);
        }
    }

    private Notification buildNotification(String text) {
        Intent open = new Intent(this, MainActivity.class);
        open.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        int flags = PendingIntent.FLAG_UPDATE_CURRENT;
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            flags |= PendingIntent.FLAG_IMMUTABLE;
        }
        PendingIntent content = PendingIntent.getActivity(this, 0, open, flags);

        Notification.Builder builder;
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            builder = new Notification.Builder(this, CHANNEL_ID);
        } else {
            builder = new Notification.Builder(this);
        }
        return builder
                .setContentTitle("互控投屏 · 屏幕共享中")
                .setContentText(text)
                .setSmallIcon(R.drawable.ic_launcher)
                .setOngoing(true)
                .setContentIntent(content)
                .build();
    }

    private void updateNotification() {
        if (!running) {
            return;
        }
        String text = viewerCount == 0
                ? "等待其它设备连接…"
                : viewerCount + " 台设备正在观看本机屏幕";
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        nm.notify(NOTIFICATION_ID, buildNotification(text));
    }

    // ---------------- 收尾 ----------------

    private void shutdown() {
        if (stopping) {
            return;
        }
        stopping = true;
        if (encoder != null) {
            encoder.stop();
            encoder = null;
        }
        DisplayManager dm = (DisplayManager) getSystemService(Context.DISPLAY_SERVICE);
        try {
            dm.unregisterDisplayListener(displayListener);
        } catch (Exception ignored) {
        }
        if (projection != null) {
            try {
                projection.stop();
            } catch (Exception ignored) {
            }
            projection = null;
        }
        if (controlServer != null) {
            try {
                controlServer.close();
            } catch (Exception ignored) {
            }
            controlServer = null;
        }
        Client[] array;
        synchronized (clients) {
            array = clients.toArray(new Client[0]);
        }
        for (Client client : array) {
            client.close();
        }
        synchronized (clients) {
            clients.clear();
        }
        viewerCount = 0;
        currentSps = null;
        currentPps = null;
        releaseLocks();
        running = false;
        handler.removeCallbacks(restartCaptureRunnable);
        stopForeground(true);
        notifyState();
        stopSelf();
    }
}
