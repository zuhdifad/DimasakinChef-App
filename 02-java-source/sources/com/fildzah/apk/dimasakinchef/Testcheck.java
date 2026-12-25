package com.fildzah.apk.dimasakinchef;

import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;

public class Testcheck extends AppCompatActivity {
    String a;
    String bahan;
    String judul;
    /* access modifiers changed from: private */
    public EditText message;
    LinearLayout send;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.showbahan);
        this.message = (EditText) findViewById(R.id.editText1);
        this.send = (LinearLayout) findViewById(R.id.message);
        this.a = getIntent().getStringExtra("data1");
        this.bahan = getIntent().getStringExtra("nama_masakan");
        this.send.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                Testcheck testcheck = Testcheck.this;
                testcheck.judul = "Haloo saya  * Raras * dari DimasakinChef ingin dimasakin ~ " + Testcheck.this.bahan + " ~  berikut bahan yang saya punya = ";
                Testcheck.this.message.getText().toString();
                if (Testcheck.this.appInstall()) {
                    Intent intent = new Intent("android.intent.action.VIEW");
                    intent.setData(Uri.parse("https://api.whatsapp.com/send?phone=+6288211741940&text=" + Testcheck.this.judul + " " + Testcheck.this.a));
                    Testcheck.this.startActivity(intent);
                    return;
                }
                Toast.makeText(Testcheck.this, "app not install", 0).show();
            }
        });
    }

    /* access modifiers changed from: private */
    public boolean appInstall() {
        try {
            getPackageManager().getPackageInfo("com.whatsapp", 1);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }
}
