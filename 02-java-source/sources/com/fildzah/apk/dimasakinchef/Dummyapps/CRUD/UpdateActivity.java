package com.fildzah.apk.dimasakinchef.Dummyapps.CRUD;

import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import androidx.appcompat.app.AppCompatActivity;
import com.fildzah.apk.dimasakinchef.R;

public class UpdateActivity extends AppCompatActivity {
    Button btnSimpan;
    DatabaseHelper dbhelp;
    EditText etAlamat;
    EditText etNama;
    modelpesan model;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_update);
        this.etNama = (EditText) findViewById(R.id.etNama);
        this.etAlamat = (EditText) findViewById(R.id.etAlamat);
        this.btnSimpan = (Button) findViewById(R.id.btnSimpan);
        this.dbhelp = new DatabaseHelper(this);
        Bundle extras = getIntent().getExtras();
        if (extras != null) {
            modelpesan data = this.dbhelp.getData(extras.getInt("ID"));
            this.model = data;
            this.etNama.setText(data.getMenu());
            this.etAlamat.setText(this.model.getBahan());
        }
    }
}
