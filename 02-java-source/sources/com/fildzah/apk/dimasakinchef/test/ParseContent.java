package com.fildzah.apk.dimasakinchef.test;

import android.app.Activity;
import androidx.core.app.NotificationCompat;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class ParseContent {
    private final String KEY_AddressList = "addressList";
    private final String KEY_DATA = "Data";
    private final String KEY_MSG = "message";
    private final String KEY_SUCCESS = NotificationCompat.CATEGORY_STATUS;
    private Activity activity;
    ArrayList<HashMap<String, String>> arraylist;
    private ArrayList<HashMap<String, String>> hashMap;
    SharedPrefrencesHelper preferenceHelper;

    public ParseContent(Activity activity2) {
        this.activity = activity2;
        this.preferenceHelper = new SharedPrefrencesHelper(activity2);
    }

    public boolean isSuccess(String str) {
        try {
            if (new JSONObject(str).optString(NotificationCompat.CATEGORY_STATUS).equals("true")) {
                return true;
            }
            return false;
        } catch (JSONException e) {
            e.printStackTrace();
            return false;
        }
    }

    public String getErrorMessage(String str) {
        try {
            return new JSONObject(str).getString("message");
        } catch (JSONException e) {
            e.printStackTrace();
            return "No data";
        }
    }

    public void saveInfo(String str) {
        this.preferenceHelper.putIsLogin(true);
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (jSONObject.getString(NotificationCompat.CATEGORY_STATUS).equals("true")) {
                JSONArray jSONArray = jSONObject.getJSONArray("data");
                for (int i = 0; i < jSONArray.length(); i++) {
                    JSONObject jSONObject2 = jSONArray.getJSONObject(i);
                    this.preferenceHelper.putName(jSONObject2.getString("nama"));
                    this.preferenceHelper.putHobby(jSONObject2.getString(NotificationCompat.CATEGORY_EMAIL));
                }
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
    }
}
