package com.aqt.trader;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.os.Bundle;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.webkit.JavascriptInterface;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

/**
 * AQT 安卓客户端：WebView 外壳，加载运行在电脑端的手机控制台。
 * 首次启动填写服务器地址（如 http://192.168.1.10:8765）与访问 Token。
 */
public class MainActivity extends Activity {

    private static final String PREFS = "aqt";
    private static final String KEY_URL = "server_url";
    private static final String KEY_TOKEN = "token";

    private View setupView;
    private WebView webView;
    private EditText serverUrl;
    private EditText accessToken;
    private TextView setupError;
    private SharedPreferences prefs;

    @SuppressLint("SetJavaScriptEnabled")
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        prefs = getSharedPreferences(PREFS, MODE_PRIVATE);
        setupView = findViewById(R.id.setupView);
        webView = findViewById(R.id.webView);
        serverUrl = findViewById(R.id.serverUrl);
        accessToken = findViewById(R.id.accessToken);
        setupError = findViewById(R.id.setupError);
        Button connectBtn = findViewById(R.id.connectBtn);

        webView.setBackgroundColor(Color.parseColor("#0b1220"));
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        settings.setUserAgentString(settings.getUserAgentString() + " AQTApp/0.2");

        webView.addJavascriptInterface(new AndroidBridge(), "Android");
        webView.setWebViewClient(new WebViewClient() {
            @Override
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
            }

            @Override
            public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
                if (request.isForMainFrame()) {
                    showSetup("无法连接服务器：" + error.getDescription() + "，请检查地址与网络");
                }
            }
        });

        connectBtn.setOnClickListener(v -> {
            String url = normalizeUrl(serverUrl.getText().toString());
            String token = accessToken.getText().toString().trim();
            if (url.isEmpty()) {
                setupError.setText("请填写服务器地址");
                return;
            }
            if (!url.startsWith("http://") && !url.startsWith("https://")) {
                setupError.setText("地址需以 http:// 或 https:// 开头");
                return;
            }
            prefs.edit().putString(KEY_URL, url).putString(KEY_TOKEN, token).apply();
            hideKeyboard();
            openWeb(url, token);
        });

        String savedUrl = prefs.getString(KEY_URL, "");
        String savedToken = prefs.getString(KEY_TOKEN, "");
        serverUrl.setText(savedUrl);
        accessToken.setText(savedToken);
        if (!savedUrl.isEmpty()) {
            openWeb(savedUrl, savedToken);
        } else {
            showSetup("");
        }
    }

    private void openWeb(String url, String token) {
        setupError.setText("");
        setupView.setVisibility(View.GONE);
        webView.setVisibility(View.VISIBLE);
        String finalUrl = url;
        if (!token.isEmpty()) {
            finalUrl = url + (url.contains("?") ? "&" : "?") + "token="
                    + URLEncoder.encode(token, StandardCharsets.UTF_8);
        }
        webView.loadUrl(finalUrl);
    }

    private void showSetup(String error) {
        webView.setVisibility(View.GONE);
        setupView.setVisibility(View.VISIBLE);
        setupError.setText(error == null ? "" : error);
    }

    private void hideKeyboard() {
        InputMethodManager imm = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
        if (imm != null && getCurrentFocus() != null) {
            imm.hideSoftInputFromWindow(getCurrentFocus().getWindowToken(), 0);
        }
    }

    private static String normalizeUrl(String raw) {
        String s = raw == null ? "" : raw.trim();
        while (s.endsWith("/")) {
            s = s.substring(0, s.length() - 1);
        }
        return s;
    }

    private class AndroidBridge {
        @JavascriptInterface
        public void showSetup() {
            runOnUiThread(() -> {
                String url = prefs.getString(KEY_URL, "");
                String token = prefs.getString(KEY_TOKEN, "");
                serverUrl.setText(url);
                accessToken.setText(token);
                MainActivity.this.showSetup("");
            });
        }
    }

    @Override
    public void onBackPressed() {
        if (webView.getVisibility() == View.VISIBLE && webView.canGoBack()) {
            webView.goBack();
        } else {
            super.onBackPressed();
        }
    }

    @Override
    protected void onDestroy() {
        if (webView != null) {
            webView.destroy();
        }
        super.onDestroy();
    }
}
