package com.fildzah.apk.dimasakinchef;

import android.app.ProgressDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.location.Location;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.constraintlayout.helper.widget.MotionEffect;
import androidx.core.app.NotificationCompat;
import com.android.volley.Response;
import com.android.volley.VolleyError;
import com.android.volley.toolbox.StringRequest;
import com.android.volley.toolbox.Volley;
import com.fildzah.apk.dimasakinchef.Adapter.AdapterProfile;
import com.fildzah.apk.dimasakinchef.Chef.GetLocation;
import com.fildzah.apk.dimasakinchef.Model.Profilemodel;
import com.fildzah.apk.dimasakinchef.Service.RequestHandler;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class Showchef extends AppCompatActivity {
    String a;
    String bahan;
    String judul;
    ListView listView;
    /* access modifiers changed from: private */
    public EditText message;
    String nma;
    ArrayList<Profilemodel> profilemodels;
    LinearLayout send;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_showchef);
        this.listView = (ListView) findViewById(R.id.listchef);
        this.profilemodels = new ArrayList<>();
        showchef();
        this.message = (EditText) findViewById(R.id.editText1);
        this.send = (LinearLayout) findViewById(R.id.message);
        this.a = getIntent().getStringExtra("data1");
        this.bahan = getIntent().getStringExtra("nama_masakan");
        this.nma = getIntent().getStringExtra("nama");
        this.listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                Showchef.this.postpesenan();
                Showchef showchef = Showchef.this;
                showchef.judul = "Haloo saya   *  " + Showchef.this.nma + "  *  dari DimasakinChef ingin dimasakin ~ " + Showchef.this.bahan + " ~  berikut bahan yang saya punya = ";
                Showchef.this.message.getText().toString();
                if (Showchef.this.appInstall()) {
                    Intent intent = new Intent("android.intent.action.VIEW");
                    intent.setData(Uri.parse("https://api.whatsapp.com/send?phone=+6288211741940&text=" + Showchef.this.judul + " " + Showchef.this.a));
                    Showchef.this.startActivity(intent);
                    return;
                }
                Toast.makeText(Showchef.this, "app not install", 0).show();
            }
        });
    }

    public static double round(double d, int i) {
        if (i >= 0) {
            double pow = (double) ((long) Math.pow(10.0d, (double) i));
            return ((double) Math.round(d * pow)) / pow;
        }
        throw new IllegalArgumentException();
    }

    /* access modifiers changed from: private */
    public Double getDistance(Double d, Double d2, Double d3, Double d4) {
        Double valueOf = Double.valueOf(3.14159265358979d);
        Double valueOf2 = Double.valueOf(6371000.0d);
        Double valueOf3 = Double.valueOf(d.doubleValue() * (valueOf.doubleValue() / 180.0d));
        Double valueOf4 = Double.valueOf(d3.doubleValue() * (valueOf.doubleValue() / 180.0d));
        Double valueOf5 = Double.valueOf((d3.doubleValue() - d.doubleValue()) * (valueOf.doubleValue() / 180.0d));
        Double valueOf6 = Double.valueOf((d4.doubleValue() - d2.doubleValue()) * (valueOf.doubleValue() / 180.0d));
        Double valueOf7 = Double.valueOf((Math.sin(valueOf5.doubleValue() / 2.0d) * Math.sin(valueOf5.doubleValue() / 2.0d)) + (Math.cos(valueOf3.doubleValue()) * Math.cos(valueOf4.doubleValue()) * Math.sin(valueOf6.doubleValue() / 2.0d) * Math.sin(valueOf6.doubleValue() / 2.0d)));
        return Double.valueOf(valueOf2.doubleValue() * Double.valueOf(Math.atan2(Math.sqrt(valueOf7.doubleValue()), Math.sqrt(1.0d - valueOf7.doubleValue())) * 2.0d).doubleValue());
    }

    /* access modifiers changed from: private */
    public void postpesenan() {
        new AsyncTask<Void, Void, String>() {
            ProgressDialog loading;

            /* access modifiers changed from: protected */
            public void onPreExecute() {
                super.onPreExecute();
            }

            /* access modifiers changed from: protected */
            public void onPostExecute(String str) {
                super.onPostExecute(str);
                Toast.makeText(Showchef.this, str, 1).show();
            }

            /* access modifiers changed from: protected */
            public String doInBackground(Void... voidArr) {
                HashMap hashMap = new HashMap();
                hashMap.put("nama_masakan", Showchef.this.bahan);
                hashMap.put("bahan_makanan", Showchef.this.a);
                hashMap.put("nama_customer", Showchef.this.nma);
                hashMap.put(NotificationCompat.CATEGORY_STATUS, "Waiting");
                return new RequestHandler().sendPostRequest("http://172.16.8.197/dimasakin_chef/insert/pesanan.php", hashMap);
            }
        }.execute(new Void[0]);
    }

    /* access modifiers changed from: private */
    public boolean appInstall() {
        try {
            getPackageManager().getPackageInfo("com.whatsapp", 1);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    private void showchef() {
        Volley.newRequestQueue(this).add(new StringRequest(0, "http://172.16.8.197/dimasakin_chef/show/showdata_chef.php", new Response.Listener<String>() {
            public void onResponse(String str) {
                try {
                    JSONArray jSONArray = new JSONObject(str).getJSONArray("result");
                    for (int i = 0; i < jSONArray.length(); i++) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i);
                        Profilemodel profilemodel = new Profilemodel();
                        profilemodel.setNama(jSONObject.getString("nama"));
                        profilemodel.setNo_telp(jSONObject.getString("no_telp"));
                        profilemodel.setAlamat(jSONObject.getString("alamat"));
                        profilemodel.setLatitude(jSONObject.getString("latitude"));
                        profilemodel.setLongitude(jSONObject.getString("longitude"));
                        profilemodel.setJarak(jSONObject.getString("jarak"));
                        String latitude = profilemodel.getLatitude();
                        String longitude = profilemodel.getLongitude();
                        Log.d(MotionEffect.TAG, "no = " + latitude);
                        Location location = new GetLocation(Showchef.this.getApplicationContext()).getLocation();
                        if (location != null) {
                            double latitude2 = location.getLatitude();
                            double longitude2 = location.getLongitude();
                            double doubleValue = Double.valueOf(latitude).doubleValue();
                            double doubleValue2 = Double.valueOf(longitude).doubleValue();
                            Log.d(MotionEffect.TAG, "gps = " + latitude2 + ", " + longitude2);
                            double doubleValue3 = Showchef.this.getDistance(Double.valueOf(doubleValue), Double.valueOf(doubleValue2), Double.valueOf(latitude2), Double.valueOf(longitude2)).doubleValue();
                            Showchef.round(doubleValue3, 2);
                            double round = Showchef.round(doubleValue3, 2) / ((double) 1000);
                            profilemodel.setJarak(Showchef.round(round, 2) + " KM");
                        }
                        Showchef.this.profilemodels.add(profilemodel);
                    }
                    Showchef showchef = Showchef.this;
                    Showchef.this.listView.setAdapter(new AdapterProfile(showchef, R.layout.showbahan, showchef.profilemodels));
                } catch (JSONException e) {
                    e.printStackTrace();
                }
            }
        }, new Response.ErrorListener() {
            public void onErrorResponse(VolleyError volleyError) {
            }
        }));
    }
}
