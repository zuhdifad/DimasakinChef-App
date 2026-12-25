package com.fildzah.apk.dimasakinchef.Dummyapps;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import androidx.appcompat.app.AppCompatActivity;
import com.fildzah.apk.dimasakinchef.LoginActivity;
import com.fildzah.apk.dimasakinchef.R;

public class Logindummy extends AppCompatActivity {
    private static final String KEY_NAME = "keyname";
    private static final String SHARED_PREF_NAME = "mysharedpref";
    EditText editText;
    String name;
    Button save;
    Boolean session = false;
    SharedPreferences sharedpreferences;

    private void displayName() {
    }

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_logindummy);
        this.editText = (EditText) findViewById(R.id.email);
        this.save = (Button) findViewById(R.id.Login);
        if (this.session.booleanValue()) {
            Intent intent = new Intent(this, fragmentdumy.class);
            intent.putExtra(KEY_NAME, this.name);
            finish();
            startActivity(intent);
        }
        SharedPreferences sharedPreferences = getSharedPreferences(SHARED_PREF_NAME, 0);
        this.sharedpreferences = sharedPreferences;
        if (sharedPreferences.getString(KEY_NAME, (String) null) != null) {
            startActivity(new Intent(this, fragmentdumy.class));
        }
        this.session = Boolean.valueOf(this.sharedpreferences.getBoolean(LoginActivity.session_status, false));
        this.save.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                Logindummy.this.saveName();
                Logindummy.this.startActivity(new Intent(Logindummy.this, fragmentdumy.class));
            }
        });
    }

    /* access modifiers changed from: private */
    public void saveName() {
        String obj = this.editText.getText().toString();
        this.name = obj;
        if (obj.isEmpty()) {
            this.editText.setError("Name required");
            this.editText.requestFocus();
            return;
        }
        SharedPreferences.Editor edit = getSharedPreferences(SHARED_PREF_NAME, 0).edit();
        edit.putString(KEY_NAME, this.name);
        edit.apply();
        this.editText.setText("");
    }
}
