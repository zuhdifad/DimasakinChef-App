package com.fildzah.apk.dimasakinchef.Adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import com.fildzah.apk.dimasakinchef.Model.Menumodel;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class Adaptermenu extends ArrayAdapter<Menumodel> {
    Context context;
    ArrayList<Menumodel> listdata;
    int resource;

    public Adaptermenu(Context context2, int i, ArrayList<Menumodel> arrayList) {
        super(context2, i, arrayList);
        this.listdata = arrayList;
        this.context = context2;
        this.resource = i;
    }

    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) getContext().getSystemService("layout_inflater")).inflate(R.layout.listmenu, (ViewGroup) null, true);
        }
        Menumodel menumodel = (Menumodel) getItem(i);
        TextView textView = (TextView) view.findViewById(R.id.kategori);
        TextView textView2 = (TextView) view.findViewById(R.id.harga);
        ((TextView) view.findViewById(R.id.menu)).setText(menumodel.getMenu());
        ((TextView) view.findViewById(R.id.no)).setText(menumodel.getId());
        textView.setText(menumodel.getKategori());
        if (menumodel.getKategori().equals("Easy Food")) {
            textView.setTextColor(-16776961);
        }
        if (menumodel.getKategori().equals("Medium Food")) {
            textView.setTextColor(-65281);
        }
        if (menumodel.getKategori().equals("Expert Food")) {
            textView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        }
        textView2.setText("Rp." + menumodel.getHarga());
        return view;
    }
}
