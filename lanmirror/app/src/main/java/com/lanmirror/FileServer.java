package com.lanmirror;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.util.Log;
import android.webkit.MimeTypeMap;

import java.io.BufferedInputStream;
import java.io.DataInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/** 文件接收端：监听 TCP 47832，保存到「下载/LanMirror」。 */
public class FileServer {

    public interface Listener {
        void onReceiveStart(String name, long size);

        void onReceiveProgress(String name, int percent);

        void onReceiveDone(String name, String location);

        void onReceiveError(String message);
    }

    private static final String TAG = "FileServer";
    private static final String CHANNEL_ID = "lanmirror_files";
    private static final int NOTIFICATION_ID = 2001;
    private static final long MAX_SIZE = 4L * 1024 * 1024 * 1024;

    private static volatile FileServer instance;
    public static volatile Listener listener;

    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private ServerSocket serverSocket;

    private FileServer(Context context) {
        this.context = context.getApplicationContext();
    }

    public static synchronized void start(Context context) {
        if (instance != null) {
            return;
        }
        FileServer server = new FileServer(context);
        instance = server;
        server.createChannel();
        server.startServer();
    }

    private void startServer() {
        new Thread(() -> {
            try {
                ServerSocket server = new ServerSocket();
                server.setReuseAddress(true);
                server.bind(new InetSocketAddress(Protocol.FILE_PORT));
                serverSocket = server;
                while (!server.isClosed()) {
                    Socket socket = server.accept();
                    new Thread(() -> handle(socket), "file-recv").start();
                }
            } catch (Exception e) {
                Log.w(TAG, "文件端口监听失败", e);
            }
        }, "file-server").start();
    }

    private void handle(Socket socket) {
        OutputStream stream = null;
        try {
            socket.setSoTimeout(15000);
            DataInputStream in = new DataInputStream(
                    new BufferedInputStream(socket.getInputStream(), 128 * 1024));

            int magic = in.readInt();
            if (magic != Protocol.MAGIC) {
                return;
            }
            int nameLength = in.readInt();
            if (nameLength <= 0 || nameLength > 1024) {
                return;
            }
            byte[] nameBytes = new byte[nameLength];
            in.readFully(nameBytes);
            String name = sanitize(new String(nameBytes, StandardCharsets.UTF_8));
            long size = in.readLong();
            if (size < -1 || size > MAX_SIZE) {
                notifyListener(l -> l.onReceiveError("文件大小不合法"));
                return;
            }
            socket.setSoTimeout(0);

            final String fileName = name;
            final long totalSize = size;
            notifyListener(l -> l.onReceiveStart(fileName, totalSize));

            Target target = openTarget(fileName);
            if (target == null) {
                notifyListener(l -> l.onReceiveError("无法写入存储，请检查存储空间或权限"));
                return;
            }
            stream = target.stream;

            byte[] buffer = new byte[128 * 1024];
            long received = 0;
            int lastPercent = -1;
            while (totalSize < 0 || received < totalSize) {
                int want = totalSize < 0 ? buffer.length
                        : (int) Math.min(buffer.length, totalSize - received);
                int read = in.read(buffer, 0, want);
                if (read < 0) {
                    break;
                }
                stream.write(buffer, 0, read);
                received += read;
                if (totalSize > 0) {
                    int percent = (int) (received * 100 / totalSize);
                    if (percent / 10 != lastPercent / 10) {
                        lastPercent = percent;
                        final int shown = percent;
                        notifyListener(l -> l.onReceiveProgress(fileName, shown));
                        notifyProgress(fileName, percent);
                    }
                }
            }
            stream.flush();
            stream.close();
            stream = null;
            target.commit();

            if (totalSize >= 0 && received < totalSize) {
                notifyListener(l -> l.onReceiveError("传输中断，文件不完整"));
                notifyProgress(fileName + "（不完整）", 100);
            } else {
                notifyListener(l -> l.onReceiveDone(fileName, target.location));
                notifyProgress("已收到 " + fileName, 100);
            }
        } catch (Exception e) {
            Log.w(TAG, "接收文件失败", e);
            final String message = e.getMessage() == null ? e.getClass().getSimpleName() : e.getMessage();
            notifyListener(l -> l.onReceiveError("接收失败：" + message));
        } finally {
            if (stream != null) {
                try {
                    stream.close();
                } catch (Exception ignored) {
                }
            }
            try {
                socket.close();
            } catch (Exception ignored) {
            }
        }
    }

