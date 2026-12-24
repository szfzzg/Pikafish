package com.lanmirror;

import android.content.Context;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import org.json.JSONObject;

import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * 局域网设备发现：UDP 广播自身信息，同时收集其它设备。
 * 广播包为 JSON：{"id":"...","n":"设备名","ip":"192.168.1.23","cp":47831,"fp":47832}
 *
 * 连接地址优先使用 UDP 包的源地址（一定是在当前局域网内可达的地址），
 * 对端自报的 IP 作为备用地址，两者都会交给连接层依次尝试。
 */
public class Discovery {

    private static final String TAG = "Discovery";
    private static final long BROADCAST_INTERVAL = 1500;
    private static final long EXPIRE_AFTER = 8000;

    public static class Device {
        public final String id;
        public final String name;
        /** 首选连接地址：UDP 包源地址（局域网内实际可达）。 */
        public final String ip;
        /** 备用连接地址：对端自报的 IP（可能与首选不同）。 */
        public final String altIp;
        public final int controlPort;
        public final int filePort;
        public long lastSeen;

        Device(String id, String name, String ip, String altIp, int controlPort, int filePort) {
            this.id = id;
            this.name = name;
            this.ip = ip;
            this.altIp = altIp;
            this.controlPort = controlPort;
            this.filePort = filePort;
            this.lastSeen = System.currentTimeMillis();
        }

        /** 连接候选列表：首选 + 备用（去重）。 */
        public String[] candidateIps() {
            if (altIp == null || altIp.isEmpty() || altIp.equals(ip)) {
                return new String[]{ip};
            }
            return new String[]{ip, altIp};
        }
    }

    public interface Listener {
        void onDevicesChanged(List<Device> devices);
    }

    private final Context context;
    public final String selfId = UUID.randomUUID().toString().substring(0, 8);
    private final String selfName;

    private volatile boolean running;
    private DatagramSocket socket;
    private WifiManager.MulticastLock multicastLock;
    private final Map<String, Device> devices = new LinkedHashMap<>();
    private final Handler handler = new Handler(Looper.getMainLooper());
    private Listener listener;

    public Discovery(Context context, String selfName) {
        this.context = context.getApplicationContext();
        this.selfName = selfName;
    }

    public void setListener(Listener listener) {
        this.listener = listener;
        notifyChanged();
    }

    public void start() {
        if (running) {
            return;
        }
        running = true;
        try {
            socket = new DatagramSocket(null);
            socket.setReuseAddress(true);
            socket.setBroadcast(true);
            socket.bind(new java.net.InetSocketAddress(Protocol.DISCOVERY_PORT));
            socket.setSoTimeout(1000);
        } catch (Exception e) {
            Log.w(TAG, "创建 UDP 套接字失败", e);
            running = false;
            return;
        }
        acquireMulticastLock();
        startReceiveThread();
        startBeaconThread();
        startExpireThread();
    }

    public void stop() {
        running = false;
        if (socket != null) {
            try {
                socket.close();
            } catch (Exception ignored) {
            }
            socket = null;
        }
        releaseMulticastLock();
        devices.clear();
    }

    public List<Device> snapshot() {
        synchronized (devices) {
            return new ArrayList<>(devices.values());
        }
    }

    private void acquireMulticastLock() {
        try {
            WifiManager wifi = (WifiManager) context.getSystemService(Context.WIFI_SERVICE);
            if (wifi != null) {
                multicastLock = wifi.createMulticastLock("lanmirror-discovery");
                multicastLock.setReferenceCounted(false);
                multicastLock.acquire();
            }
        } catch (Exception ignored) {
        }
    }

    private void releaseMulticastLock() {
        try {
            if (multicastLock != null && multicastLock.isHeld()) {
                multicastLock.release();
            }
        } catch (Exception ignored) {
        }
        multicastLock = null;
    }

