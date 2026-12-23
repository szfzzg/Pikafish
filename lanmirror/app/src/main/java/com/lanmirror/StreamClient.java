package com.lanmirror;

import android.media.MediaCodec;
import android.media.MediaFormat;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Surface;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.ByteBuffer;
import java.util.Locale;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * 观看端：连接被控端，接收 H.264 码流解码渲染到 Surface，
 * 并把触摸事件回传给被控端。
 *
 * Surface 可在不中断连接的前提下替换（画面自适应缩放会重建 Surface）。
 */
public class StreamClient {

    public interface Listener {
        void onVideoSize(int width, int height);

        void onStats(String text);

        void onError(String message);

        void onClosed();
    }

    private static final String TAG = "StreamClient";

    private final String host;
    private final int port;
    private final String selfName;
    private final Listener listener;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final LinkedBlockingQueue<byte[]> sendQueue = new LinkedBlockingQueue<>(64);

    private final Object decoderLock = new Object();
    private volatile Surface surface;
    private MediaCodec decoder;
    private Thread drainThread;

    private boolean hasConfig;
    private int configWidth;
    private int configHeight;
    private byte[] csd0;
    private byte[] csd1;

    private Socket socket;
    private DataOutputStream out;
    private volatile boolean running;
    private Thread readThread;
    private Thread writeThread;

    public StreamClient(Surface surface, String host, int port, String selfName, Listener listener) {
        this.surface = surface;
        this.host = host;
        this.port = port;
        this.selfName = selfName;
        this.listener = listener;
    }

    public void start() {
        if (running) {
            return;
        }
        running = true;
        readThread = new Thread(this::readLoop, "stream-read");
        readThread.start();
        writeThread = new Thread(this::writeLoop, "stream-write");
        writeThread.start();
    }

    /** 更换渲染目标；传 null 表示 Surface 已销毁。连接保持不变。 */
    public void setSurface(Surface newSurface) {
        synchronized (decoderLock) {
            if (newSurface == null) {
                surface = null;
                releaseDecoderLocked();
                return;
            }
            if (newSurface == surface && decoder != null) {
                return;
            }
            surface = newSurface;
            rebuildDecoderLocked();
        }
        if (running) {
            sendQueue.offer(Protocol.requestKeyPacket());
        }
    }

    public void sendGesture(float[] xy, long durationMs) {
        if (!running || xy.length < 2) {
            return;
        }
        sendQueue.offer(Protocol.gesturePacket(xy, durationMs));
    }

    public void sendKey(int action) {
        if (!running) {
            return;
        }
        sendQueue.offer(Protocol.keyPacket(action));
    }

    public void close() {
        running = false;
        try {
            if (socket != null) {
                socket.close();
            }
        } catch (Exception ignored) {
        }
        synchronized (decoderLock) {
            releaseDecoderLocked();
        }
    }

    // ---------------- 接收 ----------------

    private void readLoop() {
        try {
            socket = new Socket();
            socket.setTcpNoDelay(true);
            socket.connect(new InetSocketAddress(host, port), 6000);
            socket.setSoTimeout(8000);

            out = new DataOutputStream(new BufferedOutputStream(socket.getOutputStream(), 16 * 1024));
            out.write(Protocol.helloPacket(selfName));
            out.flush();

            DataInputStream in = new DataInputStream(
                    new BufferedInputStream(socket.getInputStream(), 256 * 1024));
            socket.setSoTimeout(0);

            int frames = 0;
            long bytes = 0;
            long windowStart = System.currentTimeMillis();

            while (running) {
                byte type = in.readByte();
                if (type == Protocol.H2C_CONFIG) {
                    int width = in.readInt();
                    int height = in.readInt();
                    int count = in.readInt();
                    byte[][] csd = new byte[count][];
                    for (int i = 0; i < count; i++) {
                        int length = in.readInt();
                        csd[i] = new byte[length];
                        in.readFully(csd[i]);
                    }
                    applyConfig(width, height, csd);
                    main.post(() -> listener.onVideoSize(width, height));
                } else if (type == Protocol.H2C_FRAME) {
                    long pts = in.readLong();
                    int flags = in.readInt();
                    int length = in.readInt();
                    byte[] data = new byte[length];
                    in.readFully(data);
                    feedDecoder(data, pts, flags);
                    frames++;
                    bytes += length + 13;
                } else {
                    Log.w(TAG, "未知数据包类型 " + type);
                    break;
                }

                long now = System.currentTimeMillis();
                if (now - windowStart >= 1000) {
                    String text = frames + " fps · "
                            + String.format(Locale.US, "%.1f", bytes * 8.0 / 1000.0 / 1000.0)
                            + " Mbps";
                    main.post(() -> listener.onStats(text));
                    frames = 0;
                    bytes = 0;
                    windowStart = now;
                }
            }
        } catch (Exception e) {
            if (running) {
                Log.w(TAG, "接收失败", e);
                final String message = e.getMessage() == null
                        ? e.getClass().getSimpleName() : e.getMessage();
                main.post(() -> listener.onError("连接中断：" + message));
            }
        } finally {
            running = false;
            synchronized (decoderLock) {
                releaseDecoderLocked();
            }
            main.post(listener::onClosed);
        }
    }

