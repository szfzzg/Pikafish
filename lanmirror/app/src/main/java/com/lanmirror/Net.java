package com.lanmirror;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;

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

    /**
     * 取本机 Wi-Fi/以太网 IPv4。
     * 优先查询系统当前 Wi-Fi/以太网网络的链路地址，避免多网卡时枚举到其它虚拟网卡。
     */
    public static String localIp(Context context) {
        try {
            ConnectivityManager cm = (ConnectivityManager) context.getApplicationContext()
                    .getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm != null) {
                Network[] networks = cm.getAllNetworks();
                if (networks != null) {
                    for (Network network : networks) {
                        NetworkCapabilities caps = cm.getNetworkCapabilities(network);
                        if (caps == null) {
                            continue;
                        }
                        boolean lan = caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
                                || caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET);
                        if (!lan) {
                            continue;
                        }
                        LinkProperties lp = cm.getLinkProperties(network);
                        if (lp == null) {
                            continue;
                        }
                        for (LinkAddress link : lp.getLinkAddresses()) {
                            InetAddress address = link.getAddress();
                            if (address instanceof Inet4Address && !address.isLoopbackAddress()) {
                                String ip = address.getHostAddress();
                                if (isValidIpv4(ip)) {
                                    return ip;
                                }
                            }
                        }
                    }
                }
            }
        } catch (Exception ignored) {
        }
        return localIpByInterface();
    }

    private static String localIpByInterface() {
        try {
            List<NetworkInterface> interfaces = Collections.list(NetworkInterface.getNetworkInterfaces());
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
            return first != 255;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    public static InetAddress subnetBroadcast(Context context) {
        try {
            String ip = localIp(context);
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
