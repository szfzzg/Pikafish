package com.lanmirror;

import android.content.Context;
import android.media.MediaCodec;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * 控制通道服务端：应用进程存活期间常驻监听 TCP 47831。
 *
 * 与屏幕采集解耦：即使本机还没开始共享屏幕，也能接受观看端连接，
 * 并回一条状态提示，等本机开启共享后自动开始推流，避免「点设备连不上」。
 */
public final class ControlServer {

    private static final String TAG = "ControlServer";

    public static final String MSG_NOT_SHARING = "对方已打开「互控投屏」，但尚未开始共享屏幕。请让对方点击「开始共享」。";
    public static final String MSG_PREPARING = "对方正在准备共享屏幕…";
    public static final String MSG_STOPPED = "对方已停止共享屏幕。";

    public interface Listener {
        void onClientsChanged(int count);
    }

    private static ControlServer instance;

    private final Handler main = new Handler(Looper.getMainLooper());
    private final List<Client> clients = new ArrayList<>();
    private final List<Listener> listeners = new ArrayList<>();

    private ServerSocket serverSocket;
    private volatile String bindError;
    private volatile VideoEncoder encoder;
    private volatile int videoWidth;
    private volatile int videoHeight;
    private volatile byte[] sps;
    private volatile byte[] pps;
    private volatile boolean hasConfig;

    private ControlServer() {
    }

    public static synchronized void start(Context context) {
        if (instance != null) {
            return;
        }
        ControlServer server = new ControlServer();
        instance = server;
        server.listen();
    }

    public static ControlServer get() {
        return instance;
    }

    public static void addListener(Listener listener) {
        ControlServer server = instance;
        if (server == null) {
            return;
        }
        synchronized (server.listeners) {
            if (!server.listeners.contains(listener)) {
                server.listeners.add(listener);
            }
        }
    }

    public static void removeListener(Listener listener) {
        ControlServer server = instance;
        if (server == null) {
            return;
        }
        synchronized (server.listeners) {
            server.listeners.remove(listener);
        }
    }

    public String bindError() {
        return bindError;
    }

    public int clientCount() {
        synchronized (clients) {
            return clients.size();
        }
    }

    // ---------------- 监听与接入 ----------------

    private void listen() {
        new Thread(() -> {
            try {
                ServerSocket server = new ServerSocket();
                server.setReuseAddress(true);
                server.bind(new InetSocketAddress(Protocol.CONTROL_PORT));
                serverSocket = server;
                Log.i(TAG, "控制端口已监听 " + Protocol.CONTROL_PORT);
                while (!server.isClosed()) {
                    Socket socket = server.accept();
                    // 每个连接单独处理，避免慢客户端阻塞其它连接
                    new Thread(() -> {
                        try {
                            accept(socket);
                        } catch (Exception e) {
                            Log.w(TAG, "接入观看端失败", e);
                            closeQuietly(socket);
                        }
                    }, "client-accept").start();
                }
            } catch (Exception e) {
                if (serverSocket != null && !serverSocket.isClosed()) {
                    bindError = "控制端口 " + Protocol.CONTROL_PORT + " 监听失败：" + e.getMessage();
                    Log.w(TAG, "控制端口监听失败", e);
                }
            }
        }, "control-server").start();
    }

    private void accept(Socket socket) throws Exception {
        socket.setTcpNoDelay(true);
        socket.setSoTimeout(6000);
        DataInputStream in = new DataInputStream(new BufferedInputStream(socket.getInputStream(), 8192));
        DataOutputStream out = new DataOutputStream(
                new BufferedOutputStream(socket.getOutputStream(), 128 * 1024));

        byte type = in.readByte();
        if (type != Protocol.C2H_HELLO) {
            closeQuietly(socket);
            return;
        }
        int magic = in.readInt();
        int version = in.readInt();
        String name = in.readUTF();
        if (magic != Protocol.MAGIC || version != Protocol.VERSION) {
            closeQuietly(socket);
            return;
        }
        socket.setSoTimeout(0);

        Client client = new Client(socket, in, out, name);
        synchronized (clients) {
            clients.add(client);
        }
        Log.i(TAG, "观看端接入：" + name + "（当前 " + clientCount() + " 个）");
        notifyClientsChanged();

        // 先发当前状态，保证观看端立刻知道对方是否已开始共享
        if (hasConfig && encoder != null && encoder.isRunning()) {
            client.offerConfig(Protocol.configPacket(videoWidth, videoHeight, sps, pps));
            VideoEncoder enc = encoder;
            if (enc != null) {
                enc.requestKeyFrame();
            }
        } else if (encoder != null && encoder.isRunning()) {
            client.offerConfig(Protocol.statusPacket(MSG_PREPARING));
        } else {
            client.offerConfig(Protocol.statusPacket(MSG_NOT_SHARING));
        }

        client.start();
    }

    // ---------------- 编码器接入 ----------------

    public void setEncoder(VideoEncoder newEncoder) {
        encoder = newEncoder;
        hasConfig = false;
        sps = null;
        pps = null;
        if (newEncoder == null) {
            broadcastStatus(MSG_STOPPED);
        }
    }

    public void onConfig(int width, int height, byte[] csd0, byte[] csd1) {
        videoWidth = width;
        videoHeight = height;
        sps = csd0;
        pps = csd1;
        hasConfig = true;
        byte[] packet = Protocol.configPacket(width, height, sps, pps);
        Client[] snapshot = snapshotClients();
        for (Client client : snapshot) {
            client.offerConfig(packet);
        }
        VideoEncoder enc = encoder;
        if (enc != null) {
            enc.requestKeyFrame();
        }
        Log.i(TAG, "编码参数就绪 " + width + "x" + height);
    }

    public void onFrame(long ptsUs, int flags, byte[] data) {
        Client[] snapshot = snapshotClients();
        if (snapshot.length == 0) {
            return;
        }
        if (!hasConfig) {
            return;
        }
        byte[] packet = Protocol.framePacket(ptsUs, flags, data);
        boolean keyFrame = (flags & MediaCodec.BUFFER_FLAG_KEY_FRAME) != 0;
        for (Client client : snapshot) {
            client.offerFrame(packet, keyFrame);
        }
    }

    private void broadcastStatus(String message) {
        byte[] packet = Protocol.statusPacket(message);
        for (Client client : snapshotClients()) {
            client.offerConfig(packet);
        }
    }

    private Client[] snapshotClients() {
        synchronized (clients) {
            return clients.toArray(new Client[0]);
        }
    }

    private void notifyClientsChanged() {
        final int count = clientCount();
        final List<Listener> copy;
        synchronized (listeners) {
            copy = new ArrayList<>(listeners);
        }
        main.post(() -> {
            for (Listener listener : copy) {
                listener.onClientsChanged(count);
            }
        });
    }

    private static void closeQuietly(Socket socket) {
        try {
            socket.close();
        } catch (Exception ignored) {
        }
    }

    // ---------------- 单个观看端 ----------------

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
                    return; // 队列积压时丢弃非关键帧，保证实时性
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
                        if (enc != null && enc.isRunning()) {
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
            closeQuietly(socket);
            synchronized (clients) {
                clients.remove(this);
            }
            Log.i(TAG, "观看端断开：" + name + "（剩余 " + clientCount() + " 个）");
            notifyClientsChanged();
        }
    }
}
