package com.lanmirror;

import android.accessibilityservice.AccessibilityService;
import android.accessibilityservice.GestureDescription;
import android.content.Intent;
import android.graphics.Path;
import android.graphics.Point;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;

/**
 * 无障碍服务：接收远端下发的点击/滑动/按键，并注入到本机系统。
 * 需要在系统设置中手动开启（免 root 的唯一通用方案）。
 */
public class RemoteAccessibilityService extends AccessibilityService {

    private static final String TAG = "RemoteAccess";
    private static volatile RemoteAccessibilityService instance;

    public static boolean isReady() {
        return instance != null;
    }

    @Override
    protected void onServiceConnected() {
        super.onServiceConnected();
        instance = this;
        Log.i(TAG, "无障碍服务已连接");
    }

    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        // 不需要读取界面内容
    }

    @Override
    public void onInterrupt() {
    }

    @Override
    public boolean onUnbind(Intent intent) {
        instance = null;
        return super.onUnbind(intent);
    }

    @Override
    public void onDestroy() {
        instance = null;
        super.onDestroy();
    }

    /** 执行返回 / 主页 / 多任务。 */
    public static void injectGlobalAction(int action) {
        RemoteAccessibilityService service = instance;
        if (service == null) {
            return;
        }
        try {
            service.performGlobalAction(action);
        } catch (Exception e) {
            Log.w(TAG, "全局按键注入失败", e);
        }
    }

    /**
     * 执行一次手势。
     *
     * @param xy         归一化坐标 [x0,y0,x1,y1,...]，0~1
     * @param durationMs 手势持续时间
     */
    public static void injectGesture(float[] xy, long durationMs) {
        RemoteAccessibilityService service = instance;
        if (service == null || xy == null || xy.length < 2) {
            return;
        }
        try {
            Point screen = service.realSize();
            Path path = new Path();
            path.moveTo(clamp(xy[0]) * screen.x, clamp(xy[1]) * screen.y);
            for (int i = 2; i + 1 < xy.length; i += 2) {
                path.lineTo(clamp(xy[i]) * screen.x, clamp(xy[i + 1]) * screen.y);
            }
            long duration = Math.max(60, Math.min(durationMs, 3000));
            GestureDescription.StrokeDescription stroke =
                    new GestureDescription.StrokeDescription(path, 0, duration);
            GestureDescription gesture = new GestureDescription.Builder()
                    .addStroke(stroke)
                    .build();
            service.dispatchGesture(gesture, null, null);
        } catch (Exception e) {
            Log.w(TAG, "手势注入失败", e);
        }
    }

    private static float clamp(float value) {
        return Math.max(0f, Math.min(0.999f, value));
    }

    private Point realSize() {
        Point point = new Point();
        try {
            WindowManager wm = (WindowManager) getSystemService(WINDOW_SERVICE);
            Display display = wm.getDefaultDisplay();
            display.getRealSize(point);
        } catch (Exception e) {
            DisplayMetrics metrics = getResources().getDisplayMetrics();
            point.x = metrics.widthPixels;
            point.y = metrics.heightPixels;
        }
        return point;
    }
}
