package com.fildzah.apk.dimasakinchef.Dummyapps;

import android.app.Activity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class ListAdapterdum extends BaseAdapter {
    private LayoutInflater inflater;
    private ArrayList<Modelmenu> myList;
    private Activity parentActivity;

    public long getItemId(int i) {
        return (long) i;
    }

    public ListAdapterdum(Activity activity, ArrayList<Modelmenu> arrayList) {
        this.parentActivity = activity;
        this.myList = arrayList;
        this.inflater = (LayoutInflater) activity.getSystemService("layout_inflater");
    }

    public int getCount() {
        return this.myList.size();
    }

    public Object getItem(int i) {
        return this.myList.get(i);
    }

    public View getView(int i, View view, ViewGroup viewGroup) {
        if (view == null) {
            view = this.inflater.inflate(R.layout.mylist, (ViewGroup) null);
        }
        TextView textView = (TextView) view.findViewById(R.id.subtitle);
        Modelmenu modelmenu = this.myList.get(i);
        ((TextView) view.findViewById(R.id.harga)).setText("Rp. " + String.valueOf(modelmenu.getHarga()));
        ((TextView) view.findViewById(R.id.title)).setText(modelmenu.getMenu());
        textView.setText(modelmenu.getKategori());
        textView.setText(modelmenu.getKategori());
        if (modelmenu.getKategori().equals("Easy Food")) {
            textView.setTextColor(-16776961);
        }
        if (modelmenu.getKategori().equals("Medium Food")) {
            textView.setTextColor(-65281);
        }
        if (modelmenu.getKategori().equals("Expert Food")) {
            textView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        }
        return view;
    }
}