    private void startReceiveThread() {
        new Thread(() -> {
            byte[] buf = new byte[1024];
            while (running) {
                try {
                    DatagramPacket packet = new DatagramPacket(buf, buf.length);
                    socket.receive(packet);
                    String json = new String(packet.getData(), 0, packet.getLength(), "UTF-8");
                    handlePacket(json, packet.getAddress().getHostAddress());
                } catch (SocketTimeoutException ignored) {
                } catch (Exception e) {
                    if (running) {
                        Log.w(TAG, "接收广播异常", e);
                    }
                }
            }
        }, "discovery-rx").start();
    }

    private void handlePacket(String json, String sourceIp) {
        try {
            JSONObject obj = new JSONObject(json);
            String id = obj.optString("id");
            if (id.isEmpty() || id.equals(selfId)) {
                return;
            }
            String name = obj.optString("n", "Android");
            int controlPort = obj.optInt("cp", Protocol.CONTROL_PORT);
            int filePort = obj.optInt("fp", Protocol.FILE_PORT);
            if (controlPort <= 0 || controlPort > 65535) {
                controlPort = Protocol.CONTROL_PORT;
            }
            if (filePort <= 0 || filePort > 65535) {
                filePort = Protocol.FILE_PORT;
            }

            String reported = obj.optString("ip", "").trim();
            // 源地址保证在当前局域网可达，作为首选；对端自报 IP 作为备用
            String primary = Net.isValidIpv4(sourceIp) ? sourceIp
                    : (Net.isValidIpv4(reported) ? reported : sourceIp);
            String alt = (Net.isValidIpv4(reported) && !reported.equals(primary)) ? reported : "";

            boolean changed;
            synchronized (devices) {
                Device existing = devices.get(id);
                changed = existing == null
                        || !existing.ip.equals(primary)
                        || !existing.altIp.equals(alt)
                        || !existing.name.equals(name)
                        || existing.controlPort != controlPort
                        || existing.filePort != filePort;
                devices.put(id, new Device(id, name, primary, alt, controlPort, filePort));
            }
            if (changed) {
                notifyChanged();
            }
        } catch (Exception ignored) {
        }
    }

    private void startBeaconThread() {
        new Thread(() -> {
            while (running) {
                try {
                    JSONObject obj = new JSONObject();
                    obj.put("id", selfId);
                    obj.put("n", selfName);
                    obj.put("ip", Net.localIp(context));
                    obj.put("cp", Protocol.CONTROL_PORT);
                    obj.put("fp", Protocol.FILE_PORT);
                    byte[] data = obj.toString().getBytes("UTF-8");

                    if (socket != null) {
                        socket.send(new DatagramPacket(data, data.length,
                                InetAddress.getByName("255.255.255.255"), Protocol.DISCOVERY_PORT));
                        InetAddress subnet = Net.subnetBroadcast(context);
                        if (subnet != null) {
                            socket.send(new DatagramPacket(data, data.length, subnet, Protocol.DISCOVERY_PORT));
                        }
                    }
                    Thread.sleep(BROADCAST_INTERVAL);
                } catch (InterruptedException e) {
                    return;
                } catch (Exception e) {
                    try {
                        Thread.sleep(BROADCAST_INTERVAL);
                    } catch (InterruptedException ie) {
                        return;
                    }
                }
            }
        }, "discovery-tx").start();
    }

    private void startExpireThread() {
        new Thread(() -> {
            while (running) {
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException e) {
                    return;
                }
                long now = System.currentTimeMillis();
                boolean changed = false;
                synchronized (devices) {
                    java.util.Iterator<Map.Entry<String, Device>> it = devices.entrySet().iterator();
                    while (it.hasNext()) {
                        if (now - it.next().getValue().lastSeen > EXPIRE_AFTER) {
                            it.remove();
                            changed = true;
                        }
                    }
                }
                if (changed) {
                    notifyChanged();
                }
            }
        }, "discovery-expire").start();
    }

    private void notifyChanged() {
        final List<Device> snapshot = snapshot();
        handler.post(() -> {
            Listener l = listener;
            if (l != null) {
                l.onDevicesChanged(snapshot);
            }
        });
    }
}
