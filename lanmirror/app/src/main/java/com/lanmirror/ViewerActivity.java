package com.lanmirror;

import android.app.Activity;
import android.content.pm.ActivityInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.TextView;

/**
 * 观看/控制端界面：按被控端屏幕方向自动切换横竖屏，全屏显示画面，触摸事件实时回传。
 */
public class ViewerActivity extends Activity implements SurfaceHolder.Callback {

    public static final String EXTRA_HOST = "host";
    public static final String EXTRA_HOST_ALT = "host_alt";
    public static final String EXTRA_PORT = "port";

    private static final int MAX_POINTS = 200;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Runnable reconnectRunnable = this::startClient;

    private SurfaceView surfaceView;
    private View bar;
    private FrameLayout content;
    private TextView tvStatus;
    private TextView tvHint;

    private StreamClient client;
    private Object activeToken;
    private Surface surface;
    private String[] hosts;
    private int port;
    private String selfName;
    private String displayHost;

    private boolean userClosed;
    private boolean hasVideo;
    private int videoWidth;
    private int videoHeight;
    private String pendingError;

    private final float[] points = new float[MAX_POINTS * 2];
    private int pointCount;
    private long gestureStartTime;
    private long lastMoveTime;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        setContentView(R.layout.activity_viewer);

        displayHost = getIntent().getStringExtra(EXTRA_HOST);
        String alt = getIntent().getStringExtra(EXTRA_HOST_ALT);
        port = getIntent().getIntExtra(EXTRA_PORT, Protocol.CONTROL_PORT);
        selfName = Build.MODEL == null ? "Android" : Build.MODEL;

        if (displayHost == null) {
            displayHost = "";
        }
        if (alt != null && !alt.trim().isEmpty() && !alt.equals(displayHost)) {
            hosts = new String[]{displayHost, alt.trim()};
        } else {
            hosts = new String[]{displayHost};
        }

        surfaceView = findViewById(R.id.surface);
        bar = findViewById(R.id.bar);
        content = findViewById(android.R.id.content);
        tvStatus = findViewById(R.id.tv_status);
        tvHint = findViewById(R.id.tv_hint);

        tvStatus.setText("正在连接 " + displayHost + " …");
        tvHint.setText("正在连接 " + displayHost + " …");

