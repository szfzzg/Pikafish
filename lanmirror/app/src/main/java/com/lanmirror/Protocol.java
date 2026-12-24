package com.lanmirror;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;

/**
 * 局域网协议常量与数据包封装。
 *
 * 控制通道（TCP 47831）：观看端连上被控端后，被控端推送 H.264 视频帧与状态，
 * 观看端回传手势与按键；一条连接双向复用。
 * 文件通道（TCP 47832）：一次连接传一个文件。
 */
public final class Protocol {

    public static final int DISCOVERY_PORT = 47830;
    public static final int CONTROL_PORT = 47831;
    public static final int FILE_PORT = 47832;

    public static final int MAGIC = 0x4C4D4952; // "LMIR"
    public static final int VERSION = 1;

    /** 被控端 -> 观看端：编码参数（含 SPS/PPS）。 */
    public static final byte H2C_CONFIG = 1;
    /** 被控端 -> 观看端：一帧 H.264 数据。 */
    public static final byte H2C_FRAME = 2;
    /** 被控端 -> 观看端：状态提示（例如对方尚未开始共享屏幕）。 */
    public static final byte H2C_STATUS = 3;
    /** 观看端 -> 被控端：握手。 */
    public static final byte C2H_HELLO = 10;
    /** 观看端 -> 被控端：一次完整手势（按下-移动-抬起）。 */
    public static final byte C2H_GESTURE = 11;
    /** 观看端 -> 被控端：全局按键（返回/主页/多任务）。 */
    public static final byte C2H_KEY = 12;
    /** 观看端 -> 被控端：请求立即发送一个关键帧（解码器重建后使用）。 */
    public static final byte C2H_REQUEST_KEY = 13;

    // 与 AccessibilityService.GLOBAL_ACTION_* 取值一致
    public static final int GLOBAL_BACK = 1;
    public static final int GLOBAL_HOME = 2;
    public static final int GLOBAL_RECENTS = 3;

    private Protocol() {
    }

    public static byte[] configPacket(int width, int height, byte[] csd0, byte[] csd1) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            DataOutputStream out = new DataOutputStream(bos);
            out.writeByte(H2C_CONFIG);
            out.writeInt(width);
            out.writeInt(height);
            int count = (csd0 == null ? 0 : 1) + (csd1 == null ? 0 : 1);
            out.writeInt(count);
            if (csd0 != null) {
                out.writeInt(csd0.length);
                out.write(csd0);
            }
            if (csd1 != null) {
                out.writeInt(csd1.length);
                out.write(csd1);
            }
            out.flush();
            return bos.toByteArray();
        } catch (IOException e) {
            return new byte[0];
        }
    }

    public static byte[] framePacket(long ptsUs, int flags, byte[] data) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream(data.length + 24);
            DataOutputStream out = new DataOutputStream(bos);
            out.writeByte(H2C_FRAME);
            out.writeLong(ptsUs);
            out.writeInt(flags);
            out.writeInt(data.length);
            out.write(data);
            out.flush();
            return bos.toByteArray();
        } catch (IOException e) {
            return new byte[0];
        }
    }

    public static byte[] statusPacket(String message) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            DataOutputStream out = new DataOutputStream(bos);
            out.writeByte(H2C_STATUS);
            out.writeUTF(message == null ? "" : message);
            out.flush();
            return bos.toByteArray();
        } catch (IOException e) {
            return new byte[0];
        }
    }

    public static byte[] helloPacket(String name) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            DataOutputStream out = new DataOutputStream(bos);
            out.writeByte(C2H_HELLO);
            out.writeInt(MAGIC);
            out.writeInt(VERSION);
            out.writeUTF(name == null ? "" : name);
            out.flush();
            return bos.toByteArray();
        } catch (IOException e) {
            return new byte[0];
        }
    }

    /**
     * @param xy 归一化坐标，[x0,y0,x1,y1,...]，取值范围 0~1
     */
    public static byte[] gesturePacket(float[] xy, long durationMs) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream(xy.length * 4 + 16);
            DataOutputStream out = new DataOutputStream(bos);
            out.writeByte(C2H_GESTURE);
            out.writeInt(xy.length / 2);
            out.writeLong(durationMs);
            for (float v : xy) {
                out.writeFloat(v);
            }
            out.flush();
            return bos.toByteArray();
        } catch (IOException e) {
            return new byte[0];
        }
    }

    public static byte[] keyPacket(int action) {
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            DataOutputStream out = new DataOutputStream(bos);
            out.writeByte(C2H_KEY);
            out.writeInt(action);
            out.flush();
            return bos.toByteArray();
        } catch (IOException e) {
            return new byte[0];
        }
    }

    public static byte[] requestKeyPacket() {
        return new byte[]{C2H_REQUEST_KEY};
    }
}
