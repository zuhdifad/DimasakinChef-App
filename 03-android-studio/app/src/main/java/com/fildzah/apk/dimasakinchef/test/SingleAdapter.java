package com.fildzah.apk.dimasakinchef.test;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.fildzah.apk.dimasakinchef.Model.Menumodel;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;

public class SingleAdapter extends RecyclerView.Adapter<SingleViewHolder> {
    private Context context;
    private ArrayList<Menumodel> employees;

    public SingleAdapter(Context context2, ArrayList<Menumodel> arrayList) {
        this.context = context2;
        this.employees = arrayList;
    }

    public void setEmployees(ArrayList<Menumodel> arrayList) {
        new ArrayList();
        this.employees = arrayList;
        notifyDataSetChanged();
    }

    public SingleViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new SingleViewHolder(LayoutInflater.from(this.context).inflate(R.layout.listbahan, viewGroup, false));
    }

    public void onBindViewHolder(SingleViewHolder singleViewHolder, int i) {
        singleViewHolder.bind(this.employees.get(i));
    }

    public int getItemCount() {
        return this.employees.size();
    }

    class SingleViewHolder extends RecyclerView.ViewHolder {
        private TextView bahan;
        private TextView idmenu;
        /* access modifiers changed from: private */
        public ImageView imageView;
        private TextView textView;

        SingleViewHolder(View view) {
            super(view);
            this.textView = (TextView) view.findViewById(R.id.textView);
            this.idmenu = (TextView) view.findViewById(R.id.id);
            this.bahan = (TextView) view.findViewById(R.id.bahan);
            this.imageView = (ImageView) view.findViewById(R.id.imageView);
        }

        /* access modifiers changed from: package-private */
        public void bind(final Menumodel menumodel) {
            this.imageView.setVisibility(menumodel.isCheckbox() ? 0 : 8);
            this.textView.setText(menumodel.getNama_bahan());
            this.idmenu.setText(menumodel.getId_menu());
            this.bahan.setText(menumodel.getBahan());
            this.itemView.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    Menumodel menumodel = menumodel;
                    menumodel.setCheckbox(!menumodel.isCheckbox());
                    SingleViewHolder.this.imageView.setVisibility(menumodel.isCheckbox() ? 0 : 8);
                }
            });
        }
    }

    public ArrayList<Menumodel> getAll() {
        return this.employees;
    }

    public ArrayList<Menumodel> getSelected() {
        ArrayList<Menumodel> arrayList = new ArrayList<>();
        for (int i = 0; i < this.employees.size(); i++) {
            if (this.employees.get(i).isCheckbox()) {
                arrayList.add(this.employees.get(i));
            }
        }
        return arrayList;
    }
}
