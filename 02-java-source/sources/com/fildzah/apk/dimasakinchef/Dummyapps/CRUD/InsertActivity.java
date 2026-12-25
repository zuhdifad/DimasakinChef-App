package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import com.fildzah.apk.dimasakinchef.R;

public class InsertActivity extends AppCompatActivity {
    Button btnSimpan;
    Button btnView;
    DatabaseHelper dbhelp;
    EditText etNama;
    EditText etbahan;
    EditText etchef;
    EditText etstatus;
    View.OnClickListener listener = new View.OnClickListener() {
        public void onClick(View view) {
            int id = view.getId();
            if (id == R.id.btnSimpan) {
                Toast.makeText(InsertActivity.this.getApplicationContext(), "Data Tersimpan", 0).show();
                InsertActivity.this.etNama.getText().clear();
                InsertActivity.this.etbahan.getText().clear();
                InsertActivity.this.etstatus.getText().clear();
                InsertActivity.this.etchef.getText().clear();
            } else if (id == R.id.btnViewdata) {
                InsertActivity.this.startActivity(new Intent(InsertActivity.this, ListActivity.class));
            }
        }
    };
    int total = 1;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_insert);
        this.etNama = (EditText) findViewById(R.id.etNama);
        this.etbahan = (EditText) findViewById(R.id.etbahan);
        this.etstatus = (EditText) findViewById(R.id.etStts);
        this.etchef = (EditText) findViewById(R.id.etChef);
        this.btnSimpan = (Button) findViewById(R.id.btnSimpan);
        this.btnView = (Button) findViewById(R.id.btnViewdata);
        this.btnSimpan.setOnClickListener(this.listener);
        this.btnView.setOnClickListener(this.listener);
        this.dbhelp = new DatabaseHelper(this);
    }
}
