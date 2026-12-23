package com.lanmirror;

import android.media.MediaCodec;
import android.media.MediaCodecInfo;
import android.media.MediaFormat;
import android.media.projection.MediaProjection;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.Surface;

import java.io.IOException;
import java.nio.ByteBuffer;

import android.hardware.display.DisplayManager;
import android.hardware.display.VirtualDisplay;

/**
 * 屏幕采集 + H.264 硬件编码。
 * MediaProjection 把屏幕镜像到一个 Surface，该 Surface 由 MediaCodec 编码器提供。
 */
public class VideoEncoder {

    public interface Callback {
        /** 编码参数就绪（含 SPS/PPS），需要下发给每个观看端。 */
        void onConfig(int width, int height, byte[] sps, byte[] pps);

        /** 一帧编码后的 H.264 数据。 */
        void onFrame(long ptsUs, int flags, byte[] data);
    }

    private static final String TAG = "VideoEncoder";
    private static final String MIME = "video/avc";
    private static final int FRAME_RATE = 30;

    private final MediaProjection projection;
    private final Callback callback;

    private MediaCodec codec;
    private Surface inputSurface;
    private VirtualDisplay virtualDisplay;
    private Thread drainThread;
    private volatile boolean running;
    private final MediaCodec.BufferInfo bufferInfo = new MediaCodec.BufferInfo();
    private int width;
    private int height;

    public VideoEncoder(MediaProjection projection, Callback callback) {
        this.projection = projection;
        this.callback = callback;
    }

    public boolean isRunning() {
        return running;
    }

    public int width() {
        return width;
    }

    public int height() {
        return height;
    }

    public void start(int screenWidth, int screenHeight, int densityDpi) throws IOException {
        width = align(screenWidth);
        height = align(screenHeight);

        MediaFormat format = MediaFormat.createVideoFormat(MIME, width, height);
        format.setInteger(MediaFormat.KEY_COLOR_FORMAT,
                MediaCodecInfo.CodecCapabilities.COLOR_FormatSurface);
        format.setInteger(MediaFormat.KEY_BIT_RATE, bitrateFor(width, height));
        format.setInteger(MediaFormat.KEY_FRAME_RATE, FRAME_RATE);
        format.setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 2);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            format.setInteger(MediaFormat.KEY_BITRATE_MODE,
                    MediaCodecInfo.EncoderCapabilities.BITRATE_MODE_VBR);
        }

        codec = MediaCodec.createEncoderByType(MIME);
        codec.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE);
        inputSurface = codec.createInputSurface();
        codec.start();

        virtualDisplay = projection.createVirtualDisplay(
                "LanMirror",
                width, height, densityDpi,
                DisplayManager.VIRTUAL_DISPLAY_FLAG_AUTO_MIRROR,
                inputSurface, null, null);

        running = true;
        drainThread = new Thread(this::drainLoop, "encode-drain");
        drainThread.start();
        Log.i(TAG, "开始编码 " + width + "x" + height);
    }

    public void requestKeyFrame() {
        MediaCodec c = codec;
        if (c == null || !running) {
            return;
        }
        try {
            Bundle params = new Bundle();
            params.putInt(MediaCodec.PARAMETER_KEY_REQUEST_SYNC_FRAME, 0);
            c.setParameters(params);
        } catch (Exception ignored) {
        }
    }

    public void stop() {
        running = false;
        if (drainThread != null) {
            try {
                drainThread.join(800);
            } catch (InterruptedException ignored) {
            }
            drainThread = null;
        }
        if (virtualDisplay != null) {
            try {
                virtualDisplay.release();
            } catch (Exception ignored) {
            }
            virtualDisplay = null;
        }
        if (codec != null) {
            try {
                codec.stop();
            } catch (Exception ignored) {
            }
            try {
                codec.release();
            } catch (Exception ignored) {
            }
            codec = null;
        }
        if (inputSurface != null) {
            try {
                inputSurface.release();
            } catch (Exception ignored) {
            }
            inputSurface = null;
        }
    }

    private void drainLoop() {
        while (running) {
            try {
                int index = codec.dequeueOutputBuffer(bufferInfo, 10_000);
                if (index == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat format = codec.getOutputFormat();
                    byte[] sps = toBytes(format.getByteBuffer("csd-0"));
                    byte[] pps = toBytes(format.getByteBuffer("csd-1"));
                    callback.onConfig(width, height, sps, pps);
                } else if (index >= 0) {
                    ByteBuffer buffer = codec.getOutputBuffer(index);
                    if (buffer != null && bufferInfo.size > 0) {
                        boolean config = (bufferInfo.flags & MediaCodec.BUFFER_FLAG_CODEC_CONFIG) != 0;
                        if (!config) {
                            buffer.position(bufferInfo.offset);
                            buffer.limit(bufferInfo.offset + bufferInfo.size);
                            byte[] data = new byte[bufferInfo.size];
                            buffer.get(data);
                            callback.onFrame(bufferInfo.presentationTimeUs, bufferInfo.flags, data);
                        }
                    }
                    codec.releaseOutputBuffer(index, false);
                }
            } catch (IllegalStateException e) {
                break;
            } catch (Exception e) {
                if (running) {
                    Log.w(TAG, "编码循环异常", e);
                }
            }
        }
    }

    private static byte[] toBytes(ByteBuffer buffer) {
        if (buffer == null) {
            return null;
        }
        ByteBuffer copy = buffer.duplicate();
        byte[] out = new byte[copy.remaining()];
        copy.get(out);
        return out;
    }

    /** 部分编码器要求宽高为 16 的倍数。 */
    private static int align(int value) {
        return Math.max(16, (value / 16) * 16);
    }

    private static int bitrateFor(int width, int height) {
        long bits = (long) width * height * 5 / 2;
        return (int) Math.min(12_000_000L, Math.max(2_000_000L, bits));
    }
}
