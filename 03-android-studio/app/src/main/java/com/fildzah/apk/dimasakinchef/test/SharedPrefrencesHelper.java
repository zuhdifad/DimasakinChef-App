package com.fildzah.apk.dimasakinchef.test;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.core.app.NotificationCompat;

public class SharedPrefrencesHelper {
    private final String HOBBY = NotificationCompat.CATEGORY_EMAIL;
    private final String INTRO = "intro";
    private final String NAME = "nama";
    private SharedPreferences app_prefs;
    private Context context;

    public SharedPrefrencesHelper(Context context2) {
        this.app_prefs = context2.getSharedPreferences("shared", 0);
        this.context = context2;
    }

    public void putIsLogin(boolean z) {
        SharedPreferences.Editor edit = this.app_prefs.edit();
        edit.putBoolean("intro", z);
        edit.commit();
    }

    public boolean getIsLogin() {
        return this.app_prefs.getBoolean("intro", false);
    }

    public void putName(String str) {
        SharedPreferences.Editor edit = this.app_prefs.edit();
        edit.putString("nama", str);
        edit.commit();
    }

    public String getName() {
        return this.app_prefs.getString("nama", "");
    }

    public void putHobby(String str) {
        SharedPreferences.Editor edit = this.app_prefs.edit();
        edit.putString(NotificationCompat.CATEGORY_EMAIL, str);
        edit.commit();
    }

    public String getHobby() {
        return this.app_prefs.getString(NotificationCompat.CATEGORY_EMAIL, "");
    }
}
