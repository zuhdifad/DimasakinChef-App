package com.fildzah.apk.dimasakinchef.Adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import com.fildzah.apk.dimasakinchef.Model.Profilemodel;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class AdapterProfile extends ArrayAdapter<Profilemodel> {
    Context context;
    ArrayList<Profilemodel> listdata;
    int resource;

    public AdapterProfile(Context context2, int i, ArrayList<Profilemodel> arrayList) {
        super(context2, i, arrayList);
        this.listdata = arrayList;
        this.context = context2;
        this.resource = i;
    }

    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = ((LayoutInflater) getContext().getSystemService("layout_inflater")).inflate(R.layout.showbahan, (ViewGroup) null, true);
        }
        Profilemodel profilemodel = (Profilemodel) getItem(i);
        ((TextView) view.findViewById(R.id.namauser)).setText(profilemodel.getNama());
        ((TextView) view.findViewById(R.id.nowa)).setText(profilemodel.getNo_telp());
        ((TextView) view.findViewById(R.id.alamat)).setText(profilemodel.getAlamat());
        ((TextView) view.findViewById(R.id.jarak)).setText("Jarak : " + profilemodel.getJarak());
        return view;
    }
}
