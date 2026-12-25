package com.fildzah.apk.dimasakinchef;

import android.os.Bundle;
import android.widget.ListView;
import androidx.appcompat.app.AppCompatActivity;

public class Detailkategori extends AppCompatActivity {
    ListView listView;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_detailkategori);
        this.listView = (ListView) findViewById(R.id.listviewdetail);
    }
}
