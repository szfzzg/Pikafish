package com.lanmirror;

import android.content.Context;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import java.io.BufferedOutputStream;
import java.io.DataOutputStream;
import java.io.InputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.charset.StandardCharsets;

/** 文件发送端：把本机选中的文件推送到对端。 */
public class FileClient {

    public interface Listener {
        void onProgress(int percent);

        void onDone(String name);

        void onError(String message);
    }

    public static void send(Context context, Uri uri, String name, long size,
                            String host, int port, Listener listener) {
        final Handler main = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            try {
                Socket socket = new Socket();
                socket.connect(new InetSocketAddress(host, port), 6000);
                socket.setTcpNoDelay(true);

                DataOutputStream out = new DataOutputStream(
                        new BufferedOutputStream(socket.getOutputStream(), 128 * 1024));
                out.writeInt(Protocol.MAGIC);
                byte[] nameBytes = name.getBytes(StandardCharsets.UTF_8);
                out.writeInt(nameBytes.length);
                out.write(nameBytes);
                // 部分内容提供者拿不到文件大小，用 -1 表示「读到结束为止」
                out.writeLong(size > 0 ? size : -1);

                InputStream in = context.getContentResolver().openInputStream(uri);
                if (in == null) {
                    throw new IllegalStateException("无法读取所选文件");
                }
                byte[] buffer = new byte[128 * 1024];
                long sent = 0;
                int lastPercent = -1;
                int read;
                while ((read = in.read(buffer)) > 0) {
                    out.write(buffer, 0, read);
                    sent += read;
                    int percent = size > 0 ? (int) (sent * 100 / size) : -1;
                    if (percent >= 0 && percent != lastPercent && percent % 2 == 0) {
                        lastPercent = percent;
                        final int shown = percent;
                        main.post(() -> listener.onProgress(shown));
                    }
                }
                in.close();
                out.flush();
                socket.close();
                main.post(() -> listener.onDone(name));
            } catch (Exception e) {
                final String message = e.getMessage() == null
                        ? e.getClass().getSimpleName() : e.getMessage();
                main.post(() -> listener.onError(message));
            }
        }, "file-send").start();
    }
}
