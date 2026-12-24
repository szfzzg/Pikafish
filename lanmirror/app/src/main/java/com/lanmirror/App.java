package com.lanmirror;

import android.app.Application;

public class App extends Application {

    @Override
    public void onCreate() {
        super.onCreate();
        // 应用进程存活期间常驻监听：控制端口 47831 与文件端口 47832。
        ControlServer.start(this);
        FileServer.start(this);
    }
}
