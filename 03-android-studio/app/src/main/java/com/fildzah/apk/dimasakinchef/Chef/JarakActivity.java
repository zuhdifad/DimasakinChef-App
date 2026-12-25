package com.fildzah.apk.dimasakinchef.Chef;

import android.location.Location;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.constraintlayout.helper.widget.MotionEffect;
import androidx.core.app.ActivityCompat;
import com.fildzah.apk.dimasakinchef.R;

public class JarakActivity extends AppCompatActivity {
    Button hitungJarak;
    EditText latitude;
    TextView lokasiSaya;
    EditText longitude;
    TextView value;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_jarak);
        ActivityCompat.requestPermissions(this, new String[]{"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"}, 0);
        this.lokasiSaya = (TextView) findViewById(R.id.txt_lokasiSaya);
        this.value = (TextView) findViewById(R.id.txt_value);
        this.latitude = (EditText) findViewById(R.id.edt_latitude);
        this.longitude = (EditText) findViewById(R.id.edt_longitude);
        Button button = (Button) findViewById(R.id.btn_hitungJarak);
        this.hitungJarak = button;
        button.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                Location location = new GetLocation(JarakActivity.this.getApplicationContext()).getLocation();
                if (location != null) {
                    double latitude = location.getLatitude();
                    double longitude = location.getLongitude();
                    double doubleValue = Double.valueOf(JarakActivity.this.latitude.getText().toString()).doubleValue();
                    double doubleValue2 = Double.valueOf(JarakActivity.this.longitude.getText().toString()).doubleValue();
                    TextView textView = JarakActivity.this.lokasiSaya;
                    textView.setText(latitude + ", " + longitude);
                    Log.d(MotionEffect.TAG, "gps = " + latitude + ", " + longitude);
                    double doubleValue3 = JarakActivity.this.getDistance(Double.valueOf(doubleValue), Double.valueOf(doubleValue2), Double.valueOf(latitude), Double.valueOf(longitude)).doubleValue();
                    JarakActivity.round(doubleValue3, 2);
                    TextView textView2 = JarakActivity.this.value;
                    textView2.setText(JarakActivity.round(doubleValue3, 2) + " meter");
                }
            }
        });
    }

    public static double round(double d, int i) {
        if (i >= 0) {
            double pow = (double) ((long) Math.pow(10.0d, (double) i));
            return ((double) Math.round(d * pow)) / pow;
        }
        throw new IllegalArgumentException();
    }

    /* access modifiers changed from: private */
    public Double getDistance(Double d, Double d2, Double d3, Double d4) {
        Double valueOf = Double.valueOf(3.14159265358979d);
        Double valueOf2 = Double.valueOf(6371000.0d);
        Double valueOf3 = Double.valueOf(d.doubleValue() * (valueOf.doubleValue() / 180.0d));
        Double valueOf4 = Double.valueOf(d3.doubleValue() * (valueOf.doubleValue() / 180.0d));
        Double valueOf5 = Double.valueOf((d3.doubleValue() - d.doubleValue()) * (valueOf.doubleValue() / 180.0d));
        Double valueOf6 = Double.valueOf((d4.doubleValue() - d2.doubleValue()) * (valueOf.doubleValue() / 180.0d));
        Double valueOf7 = Double.valueOf((Math.sin(valueOf5.doubleValue() / 2.0d) * Math.sin(valueOf5.doubleValue() / 2.0d)) + (Math.cos(valueOf3.doubleValue()) * Math.cos(valueOf4.doubleValue()) * Math.sin(valueOf6.doubleValue() / 2.0d) * Math.sin(valueOf6.doubleValue() / 2.0d)));
        return Double.valueOf(valueOf2.doubleValue() * Double.valueOf(Math.atan2(Math.sqrt(valueOf7.doubleValue()), Math.sqrt(1.0d - valueOf7.doubleValue())) * 2.0d).doubleValue());
    }
}
