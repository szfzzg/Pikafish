package com.lanmirror;

import android.app.Application;

public class App extends Application {

    @Override
    public void onCreate() {
        super.onCreate();
        ControlServer.start(this);
        FileServer.start(this);
    }
}