        surfaceView.getHolder().addCallback(this);
        surfaceView.setOnTouchListener(this::handleTouch);
        content.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> applyVideoSize());

        findViewById(R.id.btn_back).setOnClickListener(v -> sendKey(Protocol.GLOBAL_BACK));
        findViewById(R.id.btn_home).setOnClickListener(v -> sendKey(Protocol.GLOBAL_HOME));
        findViewById(R.id.btn_recents).setOnClickListener(v -> sendKey(Protocol.GLOBAL_RECENTS));
        findViewById(R.id.btn_close).setOnClickListener(v -> disconnect());

        applyImmersiveMode();
    }

    @Override
    protected void onDestroy() {
        userClosed = true;
        activeToken = null;
        handler.removeCallbacks(reconnectRunnable);
        if (client != null) {
            client.close();
            client = null;
        }
        super.onDestroy();
    }

    private void disconnect() {
        userClosed = true;
        activeToken = null;
        handler.removeCallbacks(reconnectRunnable);
        if (client != null) {
            client.close();
            client = null;
        }
        finish();
    }

    private void applyImmersiveMode() {
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                        | View.SYSTEM_UI_FLAG_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
    }

    // ---------------- Surface 与连接 ----------------

    @Override
    public void surfaceCreated(SurfaceHolder holder) {
        surface = holder.getSurface();
        if (client == null) {
            startClient();
        } else {
            client.setSurface(surface);
        }
    }

    @Override
    public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
        surface = holder.getSurface();
    }

    @Override
    public void surfaceDestroyed(SurfaceHolder holder) {
        surface = null;
        if (client != null) {
            client.setSurface(null);
        }
    }

    private void startClient() {
        if (userClosed || client != null || surface == null || isFinishing() || isDestroyed()) {
            return;
        }
        pendingError = null;
        hasVideo = false;
        tvHint.setVisibility(View.VISIBLE);
        tvHint.setText("正在连接 " + displayHost + " …");
        tvStatus.setText("正在连接 " + displayHost + " …");

        final Object token = new Object();
        activeToken = token;
        StreamClient c = new StreamClient(surface, hosts, port, selfName, new StreamClient.Listener() {
            @Override
            public void onVideoSize(int width, int height) {
                if (activeToken != token) {
                    return;
                }
                videoWidth = width;
                videoHeight = height;
                hasVideo = true;
                pendingError = null;
                tvHint.setVisibility(View.GONE);
                tvStatus.setText(displayHost + " · 已连接");
                applyOrientationForVideo(width, height);
                applyVideoSize();
            }

            @Override
            public void onStatus(String message) {
                if (activeToken != token) {
                    return;
                }
                hasVideo = false;
                tvHint.setVisibility(View.VISIBLE);
                tvHint.setText(message);
                tvStatus.setText(displayHost + " · 已连接");
            }

            @Override
            public void onStats(String text) {
                if (activeToken != token || !hasVideo) {
                    return;
                }
                tvStatus.setText(displayHost + " · " + text);
            }

            @Override
            public void onError(String message) {
                if (activeToken != token) {
                    return;
                }
                pendingError = message;
                tvHint.setVisibility(View.VISIBLE);
                tvHint.setText(message);
                tvStatus.setText("连接异常");
            }

            @Override
            public void onClosed() {
                if (activeToken != token) {
                    return;
                }
                activeToken = null;
                client = null;
                hasVideo = false;
                if (userClosed || isFinishing() || isDestroyed()) {
                    return;
                }
                tvHint.setVisibility(View.VISIBLE);
                String text = pendingError == null ? "连接已断开" : pendingError;
                tvHint.setText(text + "\n正在重连…");
                tvStatus.setText("正在重连…");
                handler.removeCallbacks(reconnectRunnable);
                handler.postDelayed(reconnectRunnable, 2000);
            }
        });
        client = c;
        c.start();
    }

    /** 让观看端方向跟随被控端画面方向：竖屏画面用竖屏，横屏画面用横屏。 */
    private void applyOrientationForVideo(int width, int height) {
        int wanted = (width >= height)
                ? ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
                : ActivityInfo.SCREEN_ORIENTATION_PORTRAIT;
        if (getRequestedOrientation() != wanted) {
            setRequestedOrientation(wanted);
        }
    }

    // ---------------- 触摸回传 ----------------

    private boolean handleTouch(View view, MotionEvent event) {
        int width = view.getWidth();
        int height = view.getHeight();
        if (width == 0 || height == 0) {
            return false;
        }
        float nx = event.getX() / width;
        float ny = event.getY() / height;
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                pointCount = 0;
                append(nx, ny);
                gestureStartTime = event.getEventTime();
                lastMoveTime = gestureStartTime;
                break;
            case MotionEvent.ACTION_MOVE:
                if (event.getEventTime() - lastMoveTime >= 16) {
                    append(nx, ny);
                    lastMoveTime = event.getEventTime();
                }
                break;
            case MotionEvent.ACTION_UP:
                append(nx, ny);
                flushGesture(event.getEventTime());
                break;
            case MotionEvent.ACTION_CANCEL:
                pointCount = 0;
                break;
            default:
                break;
        }
        return true;
    }

    private void append(float x, float y) {
        int index;
        if (pointCount >= MAX_POINTS) {
            index = (MAX_POINTS - 1) * 2;
        } else {
            index = pointCount * 2;
            pointCount++;
        }
        points[index] = x;
        points[index + 1] = y;
    }

    private void flushGesture(long upTime) {
        if (client == null || pointCount == 0) {
            return;
        }
        long duration = Math.max(60, Math.min(upTime - gestureStartTime, 3000));
        float[] copy = new float[pointCount * 2];
        System.arraycopy(points, 0, copy, 0, copy.length);
        client.sendGesture(copy, duration);
        pointCount = 0;
    }

    private void sendKey(int action) {
        if (client == null) {
            return;
        }
        client.sendKey(action);
    }

    /** 按视频宽高比铺满可用区域，保证触摸坐标与实际画面线性对应。 */
    private void applyVideoSize() {
        if (videoWidth <= 0 || videoHeight <= 0) {
            return;
        }
        int availableWidth = content.getWidth();
        int barHeight = bar.getHeight();
        int availableHeight = content.getHeight() - barHeight;
        if (availableWidth <= 0 || availableHeight <= 0) {
            return;
        }
        float scale = Math.min((float) availableWidth / videoWidth,
                (float) availableHeight / videoHeight);
        int width = Math.round(videoWidth * scale);
        int height = Math.round(videoHeight * scale);

        FrameLayout.LayoutParams params =
                (FrameLayout.LayoutParams) surfaceView.getLayoutParams();
        params.width = width;
        params.height = height;
        params.gravity = Gravity.CENTER_HORIZONTAL | Gravity.TOP;
        params.topMargin = barHeight + (availableHeight - height) / 2;
        surfaceView.setLayoutParams(params);
    }
}
