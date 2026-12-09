package com.medreminder.app;

import android.app.Application;
import android.content.Intent;
import android.os.Build;
import android.os.Process;
import android.util.Log;

import java.io.File;
import java.io.FileWriter;
import java.util.Date;

public class MedApp extends Application {
    @Override public void onCreate() {
        super.onCreate();
        if (Build.VERSION.SDK_INT >= 28) {
            try {
                String process = Application.getProcessName();
                if (process != null && process.endsWith(":crash")) return;
            } catch (Throwable ignored) {
            }
        }
        final Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler((thread, throwable) -> {
            String trace = Log.getStackTraceString(throwable);
            try {
                File f = new File(getFilesDir(), "last_crash.txt");
                FileWriter w = new FileWriter(f, false);
                w.write("设备：" + Build.MANUFACTURER + " " + Build.MODEL
                        + "\nAndroid：" + Build.VERSION.RELEASE + "（API " + Build.VERSION.SDK_INT + "）"
                        + "\n时间：" + new Date()
                        + "\n\n" + trace);
                w.close();
            } catch (Throwable ignored) {
            }
            try {
                Intent i = new Intent(this, CrashActivity.class);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK);
                startActivity(i);
                Thread.sleep(600);
            } catch (Throwable ignored) {
            }
            if (previous != null) previous.uncaughtException(thread, throwable);
            else {
                Process.killProcess(Process.myPid());
                System.exit(10);
            }
        });
    }
}
