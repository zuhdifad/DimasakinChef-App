package com.fildzah.apk.dimasakinchef.Chef;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.constraintlayout.helper.widget.MotionEffect;
import com.android.volley.Response;
import com.android.volley.VolleyError;
import com.android.volley.toolbox.StringRequest;
import com.android.volley.toolbox.Volley;
import com.daimajia.slider.library.SliderLayout;
import com.fildzah.apk.dimasakinchef.Adapter.Adapterpesanan;
import com.fildzah.apk.dimasakinchef.LoginActivity;
import com.fildzah.apk.dimasakinchef.Model.Menumodel;
import com.fildzah.apk.dimasakinchef.Model.Modelpesanan;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class Dashboardchef extends AppCompatActivity {
    public static final String EXTRA_BAHAN = "nama_masakan";
    public static final String EXTRA_NAMA = "nama";
    String EmailHolder;
    TextView EmailShow;
    Button LogOut;
    ImageView add1;
    ImageView add2;
    ImageView add3;
    String id;
    String idmenu;
    String item;
    ListView listView;
    ImageView logout;
    ArrayList<Menumodel> menumodels;
    ArrayList<Modelpesanan> modelpesanans;
    TextView nma;
    String role;
    SharedPreferences sharedpreferences;
    private SliderLayout sliderLayout;
    String username;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_dashboardchef);
        Intent intent = getIntent();
        intent.getStringExtra("nama");
        intent.getStringExtra("role");
        this.listView = (ListView) findViewById(R.id.listpesanan);
        this.modelpesanans = new ArrayList<>();
        this.nma = (TextView) findViewById(R.id.nama);
        String string = getSharedPreferences("CurrentUser", 0).getString("nama", (String) null);
        this.username = string;
        this.nma.setText(string);
        this.role = getSharedPreferences("CurrentChef", 0).getString("role", "Chef");
        showpesanan();
        ImageView imageView = (ImageView) findViewById(R.id.out);
        this.logout = imageView;
        imageView.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                SharedPreferences sharedPreferences = Dashboardchef.this.getSharedPreferences("CurrentUser", 0);
                SharedPreferences sharedPreferences2 = Dashboardchef.this.getSharedPreferences("CurrentChef", 0);
                SharedPreferences.Editor edit = sharedPreferences.edit();
                SharedPreferences.Editor edit2 = sharedPreferences2.edit();
                edit.clear();
                edit2.clear();
                edit.commit();
                edit2.commit();
                Dashboardchef.this.startActivity(new Intent(Dashboardchef.this, LoginActivity.class));
            }
        });
    }

    private void showpesanan() {
        Volley.newRequestQueue(this).add(new StringRequest(0, "http://172.16.8.197/dimasakin_chef/show/showpesanan.php", new Response.Listener<String>() {
            public void onResponse(String str) {
                try {
                    JSONArray jSONArray = new JSONObject(str).getJSONArray("result");
                    for (int i = 0; i < jSONArray.length(); i++) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i);
                        Modelpesanan modelpesanan = new Modelpesanan();
                        modelpesanan.setBahan_makanan(jSONObject.getString("bahan_makanan"));
                        modelpesanan.setNama_customer(jSONObject.getString("nama_customer"));
                        modelpesanan.setNama_masakan(jSONObject.getString("nama_masakan"));
                        Dashboardchef.this.modelpesanans.add(modelpesanan);
                        Log.d(MotionEffect.TAG, "no = " + jSONObject.getString("bahan_makanan"));
                    }
                    Dashboardchef dashboardchef = Dashboardchef.this;
                    Dashboardchef.this.listView.setAdapter(new Adapterpesanan(dashboardchef, R.layout.listmenu, dashboardchef.modelpesanans));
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
