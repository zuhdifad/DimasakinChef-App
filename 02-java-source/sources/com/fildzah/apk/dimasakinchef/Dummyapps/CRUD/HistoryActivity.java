package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.DefaultItemAnimator;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.fildzah.apk.dimasakinchef.Dummyapps.fragmentdumy;
import com.fildzah.apk.dimasakinchef.R;
import java.util.ArrayList;
import java.util.List;

public class HistoryActivity extends Fragment {
    RecyclerView.Adapter adapter;
    String bahan;
    Databasepesan dbhelp;
    List<modelorder> list = new ArrayList();
    String menu;
    String qty;
    RecyclerView recyclerView;
    String stts;
    String totl;

    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.activity_history, viewGroup, false);
        this.dbhelp = new Databasepesan(getActivity());
        RecyclerView recyclerView2 = (RecyclerView) inflate.findViewById(R.id.recylerList);
        this.recyclerView = recyclerView2;
        recyclerView2.setLayoutManager(new LinearLayoutManager(getActivity()));
        this.recyclerView.setItemAnimator(new DefaultItemAnimator());
        return inflate;
    }

    public void onResume() {
        super.onResume();
        this.list = this.dbhelp.getAll();
        ListAdapter listAdapter = new ListAdapter(getActivity(), this.list);
        this.adapter = listAdapter;
        this.recyclerView.setAdapter(listAdapter);
    }

    public class ListAdapter extends RecyclerView.Adapter<ListHolder> {
        Context context;
        List<modelorder> list;

        public ListAdapter(Context context2, List<modelorder> list2) {
            this.context = context2;
            this.list = list2;
        }

        public ListHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
            return new ListHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.ordermasuk, viewGroup, false));
        }

        public void onBindViewHolder(ListHolder listHolder, int i) {
            final modelorder modelorder = this.list.get(i);
            listHolder.menu.setText(modelorder.getMenu());
            listHolder.bahan.setText(modelorder.getBahan());
            listHolder.tgl.setText(modelorder.getTgl());
            listHolder.status.setText(modelorder.getStatus());
            TextView textView = listHolder.total;
            textView.setText("Rp. " + modelorder.getTotal());
            if (modelorder.getStatus().equals("Order")) {
                listHolder.status.setTextColor(-16711936);
            }
            if (modelorder.getStatus().equals("Cook")) {
                listHolder.status.setTextColor(-16711681);
            }
            if (modelorder.getStatus().equals("Selesai")) {
                listHolder.status.setTextColor(-16776961);
                listHolder.updt.setVisibility(8);
            }
            listHolder.updt.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    HistoryActivity.this.getActivity().getIntent().putExtra("ID", modelorder.getId());
                    Bundle extras = HistoryActivity.this.getActivity().getIntent().getExtras();
                    if (extras != null) {
                        modelorder data = HistoryActivity.this.dbhelp.getData(extras.getInt("ID"));
                        HistoryActivity.this.menu = data.getMenu();
                        HistoryActivity.this.bahan = data.getBahan();
                        HistoryActivity.this.stts = "Selesai";
                        HistoryActivity historyActivity = HistoryActivity.this;
                        historyActivity.totl = "" + data.getTotal();
                        HistoryActivity.this.qty = data.getChef();
                    }
                    HistoryActivity.this.dbhelp.updateData(modelorder.getId(), HistoryActivity.this.menu, HistoryActivity.this.bahan, HistoryActivity.this.stts, HistoryActivity.this.qty);
                    AlertDialog.Builder builder = new AlertDialog.Builder(ListAdapter.this.context);
                    builder.setMessage((CharSequence) "Terima Kasih ");
                    builder.setPositiveButton((CharSequence) "OK", (DialogInterface.OnClickListener) new DialogInterface.OnClickListener() {
                        public void onClick(DialogInterface dialogInterface, int i) {
                            HistoryActivity.this.startActivity(new Intent(HistoryActivity.this.getActivity(), fragmentdumy.class));
                            dialogInterface.dismiss();
                        }
                    });
                    builder.show();
                }
            });
            listHolder.status.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                }
            });
        }

        public int getItemCount() {
            return this.list.size();
        }

        public class ListHolder extends RecyclerView.ViewHolder {
            TextView bahan;
            TextView menu;
            TextView status;
            TextView tgl;
            TextView total;
            Button updt;

            public ListHolder(View view) {
                super(view);
                this.menu = (TextView) view.findViewById(R.id.namamasakan);
                this.bahan = (TextView) view.findViewById(R.id.nmabahan);
                this.tgl = (TextView) view.findViewById(R.id.namacus);
                this.total = (TextView) view.findViewById(R.id.total);
                this.status = (TextView) view.findViewById(R.id.stts);
                this.updt = (Button) view.findViewById(R.id.btnUpdate);
            }
        }
    }
}