    private void writeLoop() {
        try {
            while (running) {
                if (out == null) {
                    Thread.sleep(20);
                    continue;
                }
                byte[] packet = sendQueue.poll(200, TimeUnit.MILLISECONDS);
                if (packet == null) {
                    continue;
                }
                out.write(packet);
                out.flush();
            }
        } catch (Exception ignored) {
        }
    }

    // ---------------- 解码 ----------------

    private void applyConfig(int width, int height, byte[][] csd) {
        synchronized (decoderLock) {
            configWidth = width;
            configHeight = height;
            csd0 = csd.length > 0 ? csd[0] : null;
            csd1 = csd.length > 1 ? csd[1] : null;
            hasConfig = true;
            rebuildDecoderLocked();
        }
    }

    private void rebuildDecoderLocked() {
        releaseDecoderLocked();
        if (!hasConfig || surface == null || !surface.isValid()) {
            return;
        }
        try {
            MediaFormat format = MediaFormat.createVideoFormat("video/avc", configWidth, configHeight);
            if (csd0 != null) {
                format.setByteBuffer("csd-0", ByteBuffer.wrap(csd0));
            }
            if (csd1 != null) {
                format.setByteBuffer("csd-1", ByteBuffer.wrap(csd1));
            }
            decoder = MediaCodec.createDecoderByType("video/avc");
            decoder.configure(format, surface, null, 0);
            decoder.start();

            final MediaCodec codec = decoder;
            drainThread = new Thread(() -> drainLoop(codec), "stream-drain");
            drainThread.start();
            Log.i(TAG, "解码器就绪 " + configWidth + "x" + configHeight);
        } catch (Exception e) {
            Log.w(TAG, "创建解码器失败", e);
            decoder = null;
            final String message = e.getMessage() == null
                    ? e.getClass().getSimpleName() : e.getMessage();
            main.post(() -> listener.onError("解码器初始化失败：" + message));
        }
    }

    private void feedDecoder(byte[] data, long pts, int flags) {
        synchronized (decoderLock) {
            MediaCodec codec = decoder;
            if (codec == null) {
                return;
            }
            try {
                int index = codec.dequeueInputBuffer(5_000);
                if (index < 0) {
                    return; // 解码器繁忙，丢弃该帧
                }
                ByteBuffer buffer = codec.getInputBuffer(index);
                if (buffer == null) {
                    return;
                }
                buffer.clear();
                buffer.put(data);
                codec.queueInputBuffer(index, 0, data.length, pts,
                        flags & MediaCodec.BUFFER_FLAG_KEY_FRAME);
            } catch (Exception e) {
                Log.w(TAG, "送帧失败", e);
            }
        }
    }

    private void drainLoop(MediaCodec codec) {
        MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
        while (running && codec == decoder) {
            try {
                int index = codec.dequeueOutputBuffer(info, 10_000);
                if (index >= 0) {
                    codec.releaseOutputBuffer(index, true);
                }
            } catch (IllegalStateException e) {
                break;
            } catch (Exception e) {
                if (running) {
                    Log.w(TAG, "解码循环异常", e);
                }
            }
        }
    }

    private void releaseDecoderLocked() {
        MediaCodec codec = decoder;
        decoder = null;
        if (codec != null) {
            try {
                codec.stop();
            } catch (Exception ignored) {
            }
            try {
                codec.release();
            } catch (Exception ignored) {
            }
        }
        Thread thread = drainThread;
        drainThread = null;
        if (thread != null) {
            try {
                thread.join(400);
            } catch (InterruptedException ignored) {
            }
        }
    }
}