    private static String sanitize(String name) {
        String cleaned = name.replace('/', '_').replace('\\', '_').trim();
        if (cleaned.isEmpty() || cleaned.equals(".") || cleaned.equals("..")) {
            cleaned = "file";
        }
        return cleaned.length() > 120 ? cleaned.substring(0, 120) : cleaned;
    }

    private static class Target {
        OutputStream stream;
        Uri uri;
        String location;

        void commit() {
            if (uri == null) {
                return;
            }
            try {
                ContentValues values = new ContentValues();
                values.put(MediaStore.MediaColumns.IS_PENDING, 0);
                instance.context.getContentResolver().update(uri, values, null, null);
            } catch (Exception ignored) {
            }
        }
    }

    private Target openTarget(String fileName) {
        Target target = new Target();
        String mime = MimeTypeMap.getSingleton()
                .getMimeTypeFromExtension(extensionOf(fileName));
        if (mime == null) {
            mime = "application/octet-stream";
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                ContentResolver resolver = context.getContentResolver();
                ContentValues values = new ContentValues();
                values.put(MediaStore.MediaColumns.DISPLAY_NAME, fileName);
                values.put(MediaStore.MediaColumns.MIME_TYPE, mime);
                values.put(MediaStore.MediaColumns.RELATIVE_PATH,
                        Environment.DIRECTORY_DOWNLOADS + "/LanMirror");
                values.put(MediaStore.MediaColumns.IS_PENDING, 1);
                Uri uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
                if (uri == null) {
                    return null;
                }
                target.uri = uri;
                target.stream = resolver.openOutputStream(uri);
                target.location = "下载/LanMirror/" + fileName;
                return target.stream == null ? null : target;
            } catch (Exception e) {
                Log.w(TAG, "MediaStore 写入失败", e);
                return null;
            }
        }

        try {
            File dir = new File(
                    Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS),
                    "LanMirror");
            if (!dir.exists() && !dir.mkdirs()) {
                dir = context.getExternalFilesDir("received");
            }
            if (dir == null) {
                return null;
            }
            File file = new File(dir, fileName);
            if (file.exists()) {
                file = new File(dir, System.currentTimeMillis() + "_" + fileName);
            }
            target.stream = new FileOutputStream(file);
            target.location = file.getAbsolutePath();
            return target;
        } catch (Exception e) {
            Log.w(TAG, "文件写入失败", e);
            return null;
        }
    }

    private static String extensionOf(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 && dot < name.length() - 1
                ? name.substring(dot + 1).toLowerCase(Locale.ROOT) : "";
    }

    private void createChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
            NotificationChannel channel = new NotificationChannel(
                    CHANNEL_ID, "文件传输", NotificationManager.IMPORTANCE_LOW);
            channel.setShowBadge(false);
            nm.createNotificationChannel(channel);
        }
    }

    private void notifyProgress(String text, int percent) {
        try {
            NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
            Intent open = new Intent(context, MainActivity.class)
                    .setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                flags |= PendingIntent.FLAG_IMMUTABLE;
            }
            PendingIntent content = PendingIntent.getActivity(context, 0, open, flags);

            Notification.Builder builder;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                builder = new Notification.Builder(context, CHANNEL_ID);
            } else {
                builder = new Notification.Builder(context);
            }
            builder.setContentTitle("互控投屏 · 文件传输")
                    .setContentText(text)
                    .setSmallIcon(R.drawable.ic_launcher)
                    .setContentIntent(content)
                    .setProgress(100, percent, percent >= 100);
            nm.notify(NOTIFICATION_ID, builder.build());
        } catch (Exception ignored) {
        }
    }

    private void notifyListener(java.util.function.Consumer<Listener> action) {
        main.post(() -> {
            Listener l = listener;
            if (l != null) {
                action.accept(l);
            }
        });
    }
}
