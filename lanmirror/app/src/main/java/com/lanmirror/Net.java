package com.lanmirror;

import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/** 网络工具：取本机局域网 IP、判断 IPv4 合法性、计算子网广播地址。 */
public final class Net {

    private Net() {
    }

    /** 按 Wi-Fi/热点/以太网优先的顺序取本机局域网 IPv4，界面顶部显示的就是它。 */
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
                            String ip = addr.getHostAddress();
                            if (isValidIpv4(ip)) {
                                return ip;
                            }
                        }
                    }
                }
            }
        } catch (Exception ignored) {
        }
        return "0.0.0.0";
    }

    public static boolean isValidIpv4(String ip) {
        if (ip == null) {
            return false;
        }
        String value = ip.trim();
        String[] parts = value.split("\\.");
        if (parts.length != 4) {
            return false;
        }
        try {
            int first = -1;
            for (int i = 0; i < 4; i++) {
                if (parts[i].isEmpty() || parts[i].length() > 3) {
                    return false;
                }
                int n = Integer.parseInt(parts[i]);
                if (n < 0 || n > 255) {
                    return false;
                }
                if (i == 0) {
                    first = n;
                }
            }
            if (first == 0 || first == 127 || first >= 224) {
                return false;
            }
            return !(first == 255);
        } catch (NumberFormatException e) {
            return false;
        }
    }

    /** 由本机 IP 推算出 /24 子网广播地址，部分路由器会丢弃 255.255.255.255。 */
    public static InetAddress subnetBroadcast() {
        try {
            String ip = localIp();
            if (!isValidIpv4(ip)) {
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
