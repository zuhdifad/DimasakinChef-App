package com.fildzah.apk.dimasakinchef;

import android.app.ProgressDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.AsyncTask;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.constraintlayout.helper.widget.MotionEffect;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.android.volley.RequestQueue;
import com.android.volley.Response;
import com.android.volley.VolleyError;
import com.android.volley.toolbox.JsonObjectRequest;
import com.android.volley.toolbox.StringRequest;
import com.android.volley.toolbox.Volley;
import com.daimajia.slider.library.Animations.DescriptionAnimation;
import com.daimajia.slider.library.SliderLayout;
import com.daimajia.slider.library.SliderTypes.BaseSliderView;
import com.daimajia.slider.library.SliderTypes.TextSliderView;
import com.fildzah.apk.dimasakinchef.Adapter.Adaptermenu;
import com.fildzah.apk.dimasakinchef.Model.Menumodel;
import com.fildzah.apk.dimasakinchef.Service.RequestHandler;
import com.fildzah.apk.dimasakinchef.test.SingleAdapter;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class Dashboard extends Fragment {
    public static final String EXTRA_BAHAN = "nama_masakan";
    public static final String EXTRA_NAMA = "nama";
    String EmailHolder;
    Button LogOut;
    private final View.OnClickListener ad1 = new View.OnClickListener() {
        public void onClick(View view) {
            SharedPreferences.Editor edit = Dashboard.this.getActivity().getSharedPreferences("CurrentUser", 0).edit();
            edit.clear();
            edit.commit();
            Dashboard.this.startActivity(new Intent(Dashboard.this.getActivity(), LoginActivity.class));
        }
    };
    ImageView add1;
    ImageView add2;
    ImageView add3;
    int count = 0;
    int harga;
    TextView hargatotal;
    TextView hrg;
    String id;
    String idmenu;
    String item;
    LinearLayout layout;
    ListView listView;
    ImageView logout;
    ArrayList<Menumodel> menumodels;
    TextView nma;
    SharedPreferences sharedpreferences;
    private SliderLayout sliderLayout;
    String sum;
    TextView totalpc;
    String totl;
    String username;

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.activity_dashboard, viewGroup, false);
        this.sliderLayout = (SliderLayout) inflate.findViewById(R.id.slider);
        final String stringExtra = getActivity().getIntent().getStringExtra("nama");
        this.hargatotal = (TextView) inflate.findViewById(R.id.hargasum);
        this.nma = (TextView) inflate.findViewById(R.id.nama);
        this.layout = (LinearLayout) inflate.findViewById(R.id.layoutorder);
        this.totalpc = (TextView) inflate.findViewById(R.id.jmlh);
        this.hrg = (TextView) inflate.findViewById(R.id.harga);
        ImageView imageView = (ImageView) inflate.findViewById(R.id.out);
        this.logout = imageView;
        imageView.setOnClickListener(this.ad1);
        String string = getActivity().getSharedPreferences("CurrentUser", 0).getString("nama", (String) null);
        this.username = string;
        this.nma.setText(string);
        HashMap hashMap = new HashMap();
        hashMap.put("Referensi makanan 1", "https://asset.kompas.com/crops/nyypamW1iUi5p37VrU_VsJq6zyI=/0x0:780x520/750x500/data/photo/2020/10/14/5f85efda3a75f.jpg");
        hashMap.put("Referensi makanan 2", "https://asset-a.grid.id/crop/70x46:630x418/945x630/photo/2021/12/27/sauteed-tempehjpg-20211227111918.jpg");
        hashMap.put("Referensi makanan 3", "https://t-2.tstatic.net/medan/foto/bank/images/resep-sop-bakso-emplung-jagung-enak.jpg");
        hashMap.put("Referensi makanan 4", "https://asset.kompas.com/crops/-MuY3_Cn0uOaZ1hvjmlV-UpjhpQ=/0x0:845x563/750x500/data/photo/2021/03/24/605ace631d3ff.jpg");
        hashMap.put("Referensi makanan 5", "https://img-global.cpcdn.com/recipes/630260a81591df78/751x532cq70/ayam-saus-asam-manis-nanas-foto-resep-utama.jpg");
        for (String str : hashMap.keySet()) {
            TextSliderView textSliderView = new TextSliderView(getActivity());
            textSliderView.description(str).image((String) hashMap.get(str)).setScaleType(BaseSliderView.ScaleType.CenterCrop);
            textSliderView.bundle(new Bundle());
            textSliderView.getBundle().putString("extra", str);
            this.sliderLayout.addSlider(textSliderView);
        }
        this.sliderLayout.setPresetTransformer(SliderLayout.Transformer.Accordion);
        this.sliderLayout.setPresetIndicator(SliderLayout.PresetIndicators.Left_Top);
        this.sliderLayout.setCustomAnimation(new DescriptionAnimation());
        this.sliderLayout.setDuration(4000);
        ListView listView2 = (ListView) inflate.findViewById(R.id.listmenu);
        this.listView = listView2;
        listView2.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                Dashboard.this.layout.setVisibility(0);
                Menumodel menumodel = Dashboard.this.menumodels.get(i);
                Dashboard.this.item = menumodel.getMenu();
                Dashboard.this.idmenu = menumodel.getId();
                Dashboard.this.harga = menumodel.getHarga();
                Log.d(MotionEffect.TAG, "no2 = " + Dashboard.this.harga);
                Dashboard dashboard = Dashboard.this;
                dashboard.hitung(dashboard.harga);
                show();
            }

            private void show() {
                final ArrayList arrayList = new ArrayList();
                AlertDialog.Builder builder = new AlertDialog.Builder(Dashboard.this.getActivity());
                View inflate = Dashboard.this.getActivity().getLayoutInflater().inflate(R.layout.activity_testcheck, (ViewGroup) null);
                builder.setIcon((int) R.drawable.chef);
                SingleAdapter singleAdapter = new SingleAdapter(Dashboard.this.getActivity(), arrayList);
                builder.setNegativeButton((CharSequence) "Masukan Ke Keranjang", (DialogInterface.OnClickListener) new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialogInterface, int i) {
                        AnonymousClass1.this.Addd();
                    }
                });
                builder.setView(inflate);
                final RecyclerView recyclerView = (RecyclerView) inflate.findViewById(R.id.recyclerView);
                recyclerView.setLayoutManager(new LinearLayoutManager(Dashboard.this.getActivity()));
                recyclerView.setAdapter(singleAdapter);
                RequestQueue newRequestQueue = Volley.newRequestQueue(Dashboard.this.getActivity());
                AlertDialog create = builder.create();
                newRequestQueue.add(new JsonObjectRequest(0, "http://192.168.1.16/dimasakin_chef/show/showbahan_makanan.php", (JSONObject) null, new Response.Listener<JSONObject>() {
                    /* JADX WARNING: Code restructure failed: missing block: B:10:0x0036, code lost:
                        if (r2.getString("bahan").equals("bahan dasar") != false) goto L_0x0038;
                     */
                    /* Code decompiled incorrectly, please refer to instructions dump. */
                    public void onResponse(org.json.JSONObject r9) {
                        /*
                            r8 = this;
                            java.lang.String r0 = "id_menu"
                            java.lang.String r1 = "result"
                            org.json.JSONArray r9 = r9.getJSONArray(r1)     // Catch:{ JSONException -> 0x0081 }
                            r1 = 0
                        L_0x0009:
                            int r2 = r9.length()     // Catch:{ JSONException -> 0x0081 }
                            if (r1 >= r2) goto L_0x006c
                            org.json.JSONObject r2 = r9.getJSONObject(r1)     // Catch:{ JSONException -> 0x0081 }
                            com.fildzah.apk.dimasakinchef.Model.Menumodel r3 = new com.fildzah.apk.dimasakinchef.Model.Menumodel     // Catch:{ JSONException -> 0x0081 }
                            r3.<init>()     // Catch:{ JSONException -> 0x0081 }
                            java.lang.String r4 = r2.getString(r0)     // Catch:{ JSONException -> 0x0081 }
                            com.fildzah.apk.dimasakinchef.Dashboard$1 r5 = com.fildzah.apk.dimasakinchef.Dashboard.AnonymousClass1.this     // Catch:{ JSONException -> 0x0081 }
                            com.fildzah.apk.dimasakinchef.Dashboard r5 = com.fildzah.apk.dimasakinchef.Dashboard.this     // Catch:{ JSONException -> 0x0081 }
                            java.lang.String r5 = r5.idmenu     // Catch:{ JSONException -> 0x0081 }
                            boolean r4 = r4.equals(r5)     // Catch:{ JSONException -> 0x0081 }
                            java.lang.String r5 = "bahan dasar"
                            java.lang.String r6 = "bahan"
                            java.lang.String r7 = "nama_bahan"
                            if (r4 != 0) goto L_0x0038
                            java.lang.String r4 = r2.getString(r6)     // Catch:{ JSONException -> 0x0081 }
                            boolean r4 = r4.equals(r5)     // Catch:{ JSONException -> 0x0081 }
                            if (r4 == 0) goto L_0x0046
                        L_0x0038:
                            java.lang.String r4 = r2.getString(r7)     // Catch:{ JSONException -> 0x0081 }
                            r3.setNama_bahan(r4)     // Catch:{ JSONException -> 0x0081 }
                            java.lang.String r4 = r2.getString(r0)     // Catch:{ JSONException -> 0x0081 }
                            r3.setId_menu(r4)     // Catch:{ JSONException -> 0x0081 }
                        L_0x0046:
                            java.lang.String r4 = r2.getString(r0)     // Catch:{ JSONException -> 0x0081 }
                            if (r4 != 0) goto L_0x0064
                            java.lang.String r4 = r2.getString(r6)     // Catch:{ JSONException -> 0x0081 }
                            boolean r4 = r4.equals(r5)     // Catch:{ JSONException -> 0x0081 }
                            if (r4 == 0) goto L_0x0064
                            java.lang.String r4 = r2.getString(r7)     // Catch:{ JSONException -> 0x0081 }
                            r3.setNama_bahan(r4)     // Catch:{ JSONException -> 0x0081 }
                            java.lang.String r2 = r2.getString(r0)     // Catch:{ JSONException -> 0x0081 }
                            r3.setId_menu(r2)     // Catch:{ JSONException -> 0x0081 }
                        L_0x0064:
                            java.util.ArrayList r2 = r0     // Catch:{ JSONException -> 0x0081 }
                            r2.add(r3)     // Catch:{ JSONException -> 0x0081 }
                            int r1 = r1 + 1
                            goto L_0x0009
                        L_0x006c:
                            com.fildzah.apk.dimasakinchef.test.SingleAdapter r9 = new com.fildzah.apk.dimasakinchef.test.SingleAdapter     // Catch:{ JSONException -> 0x0081 }
                            com.fildzah.apk.dimasakinchef.Dashboard$1 r0 = com.fildzah.apk.dimasakinchef.Dashboard.AnonymousClass1.this     // Catch:{ JSONException -> 0x0081 }
                            com.fildzah.apk.dimasakinchef.Dashboard r0 = com.fildzah.apk.dimasakinchef.Dashboard.this     // Catch:{ JSONException -> 0x0081 }
                            androidx.fragment.app.FragmentActivity r0 = r0.getActivity()     // Catch:{ JSONException -> 0x0081 }
                            java.util.ArrayList r1 = r0     // Catch:{ JSONException -> 0x0081 }
                            r9.<init>(r0, r1)     // Catch:{ JSONException -> 0x0081 }
                            androidx.recyclerview.widget.RecyclerView r0 = r2     // Catch:{ JSONException -> 0x0081 }
                            r0.setAdapter(r9)     // Catch:{ JSONException -> 0x0081 }
                            goto L_0x0085
                        L_0x0081:
                            r9 = move-exception
                            r9.printStackTrace()
                        L_0x0085:
                            return
                        */
                        throw new UnsupportedOperationException("Method not decompiled: com.fildzah.apk.dimasakinchef.Dashboard.AnonymousClass1.AnonymousClass2.onResponse(org.json.JSONObject):void");
                    }
                }, new Response.ErrorListener() {
                    public void onErrorResponse(VolleyError volleyError) {
                        volleyError.printStackTrace();
                    }
                }));
                create.setCanceledOnTouchOutside(false);
                create.show();
            }

            /* access modifiers changed from: private */
            public void Addd() {
                new AsyncTask<Void, Void, String>() {
                    ProgressDialog loading;

                    /* access modifiers changed from: protected */
                    public void onPreExecute() {
                        super.onPreExecute();
                        this.loading = ProgressDialog.show(Dashboard.this.getActivity(), "Menambahkan...", "Tunggu...", false, false);
                    }

                    /* access modifiers changed from: protected */
                    public void onPostExecute(String str) {
                        super.onPostExecute(str);
                        this.loading.dismiss();
                        Toast.makeText(Dashboard.this.getActivity(), str, 1).show();
                    }

                    /* access modifiers changed from: protected */
                    public String doInBackground(Void... voidArr) {
                        HashMap hashMap = new HashMap();
                        hashMap.put("nama_masakan", stringExtra);
                        return new RequestHandler().sendPostRequest("http://192.168.1.16/dimasakin_chef/insert/insertdata_menu.php", hashMap);
                    }
                }.execute(new Void[0]);
            }
        });
        this.menumodels = new ArrayList<>();
        showmenu();
        return inflate;
    }

    /* access modifiers changed from: private */
    public void hitung(int i) {
        this.count++;
        int i2 = i + 0 + i;
        Log.d(MotionEffect.TAG, "no = " + i2);
        this.hargatotal.setText("" + i2);
        this.totalpc.setText(" " + this.count);
    }

    private void showmenu() {
        Volley.newRequestQueue(getActivity()).add(new StringRequest(0, "http://192.168.1.16/dimasakin_chef/show/showdata_menu.php", new Response.Listener<String>() {
            public void onResponse(String str) {
                try {
                    JSONArray jSONArray = new JSONObject(str).getJSONArray("result");
                    for (int i = 0; i < jSONArray.length(); i++) {
                        JSONObject jSONObject = jSONArray.getJSONObject(i);
                        Menumodel menumodel = new Menumodel();
                        menumodel.setId(jSONObject.getString("id_menu"));
                        menumodel.setMenu(jSONObject.getString("nama_masakan"));
                        menumodel.setKategori(jSONObject.getString("kategori"));
                        menumodel.setHarga(jSONObject.getInt("harga"));
                        Dashboard.this.menumodels.add(menumodel);
                    }
                    Dashboard.this.listView.setAdapter(new Adaptermenu(Dashboard.this.getActivity(), R.layout.listmenu, Dashboard.this.menumodels));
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
