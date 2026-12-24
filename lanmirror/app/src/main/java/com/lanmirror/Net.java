package com.lanmirror;

import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/** 网络工具：取本机局域网 IP、计算子网广播地址。 */
public final class Net {

    private Net() {
    }

    public static String localIp() {
        try {
            List<NetworkInterface> interfaces = Collections.list(NetworkInterface.getNetworkInterfaces());
            // 第一轮只看真实局域网网卡，第二轮再兜底
            for (int pass = 0; pass < 2; pass++) {
                for (NetworkInterface ni : interfaces) {
                    if (!ni.isUp() || ni.isLoopback()) {
                        continue;
                    }
                    String name = ni.getName() == null ? "" : ni.getName().toLowerCase(Locale.ROOT);
                    boolean preferred = name.startsWith("wlan") || name.startsWith("ap")
                            || name.startsWith("eth") || name.startsWith("wifi");
                    if (pass == 0 && !preferred) {
                        continue;
                    }
                    for (InetAddress addr : Collections.list(ni.getInetAddresses())) {
                        if (addr instanceof Inet4Address && !addr.isLoopbackAddress()) {
                            return addr.getHostAddress();
                        }
                    }
                }
            }
        } catch (Exception ignored) {
        }
        return "0.0.0.0";
    }

    /** 由本机 IP 推算出 /24 子网广播地址，部分路由器会丢弃 255.255.255.255。 */
    public static InetAddress subnetBroadcast() {
        try {
            String ip = localIp();
            if (ip.startsWith("0.")) {
                return InetAddress.getByName("255.255.255.255");
            }
            int lastDot = ip.lastIndexOf('.');
            return InetAddress.getByName(ip.substring(0, lastDot) + ".255");
        } catch (Exception e) {
            try {
                return InetAddress.getByName("255.255.255.255");
            } catch (Exception ignored) {
                return null;
            }
        }
    }
}
