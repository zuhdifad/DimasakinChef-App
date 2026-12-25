package com.fildzah.apk.dimasakinchef;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import androidx.appcompat.app.AppCompatActivity;

public class Kategorimenu extends AppCompatActivity {
    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_kategorimenu);
    }

    public void next(View view) {
        startActivity(new Intent(this, Detailkategori.class));
    }
}
