package com.lanmirror;

import android.app.Application;

public class App extends Application {

    @Override
    public void onCreate() {
        super.onCreate();
        // 应用进程存活期间常驻监听：控制端口 47831 与文件端口 47832。
        // 这样即使还没开始共享屏幕，对端也能正常连上并收到状态提示。
        ControlServer.start(this);
        FileServer.start(this);
    }
}
