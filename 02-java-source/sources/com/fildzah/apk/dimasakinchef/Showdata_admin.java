package com.fildzah.apk.dimasakinchef;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.ListView;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.NotificationCompat;
import com.android.volley.Response;
import com.android.volley.VolleyError;
import com.android.volley.toolbox.StringRequest;
import com.android.volley.toolbox.Volley;
import com.fildzah.apk.dimasakinchef.Adapter.AdapterList;
import com.fildzah.apk.dimasakinchef.Model.Modeldata;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class Showdata_admin extends AppCompatActivity {
    FloatingActionButton fab;
    ListView listView;
    ArrayList<Modeldata> modeldata;
    TextView textView;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.content_main);
        this.listView = (ListView) findViewById(R.id.listview);
        this.modeldata = new ArrayList<>();
        FloatingActionButton floatingActionButton = (FloatingActionButton) findViewById(R.id.fab_add);
        this.fab = floatingActionButton;
        floatingActionButton.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                Showdata_admin.this.startActivity(new Intent(Showdata_admin.this, Adddata.class));
            }
        });
        this.textView = (TextView) findViewById(R.id.showbahan);
        String stringExtra = getIntent().getStringExtra("data1");
        this.textView.setText(stringExtra);
        Log.d("Tag", "bahan = " + stringExtra);
        getshow();
    }

    private void getshow() {
        Volley.newRequestQueue(this).add(new StringRequest(0, "http://192.168.1.14/dimasakin_chef/showadmin.php", new Response.Listener<String>() {
            public void onResponse(String str) {
                try {
                    JSONArray jSONArray = new JSONObject(str).getJSONArray("result");
                    for (int i = 0; i < jSONArray.length(); i++) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i);
                        Modeldata modeldata = new Modeldata();
                        modeldata.setNama(jSONObject.getString("nama"));
                        modeldata.setEmail(jSONObject.getString(NotificationCompat.CATEGORY_EMAIL));
                        modeldata.setNo(jSONObject.getString("no_telp"));
                        Showdata_admin.this.modeldata.add(modeldata);
                    }
                    Showdata_admin.this.listView.setAdapter(new AdapterList(Showdata_admin.this.getApplicationContext(), R.layout.listdata, Showdata_admin.this.modeldata));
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
