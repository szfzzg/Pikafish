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
 * 广播包为 JSON：{"id":"...","n":"设备名","cp":47831,"fp":47832}
 */
public class Discovery {

    private static final String TAG = "Discovery";
    private static final long BROADCAST_INTERVAL = 1500;
    private static final long EXPIRE_AFTER = 8000;

    public static class Device {
        public final String id;
        public final String name;
        public final String ip;
        public final int controlPort;
        public final int filePort;
        public long lastSeen;

        Device(String id, String name, String ip, int controlPort, int filePort) {
            this.id = id;
            this.name = name;
            this.ip = ip;
            this.controlPort = controlPort;
            this.filePort = filePort;
            this.lastSeen = System.currentTimeMillis();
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

    private void handlePacket(String json, String ip) {
        try {
            JSONObject obj = new JSONObject(json);
            String id = obj.optString("id");
            if (id.isEmpty() || id.equals(selfId)) {
                return;
            }
            String name = obj.optString("n", "Android");
            int controlPort = obj.optInt("cp", Protocol.CONTROL_PORT);
            int filePort = obj.optInt("fp", Protocol.FILE_PORT);
            boolean changed;
            synchronized (devices) {
                Device existing = devices.get(id);
                changed = existing == null || !existing.ip.equals(ip) || !existing.name.equals(name);
                devices.put(id, new Device(id, name, ip, controlPort, filePort));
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
                    obj.put("cp", Protocol.CONTROL_PORT);
                    obj.put("fp", Protocol.FILE_PORT);
                    byte[] data = obj.toString().getBytes("UTF-8");

                    if (socket != null) {
                        socket.send(new DatagramPacket(data, data.length,
                                InetAddress.getByName("255.255.255.255"), Protocol.DISCOVERY_PORT));
                        InetAddress subnet = Net.subnetBroadcast();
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
