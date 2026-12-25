package com.fildzah.apk.dimasakinchef.Adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import com.fildzah.apk.dimasakinchef.Model.Modeldata;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class AdapterList extends ArrayAdapter<Modeldata> {
    Context context;
    ArrayList<Modeldata> listdata;
    int resource;

    public AdapterList(Context context2, int i, ArrayList<Modeldata> arrayList) {
        super(context2, i, arrayList);
        this.listdata = arrayList;
        this.context = context2;
        this.resource = i;
    }

    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) getContext().getSystemService("layout_inflater")).inflate(R.layout.listdata, (ViewGroup) null, true);
        }
        Modeldata modeldata = (Modeldata) getItem(i);
        ((TextView) view.findViewById(R.id.nama)).setText(modeldata.getNama());
        ((TextView) view.findViewById(R.id.email)).setText(modeldata.getEmail());
        ((TextView) view.findViewById(R.id.no)).setText(modeldata.getNo());
        return view;
    }
}
