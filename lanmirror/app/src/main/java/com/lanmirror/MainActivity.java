package com.lanmirror;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.OpenableColumns;
import android.provider.Settings;
import android.text.InputType;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * 主界面：开启/停止屏幕共享、查看附近设备、发起观看控制或文件发送。
 */
public class MainActivity extends Activity {

    private static final int REQ_CAPTURE = 100;
    private static final int REQ_PICK_FILE = 101;
    private static final int REQ_NOTIFICATIONS = 102;
    private static final int REQ_STORAGE = 103;

    private final List<Discovery.Device> devices = new ArrayList<>();
    private Discovery discovery;
    private DeviceAdapter adapter;

    private TextView tvShareState;
    private TextView tvShareDesc;
    private TextView tvAccessState;
    private TextView tvEmpty;
    private TextView tvTip;

    private String selfName;
    private Discovery.Device fileTarget;

    private AlertDialog progressDialog;
    private ProgressBar progressBar;
    private TextView progressText;

    private final Runnable stateListener = this::refreshShareState;
    private final ControlServer.Listener serverListener = count -> refreshShareState();

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        tvShareState = findViewById(R.id.tv_share_state);
        tvShareDesc = findViewById(R.id.tv_share_desc);
        tvAccessState = findViewById(R.id.tv_access_state);
        tvEmpty = findViewById(R.id.tv_empty);
        tvTip = findViewById(R.id.tv_tip);

        selfName = buildSelfName();
        ((TextView) findViewById(R.id.tv_local)).setText(
                "本机：" + selfName + "\nIP：" + Net.localIp(this)
                        + " · 控制端口 " + Protocol.CONTROL_PORT);

        discovery = new Discovery(this, selfName);
        discovery.setListener(list -> {
            devices.clear();
            devices.addAll(list);
            adapter.notifyDataSetChanged();
            tvEmpty.setVisibility(devices.isEmpty() ? View.VISIBLE : View.GONE);
        });

        adapter = new DeviceAdapter();
        ListView listView = findViewById(R.id.list_devices);
        listView.setAdapter(adapter);
        listView.setOnItemClickListener((parent, view, position, id) -> {
            if (position >= 0 && position < devices.size()) {
                showDeviceMenu(devices.get(position));
            }
        });

        findViewById(R.id.btn_share).setOnClickListener(v -> startShare());
        findViewById(R.id.btn_stop).setOnClickListener(v -> {
            ShareService.stopCapture(this);
            tvShareState.setText("正在停止…");
        });
        findViewById(R.id.btn_access).setOnClickListener(v -> openAccessibilitySettings());
        findViewById(R.id.btn_manual).setOnClickListener(v -> showManualDialog());

        tvTip.setText("接收的文件保存在「下载/LanMirror」。\n提示：两台手机需连接同一 Wi-Fi（路由器不能开启 AP 隔离）。");

        FileServer.listener = new FileServer.Listener() {
            @Override
            public void onReceiveStart(String name, long size) {
                toast("正在接收：" + name + "（"
                        + (size > 0 ? formatSize(size) : "大小未知") + "）");
            }

            @Override
            public void onReceiveProgress(String name, int percent) {
            }

            @Override
            public void onReceiveDone(String name, String location) {
                toast("已接收：" + name + "\n保存到 " + location);
            }

            @Override
            public void onReceiveError(String message) {
                toast(message);
            }
        };

