package com.fildzah.apk.dimasakinchef.Adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import com.fildzah.apk.dimasakinchef.Model.Modelpesanan;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class Adapterpesanan extends ArrayAdapter<Modelpesanan> {
    Context context;
    ArrayList<Modelpesanan> listdata;
    int resource;

    public Adapterpesanan(Context context2, int i, ArrayList<Modelpesanan> arrayList) {
        super(context2, i, arrayList);
        this.listdata = arrayList;
        this.context = context2;
        this.resource = i;
    }

    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) getContext().getSystemService("layout_inflater")).inflate(R.layout.ordermasuk, (ViewGroup) null, true);
        }
        Modelpesanan modelpesanan = (Modelpesanan) getItem(i);
        ((TextView) view.findViewById(R.id.namacus)).setText(modelpesanan.getNama_customer());
        ((TextView) view.findViewById(R.id.namamasakan)).setText(modelpesanan.getNama_masakan());
        ((TextView) view.findViewById(R.id.nmabahan)).setText(modelpesanan.getBahan_makanan());
        return view;
    }
}
