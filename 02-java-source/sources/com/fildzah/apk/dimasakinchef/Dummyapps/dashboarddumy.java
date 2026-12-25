package com.fildzah.apk.dimasakinchef.Dummyapps;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.util.Log;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.Fragment;
import com.fildzah.apk.dimasakinchef.Dummyapps.CRUD.DatabaseHelper;
import com.fildzah.apk.dimasakinchef.Dummyapps.CRUD.ListActivity;
import com.fildzah.apk.dimasakinchef.R;
import com.fildzah.apk.dimasakinchef.Service.AppController;
import java.util.ArrayList;

public class dashboarddumy extends Fragment {
    private static final String KEY_NAME = "keyname";
    private static final String SHARED_PREF_NAME = "mysharedpref";
    public static boolean add = true;
    String[] AlertDialogItems = {"Bawang Merah", "Bawang Putih", "Garam", "Gula", "Bumbu Dapur", "Penyedap Rasa", "Cabai"};
    String[] ListViewItems = {"ListView ITEM-1", "ListView ITEM-2", "ListView ITEM-3", "ListView ITEM-4", "ListView ITEM-5", "ListView ITEM-6", "ListView ITEM-7", "ListView ITEM-8", "ListView ITEM-9", "ListView ITEM-10"};
    private final View.OnClickListener ad1 = new View.OnClickListener() {
        public void onClick(View view) {
            SharedPreferences.Editor edit = dashboarddumy.this.getActivity().getSharedPreferences(dashboarddumy.SHARED_PREF_NAME, 0).edit();
            edit.clear();
            edit.commit();
            dashboarddumy.this.startActivity(new Intent(dashboarddumy.this.getActivity(), Logindummy.class));
        }
    };
    AlertDialog.Builder alertdialogbuilder;
    String bahan;
    TextView bayar;
    Button check;
    int count = 0;
    MyCustomAdapter dataAdapter = null;
    DatabaseHelper dbhelp;
    ListView listView;
    ImageView logout;
    ListView lv;
    String menu;
    ArrayList<Modelmenu> myArrayList;
    TextView nama;
    private final View.OnClickListener pesn = new View.OnClickListener() {
        public void onClick(View view) {
            String str = AppController.TAG;
            Log.d(str, "show = " + dashboarddumy.this.shBahan.getText().toString() + dashboarddumy.this.shMenu.getText().toString());
            dashboarddumy.this.startActivity(new Intent(dashboarddumy.this.getActivity(), ListActivity.class));
        }
    };
    TextView shBahan;
    TextView shChef;
    TextView shMenu;
    TextView shStts;
    RelativeLayout show;
    SparseBooleanArray sparseBooleanArray;
    int sum;
    int totalpesan;
    TextView totl;

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.activity_dashboarddumy, viewGroup, false);
        this.listView = (ListView) inflate.findViewById(R.id.listmenu);
        this.totl = (TextView) inflate.findViewById(R.id.jmlh);
        this.bayar = (TextView) inflate.findViewById(R.id.hargasum);
        this.shBahan = (TextView) inflate.findViewById(R.id.bahan);
        this.shMenu = (TextView) inflate.findViewById(R.id.menu);
        this.shStts = (TextView) inflate.findViewById(R.id.stts);
        this.show = (RelativeLayout) inflate.findViewById(R.id.layoutorder);
        this.shChef = (TextView) inflate.findViewById(R.id.chef);
        this.dbhelp = new DatabaseHelper(getActivity());
        ArrayList<Modelmenu> arrayList = new ArrayList<>();
        this.myArrayList = arrayList;
        arrayList.add(new Modelmenu(" Tumis Kangkung", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Oseng Kacang Panjang", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Tempe Orek", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Sayur Tahu", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Perkedel", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Sapo Tahu", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Bihun Goreng", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Capcay", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Bakwan Jagung", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Tempe Mendoan", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Telur Balado", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Terong Balado", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Kentang Balado", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Tongkol Balado", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Ayam Goreng", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Rendang", "Expert Food", 15000));
        this.myArrayList.add(new Modelmenu(" Bebek Goreng", "Expert Food", 15000));
        this.myArrayList.add(new Modelmenu(" Ayam Asam manis", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Pepes Ayam", "Expert Food", 15000));
        this.myArrayList.add(new Modelmenu(" Pepes Tahu", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Sayur Sop", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Sayur Asem", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Sayur Lodeh", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Sayur Bayam", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Sayur Tige", "Easy Food", 5500));
        this.myArrayList.add(new Modelmenu(" Gulai Daging Sapi", "Expert Food", 15000));
        this.myArrayList.add(new Modelmenu(" Soto Ayam", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Soto Daging Santan", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Tongseng Daging Sapi", "Expert Food", 15000));
        this.myArrayList.add(new Modelmenu(" Ayam teriyaki", "Medium Food", 7000));
        this.myArrayList.add(new Modelmenu(" Tongseng Daging Ayam", "Medium Food", 7000));
        this.listView.setAdapter(new ListAdapterdum(getActivity(), this.myArrayList));
        ImageView imageView = (ImageView) inflate.findViewById(R.id.out);
        this.logout = imageView;
        imageView.setOnClickListener(this.ad1);
        Button button = (Button) inflate.findViewById(R.id.checkout);
        this.check = button;
        button.setOnClickListener(this.pesn);
        this.nama = (TextView) inflate.findViewById(R.id.nama);
        String string = getActivity().getSharedPreferences(SHARED_PREF_NAME, 0).getString(KEY_NAME, (String) null);
        if (string != null) {
            this.nama.setText(string);
        }
        this.listView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
                Modelmenu modelmenu = dashboarddumy.this.myArrayList.get(i);
                dashboarddumy.this.totalpesan = modelmenu.getHarga();
                dashboarddumy.this.menu = modelmenu.getMenu();
                dashboarddumy.this.shMenu.setText(dashboarddumy.this.menu);
                AlertDialog.Builder builder = new AlertDialog.Builder(dashboarddumy.this.getActivity());
                View inflate = dashboarddumy.this.getActivity().getLayoutInflater().inflate(R.layout.activity_pilihbahan, (ViewGroup) null);
                dashboarddumy.this.lv = (ListView) inflate.findViewById(R.id.listbahan);
                builder.setView(inflate);
                final AlertDialog create = builder.create();
                displayListView();
                ((Button) inflate.findViewById(R.id.findSelected)).setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        dashboarddumy.this.check.setVisibility(0);
                        dashboarddumy.this.sum += dashboarddumy.this.totalpesan;
                        Log.d(AppController.TAG, "Total Price is:" + dashboarddumy.this.sum);
                        dashboarddumy dashboarddumy = dashboarddumy.this;
                        dashboarddumy.count = dashboarddumy.count + 1;
                        dashboarddumy.this.totl.setText("" + dashboarddumy.this.count);
                        dashboarddumy.this.bayar.setText("" + dashboarddumy.this.sum);
                        StringBuffer stringBuffer = new StringBuffer();
                        ArrayList access$000 = dashboarddumy.this.dataAdapter.countryList;
                        for (int i = 0; i < access$000.size(); i++) {
                            Country country = (Country) access$000.get(i);
                            if (country.isSelected()) {
                                stringBuffer.append("\n" + country.getName());
                                dashboarddumy.this.bahan = stringBuffer.toString();
                                dashboarddumy.this.shBahan.setText(dashboarddumy.this.bahan);
                            }
                        }
                        dashboarddumy.this.dbhelp.insertData(dashboarddumy.this.shMenu.getText().toString(), dashboarddumy.this.shBahan.getText().toString(), dashboarddumy.this.shStts.getText().toString(), dashboarddumy.this.shChef.getText().toString(), dashboarddumy.this.totalpesan);
                        Log.d(AppController.TAG, "no = " + dashboarddumy.this.bahan);
                        create.dismiss();
                    }
                });
                create.setCanceledOnTouchOutside(false);
                create.show();
            }

            private void displayListView() {
                ArrayList arrayList = new ArrayList();
                arrayList.add(new Country(" Bawang Merah", false));
                arrayList.add(new Country(" Bawang Putih", false));
                arrayList.add(new Country(" Cabai Merah", false));
                arrayList.add(new Country(" Bumbu Dapur", false));
                arrayList.add(new Country(" Bumbu Penyedap", false));
                arrayList.add(new Country(" Kangkung", false));
                arrayList.add(new Country(" Kentang", false));
                arrayList.add(new Country(" Wortel", false));
                arrayList.add(new Country(" Buncis", false));
                arrayList.add(new Country(" Kacang Panjang", false));
                arrayList.add(new Country(" Kembang Kol", false));
                arrayList.add(new Country(" Bayam", false));
                arrayList.add(new Country(" Toge", false));
                arrayList.add(new Country(" Brokoli", false));
                arrayList.add(new Country(" Jagung", false));
                arrayList.add(new Country(" Bihun", false));
                arrayList.add(new Country(" Tepung", false));
                arrayList.add(new Country(" Tongkol", false));
                arrayList.add(new Country(" Tempe", false));
                arrayList.add(new Country(" Telur", false));
                arrayList.add(new Country(" Tahu", false));
                arrayList.add(new Country(" Ayam", false));
                arrayList.add(new Country(" Daging Sapi", false));
                arrayList.add(new Country(" Bebek", false));
                dashboarddumy dashboarddumy = dashboarddumy.this;
                dashboarddumy dashboarddumy2 = dashboarddumy.this;
                dashboarddumy.dataAdapter = new MyCustomAdapter(dashboarddumy2.getActivity(), R.layout.listbahan, arrayList);
                dashboarddumy.this.lv.setAdapter(dashboarddumy.this.dataAdapter);
            }
        });
        return inflate;
    }

    private class MyCustomAdapter extends ArrayAdapter<Country> {
        /* access modifiers changed from: private */
        public ArrayList<Country> countryList;

        public MyCustomAdapter(Context context, int i, ArrayList<Country> arrayList) {
            super(context, i, arrayList);
            ArrayList<Country> arrayList2 = new ArrayList<>();
            this.countryList = arrayList2;
            arrayList2.addAll(arrayList);
        }

        private class ViewHolder {
            TextView code;
            CheckBox name;

            private ViewHolder() {
            }
        }

        public View getView(int i, View view, ViewGroup viewGroup) {
            ViewHolder viewHolder;
            if (view == null) {
                view = ((LayoutInflater) dashboarddumy.this.getActivity().getSystemService("layout_inflater")).inflate(R.layout.list, (ViewGroup) null);
                viewHolder = new ViewHolder();
                viewHolder.code = (TextView) view.findViewById(R.id.code);
                viewHolder.name = (CheckBox) view.findViewById(R.id.checkBox1);
                view.setTag(viewHolder);
                viewHolder.name.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View view) {
                        CheckBox checkBox = (CheckBox) view;
                        ((Country) checkBox.getTag()).setSelected(checkBox.isChecked());
                    }
                });
            } else {
                viewHolder = (ViewHolder) view.getTag();
            }
            Country country = this.countryList.get(i);
            viewHolder.name.setText(country.getName());
            viewHolder.name.setChecked(country.isSelected());
            viewHolder.name.setTag(country);
            return view;
        }
    }
}
