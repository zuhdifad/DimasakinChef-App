package com.fildzah.apk.dimasakinchef.Adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckBox;
import android.widget.TextView;
import com.fildzah.apk.dimasakinchef.Model.Menumodel;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class Adapterbahan extends ArrayAdapter<Menumodel> {
    Context context;
    ArrayList<Menumodel> listdata;
    int resource;

    public Adapterbahan(Context context2, int i, ArrayList<Menumodel> arrayList) {
        super(context2, i, arrayList);
        this.listdata = arrayList;
        this.context = context2;
        this.resource = i;
    }

    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) getContext().getSystemService("layout_inflater")).inflate(R.layout.listbahan, (ViewGroup) null, true);
        }
        Menumodel menumodel = (Menumodel) getItem(i);
        TextView textView = (TextView) view.findViewById(R.id.idbahan);
        CheckBox checkBox = (CheckBox) view.findViewById(R.id.chbContent);
        ((TextView) view.findViewById(R.id.namabahan)).setText(menumodel.getNama_bahan());
        ((TextView) view.findViewById(R.id.idmenu)).setText(menumodel.getId_menu());
        return view;
    }
}
