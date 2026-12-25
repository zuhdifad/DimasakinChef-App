package com.fildzah.apk.dimasakinchef.test;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import com.fildzah.apk.dimasakinchef.MainActivity;
import com.fildzah.apk.dimasakinchef.R;

public class tampilanActivity extends AppCompatActivity {
    private Button btnlogout;
    /* access modifiers changed from: private */
    public SharedPrefrencesHelper preferenceHelper;
    private TextView tvhobby;
    private TextView tvname;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_tampilan);
        this.preferenceHelper = new SharedPrefrencesHelper(this);
        this.tvhobby = (TextView) findViewById(R.id.tvhobby);
        this.tvname = (TextView) findViewById(R.id.tvname);
        this.btnlogout = (Button) findViewById(R.id.btn);
        TextView textView = this.tvname;
        textView.setText("Welcome " + this.preferenceHelper.getName());
        TextView textView2 = this.tvhobby;
        textView2.setText("Your hobby is " + this.preferenceHelper.getHobby());
        this.btnlogout.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                tampilanActivity.this.preferenceHelper.putIsLogin(false);
                Intent intent = new Intent(tampilanActivity.this, MainActivity.class);
                intent.addFlags(268468224);
                tampilanActivity.this.startActivity(intent);
                tampilanActivity.this.finish();
            }
        });
    }
}
