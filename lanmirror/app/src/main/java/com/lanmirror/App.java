package com.lanmirror;

import android.app.Application;

public class App extends Application {

    @Override
    public void onCreate() {
        super.onCreate();
        // 文件接收服务在进程存活期间常驻，保证后台也能收到文件
        FileServer.start(this);
    }
}
