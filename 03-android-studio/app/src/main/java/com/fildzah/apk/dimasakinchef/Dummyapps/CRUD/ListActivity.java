package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.recyclerview.widget.DefaultItemAnimator;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.fildzah.apk.dimasakinchef.R;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class ListActivity extends AppCompatActivity {
    private static final String KEY_NAME = "keyname";
    private static final String SHARED_PREF_NAME = "mysharedpref";
    /* access modifiers changed from: private */
    public static final String TAG = "com.fildzah.apk.dimasakinchef.Dummyapps.CRUD.ListActivity";
    int a;
    RecyclerView.Adapter adapter;
    String bahan;
    String currentDate;
    DatabaseHelper dbhelp;
    Databasepesan dbpesan;
    int i;
    int j;
    String judul;
    List<modelpesan> lists = new ArrayList();
    String menu;
    ArrayList<modelpesan> modelpesans;
    String name;
    String nma;
    int no;
    RecyclerView recyclerView;
    TextView total;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_list);
        this.dbhelp = new DatabaseHelper(this);
        this.dbpesan = new Databasepesan(this);
        this.recyclerView = (RecyclerView) findViewById(R.id.recylerList);
        this.total = (TextView) findViewById(R.id.totalhrga);
        this.currentDate = DateFormat.getDateInstance(0).format(Calendar.getInstance().getTime());
        this.recyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.recyclerView.setItemAnimator(new DefaultItemAnimator());
        this.name = getSharedPreferences(SHARED_PREF_NAME, 0).getString(KEY_NAME, (String) null);
    }

    /* access modifiers changed from: protected */
    public void onResume() {
        super.onResume();
        this.lists = this.dbhelp.getAll();
        ListAdapter listAdapter = new ListAdapter(this, this.lists);
        this.adapter = listAdapter;
        this.recyclerView.setAdapter(listAdapter);
    }

    public class ListAdapter extends RecyclerView.Adapter<ListHolder> {
        Context context;
        List<modelpesan> list;

        public ListAdapter(Context context2, List<modelpesan> list2) {
            this.context = context2;
            this.list = list2;
        }

        public ListHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
            return new ListHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.list_row, viewGroup, false));
        }

        public void onBindViewHolder(ListHolder listHolder, int i) {
            final modelpesan modelpesan = this.list.get(i);
            listHolder.nama.setText(modelpesan.getMenu());
            listHolder.bahan.setText(modelpesan.getBahan());
            listHolder.update.setText(modelpesan.getStatus());
            listHolder.delete.setText("Rp." + modelpesan.getTotal());
            ListActivity.this.a = 0;
            ListActivity.this.i = 0;
            while (ListActivity.this.i < this.list.size()) {
                ListActivity.this.a += this.list.get(ListActivity.this.i).getTotal();
                ListActivity.this.i++;
            }
            ListActivity.this.total.setText("Rp." + ListActivity.this.a);
            ListActivity.this.bahan = "";
            for (int i2 = 0; i2 < this.list.size(); i2++) {
                ListActivity.this.bahan = modelpesan.getBahan();
            }
            ListActivity.this.menu = "";
            for (int i3 = 0; i3 < this.list.size(); i3++) {
                StringBuilder sb = new StringBuilder();
                ListActivity listActivity = ListActivity.this;
                sb.append(listActivity.menu);
                sb.append(this.list.get(i3).getMenu());
                listActivity.menu = sb.toString();
            }
            ListActivity.this.no = i + 1;
            Log.d(ListActivity.TAG, "totl3 = " + ListActivity.this.no);
            ListActivity.this.nma = "" + this.list.size();
            ((Button) ListActivity.this.findViewById(R.id.pesan)).setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    String access$000 = ListActivity.TAG;
                    StringBuilder sb = new StringBuilder();
                    sb.append("total2 = ");
                    ListActivity listActivity = ListActivity.this;
                    int i = listActivity.no;
                    listActivity.no = i - 1;
                    sb.append(i);
                    Log.d(access$000, sb.toString());
                    ListActivity.this.dbpesan.insertData(ListActivity.this.menu, ListActivity.this.bahan, modelpesan.getStatus(), ListActivity.this.nma, ListActivity.this.a, ListActivity.this.currentDate);
                    ListActivity listActivity2 = ListActivity.this;
                    listActivity2.judul = "Haloo saya   " + ListActivity.this.name + "\n\nDari DimasakinChef ingin dimasakin\n\n" + ListActivity.this.no + " menu : " + ListActivity.this.menu + "\n\nBerikut bahan yang saya punya : \n" + ListActivity.this.bahan;
                    if (appInstall()) {
                        Intent intent = new Intent("android.intent.action.VIEW");
                        intent.setData(Uri.parse("https://api.whatsapp.com/send?phone=+6289654615801&text=" + ListActivity.this.judul + " "));
                        ListActivity.this.startActivity(intent);
                        return;
                    }
                    Toast.makeText(ListActivity.this, "app not install", 0).show();
                }

                private boolean appInstall() {
                    try {
                        ListActivity.this.getPackageManager().getPackageInfo("com.whatsapp", 1);
                        return true;
                    } catch (PackageManager.NameNotFoundException unused) {
                        return false;
                    }
                }
            });
            listHolder.update.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    Intent intent = new Intent(ListActivity.this, UpdateActivity.class);
                    intent.putExtra("ID", modelpesan.getId());
                    ListActivity.this.startActivity(intent);
                }
            });
        }

        public int getItemCount() {
            return this.list.size();
        }

        public class ListHolder extends RecyclerView.ViewHolder {
            TextView bahan;
            TextView delete;
            TextView nama;
            TextView update;

            public ListHolder(View view) {
                super(view);
                this.nama = (TextView) view.findViewById(R.id.txtNama);
                this.bahan = (TextView) view.findViewById(R.id.txtAlamat);
                this.update = (TextView) view.findViewById(R.id.btnUpdate);
                this.delete = (TextView) view.findViewById(R.id.btnDelete);
            }
        }
    }
}
