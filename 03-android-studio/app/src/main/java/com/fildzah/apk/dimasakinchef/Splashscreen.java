package com.fildzah.apk.dimasakinchef;

import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.widget.ImageView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentActivity;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.engine.DiskCacheStrategy;
import com.fildzah.apk.dimasakinchef.Dummyapps.Logindummy;

public class Splashscreen extends AppCompatActivity {
    ImageView imageView;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_splashscreen);
        this.imageView = (ImageView) findViewById(R.id.gift);
        Glide.with((FragmentActivity) this).load(Integer.valueOf(R.drawable.dimasakinchef)).asGif().diskCacheStrategy(DiskCacheStrategy.SOURCE).into(this.imageView);
        new Handler().postDelayed(new Runnable() {
            public void run() {
                Splashscreen.this.startActivity(new Intent(Splashscreen.this.getApplicationContext(), Logindummy.class));
                Splashscreen.this.finish();
            }
        }, 3500);
    }
}