        requestRuntimePermissions();
    }

    @Override
    protected void onStart() {
        super.onStart();
        discovery.start();
        ShareService.addStateListener(stateListener);
        ControlServer.addListener(serverListener);
        refreshShareState();
    }

    @Override
    protected void onStop() {
        ShareService.removeStateListener(stateListener);
        ControlServer.removeListener(serverListener);
        super.onStop();
    }

    @Override
    protected void onDestroy() {
        discovery.stop();
        FileServer.listener = null;
        super.onDestroy();
    }

    @Override
    protected void onResume() {
        super.onResume();
        refreshAccessibilityState();
        refreshShareState();
    }

    private void requestRuntimePermissions() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU
                && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS)
                != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, REQ_NOTIFICATIONS);
        }
        if (Build.VERSION.SDK_INT <= Build.VERSION_CODES.P
                && checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE)
                != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.WRITE_EXTERNAL_STORAGE}, REQ_STORAGE);
        }
    }

    private String buildSelfName() {
        String model = Build.MODEL == null ? "Android" : Build.MODEL;
        try {
            String id = Settings.Secure.getString(getContentResolver(), Settings.Secure.ANDROID_ID);
            if (id != null && id.length() >= 4) {
                model += "-" + id.substring(id.length() - 4);
            }
        } catch (Exception ignored) {
        }
        return model;
    }

    // ---------------- 屏幕共享 ----------------

    private void startShare() {
        MediaProjectionManager manager =
                (MediaProjectionManager) getSystemService(MEDIA_PROJECTION_SERVICE);
        if (manager == null) {
            toast("当前设备不支持屏幕采集");
            return;
        }
        startActivityForResult(manager.createScreenCaptureIntent(), REQ_CAPTURE);
    }

    private void refreshShareState() {
        ControlServer server = ControlServer.get();
        int count = server == null ? 0 : server.clientCount();
        if (ShareService.running) {
            tvShareState.setText(count > 0 ? "共享中 · " + count + " 台已连接" : "等待连接");
            tvShareState.setTextColor(Color.parseColor("#12B886"));
            tvShareDesc.setText("本机屏幕正在共享中。对端手机在列表中点击本机即可观看；"
                    + "若本机已开启无障碍服务，对端还能直接操作本机。");
        } else if (count > 0) {
            tvShareState.setText("有设备已连接");
            tvShareState.setTextColor(Color.parseColor("#FF9F1A"));
            tvShareDesc.setText("有 " + count + " 台设备已连上本机，但本机尚未开始共享屏幕。"
                    + "点击「开始共享」后对方即可看到画面。");
        } else {
            tvShareState.setText("未开启");
            tvShareState.setTextColor(Color.parseColor("#77809A"));
            tvShareDesc.setText("开启后，另一台手机可实时看到并操作这块屏幕。");
        }
        if (ShareService.lastError != null) {
            tvShareDesc.setText(ShareService.lastError);
            ShareService.lastError = null;
        }
        if (server != null && server.bindError() != null) {
            tvShareDesc.setText(server.bindError());
        }
    }

    // ---------------- 无障碍 ----------------

    private boolean isAccessibilityEnabled() {
        if (RemoteAccessibilityService.isReady()) {
            return true;
        }
        try {
            String services = Settings.Secure.getString(getContentResolver(),
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            return services != null && services.contains(getPackageName())
                    && services.contains("RemoteAccessibilityService");
        } catch (Exception e) {
            return false;
        }
    }

    private void refreshAccessibilityState() {
        boolean enabled = isAccessibilityEnabled();
        tvAccessState.setText(enabled ? "已开启" : "未授权");
        tvAccessState.setTextColor(enabled
                ? Color.parseColor("#12B886") : Color.parseColor("#77809A"));
        TextView button = findViewById(R.id.btn_access);
        button.setText(enabled ? "无障碍服务已开启（点击查看）" : "去开启无障碍服务");
    }

    private void openAccessibilitySettings() {
        try {
            startActivity(new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS));
            toast("请在「已安装的服务 / 已下载的服务」中找到\n「互控投屏 · 远程控制」并开启");
        } catch (Exception e) {
            toast("无法打开无障碍设置：" + e.getMessage());
        }
    }

    // ---------------- 设备操作 ----------------

    /** 自绘操作面板，避免部分系统（MIUI/鸿蒙等）对系统 AlertDialog 列表项的样式兼容问题。 */
    private void showDeviceMenu(Discovery.Device device) {
        View view = getLayoutInflater().inflate(R.layout.dialog_device, null);
        TextView tvTitle = view.findViewById(R.id.tv_title);
        TextView tvAddr = view.findViewById(R.id.tv_addr);
        TextView btnView = view.findViewById(R.id.btn_view);
        TextView btnSend = view.findViewById(R.id.btn_send);
        TextView btnCancel = view.findViewById(R.id.btn_cancel);

        tvTitle.setText(device.name);
        StringBuilder address = new StringBuilder("设备地址：").append(device.ip);
        if (device.altIp != null && !device.altIp.isEmpty() && !device.altIp.equals(device.ip)) {
            address.append("\n备用地址：").append(device.altIp);
        }
        tvAddr.setText(address.toString());

        final AlertDialog dialog = new AlertDialog.Builder(this).setView(view).create();
        dialog.show();
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            int width = (int) (getResources().getDisplayMetrics().widthPixels * 0.86f);
            dialog.getWindow().setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
        btnView.setOnClickListener(v -> {
            dialog.dismiss();
            openViewer(device.ip, device.altIp);
        });
        btnSend.setOnClickListener(v -> {
            dialog.dismiss();
            fileTarget = device;
            pickFile();
        });
        btnCancel.setOnClickListener(v -> dialog.dismiss());
    }

    /** 依次尝试传入的候选地址（去重、忽略空值）。 */
    private void openViewer(String... candidates) {
        String primary = null;
        String alt = null;
        for (String candidate : candidates) {
            if (candidate == null) {
                continue;
            }
            String host = candidate.trim();
            if (host.isEmpty()) {
                continue;
            }
            if (primary == null) {
                primary = host;
            } else if (!host.equals(primary) && alt == null) {
                alt = host;
            }
        }
        if (primary == null) {
            toast("请输入 IP 地址");
            return;
        }
        Intent intent = new Intent(this, ViewerActivity.class);
        intent.putExtra(ViewerActivity.EXTRA_HOST, primary);
        if (alt != null) {
            intent.putExtra(ViewerActivity.EXTRA_HOST_ALT, alt);
        }
        intent.putExtra(ViewerActivity.EXTRA_PORT, Protocol.CONTROL_PORT);
        startActivity(intent);
    }

    private void showManualDialog() {
        EditText input = new EditText(this);
        input.setHint("例如 192.168.1.23");
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        int pad = (int) (getResources().getDisplayMetrics().density * 20);
        LinearLayout box = new LinearLayout(this);
        box.setPadding(pad, pad / 2, pad, 0);
        box.addView(input);

        new AlertDialog.Builder(this)
                .setTitle("手动连接")
                .setMessage("输入被控端手机上显示的 IP 地址")
                .setView(box)
                .setPositiveButton("连接", (dialog, which) -> {
                    String host = input.getText().toString().trim();
                    if (host.isEmpty()) {
                        toast("请输入 IP 地址");
                        return;
                    }
                    openViewer(host);
                })
                .setNegativeButton("取消", null)
                .show();
    }

    // ---------------- 文件发送 ----------------

    private void pickFile() {
        Intent intent = new Intent(Intent.ACTION_GET_CONTENT);
        intent.setType("*/*");
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        startActivityForResult(Intent.createChooser(intent, "选择要发送的文件"), REQ_PICK_FILE);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_CAPTURE) {
            if (resultCode == RESULT_OK && data != null) {
                ShareService.startCapture(this, resultCode, data);
                toast("已开始共享，请让对端手机在列表中点击本机");
            } else {
                toast("已取消屏幕共享");
            }
        } else if (requestCode == REQ_PICK_FILE) {
            if (resultCode == RESULT_OK && data != null && data.getData() != null && fileTarget != null) {
                sendFile(data.getData(), fileTarget);
            }
        }
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_STORAGE && grantResults.length > 0
                && grantResults[0] != PackageManager.PERMISSION_GRANTED) {
            toast("未授予存储权限，接收的文件将保存到应用私有目录");
        }
    }

    private void sendFile(Uri uri, Discovery.Device target) {
        String name = queryName(uri);
        long size = querySize(uri);
        showProgress("正在连接 " + target.name + " …");
        FileClient.send(this, uri, name, size, target.candidateIps(), target.filePort,
                new FileClient.Listener() {
                    @Override
                    public void onProgress(int percent) {
                        updateProgress(percent);
                    }

                    @Override
                    public void onDone(String fileName) {
                        dismissProgress();
                        toast("已发送：" + fileName);
                    }

                    @Override
                    public void onError(String message) {
                        dismissProgress();
                        toast("发送失败：" + message);
                    }
                });
    }

    private String queryName(Uri uri) {
        String name = "file";
        try (Cursor cursor = getContentResolver().query(uri, null, null, null, null)) {
            if (cursor != null && cursor.moveToFirst()) {
                int index = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (index >= 0) {
                    String value = cursor.getString(index);
                    if (value != null && !value.isEmpty()) {
                        name = value;
                    }
                }
            }
        } catch (Exception ignored) {
        }
        return name;
    }

    private long querySize(Uri uri) {
        try (Cursor cursor = getContentResolver().query(uri, null, null, null, null)) {
            if (cursor != null && cursor.moveToFirst()) {
                int index = cursor.getColumnIndex(OpenableColumns.SIZE);
                if (index >= 0) {
                    return cursor.getLong(index);
                }
            }
        } catch (Exception ignored) {
        }
        return 0;
    }

    private void showProgress(String title) {
        int pad = (int) (getResources().getDisplayMetrics().density * 20);
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad / 2, pad, 0);

        progressText = new TextView(this);
        progressText.setText(title);
        progressText.setTextSize(13f);
        box.addView(progressText);

        progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progressBar.setMax(100);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.topMargin = pad / 2;
        box.addView(progressBar, params);

        progressDialog = new AlertDialog.Builder(this)
                .setTitle("发送文件")
                .setView(box)
                .setCancelable(false)
                .setNegativeButton("隐藏", null)
                .create();
        progressDialog.show();
    }

    private void updateProgress(int percent) {
        if (progressBar != null) {
            progressBar.setProgress(percent);
        }
        if (progressText != null) {
            progressText.setText(percent + "%");
        }
    }

    private void dismissProgress() {
        if (progressDialog != null) {
            progressDialog.dismiss();
            progressDialog = null;
        }
        progressBar = null;
        progressText = null;
    }

    private String formatSize(long bytes) {
        if (bytes >= 1024L * 1024 * 1024) {
            return String.format(Locale.US, "%.2f GB", bytes / 1024.0 / 1024 / 1024);
        }
        if (bytes >= 1024 * 1024) {
            return String.format(Locale.US, "%.1f MB", bytes / 1024.0 / 1024);
        }
        if (bytes >= 1024) {
            return String.format(Locale.US, "%.1f KB", bytes / 1024.0);
        }
        return bytes + " B";
    }

    private void toast(String message) {
        Toast.makeText(this, message, Toast.LENGTH_SHORT).show();
    }

    private class DeviceAdapter extends BaseAdapter {
        @Override
        public int getCount() {
            return devices.size();
        }

        @Override
        public Object getItem(int position) {
            return devices.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            if (convertView == null) {
                convertView = getLayoutInflater().inflate(R.layout.item_device, parent, false);
            }
            Discovery.Device device = devices.get(position);
            ((TextView) convertView.findViewById(R.id.tv_name)).setText(device.name);
            String sub = device.ip + " · 控制端口 " + device.controlPort;
            if (device.altIp != null && !device.altIp.isEmpty() && !device.altIp.equals(device.ip)) {
                sub += " · 备用 " + device.altIp;
            }
            ((TextView) convertView.findViewById(R.id.tv_ip)).setText(sub);
            return convertView;
        }
    }
}
