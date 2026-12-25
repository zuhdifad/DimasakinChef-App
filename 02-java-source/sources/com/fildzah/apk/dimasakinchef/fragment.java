package com.fildzah.apk.dimasakinchef;

import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.fragment.app.Fragment;

public class fragment extends AppCompatActivity {
    private Dashboard homeFragment = new Dashboard();
    private ImageView icMenuAccount;
    private ImageView icMenuAdd;
    private ImageView icMenuHome;
    private ImageView icMenuList;
    private ImageView icMenuTask;
    private TextView lblAddMenu;
    private TextView lblList;
    private TextView lblMenuAccount;
    private TextView lblMenuHome;
    private TextView lblMenuTask;

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_fragment);
        this.icMenuHome = (ImageView) findViewById(R.id.ic_menu_home);
        TextView textView = (TextView) findViewById(R.id.label_menu_home);
        this.lblMenuHome = textView;
        changeFragment(this.homeFragment, this.icMenuHome, textView);
    }

    public void menuNavigationClick(View view) {
        switch (view.getId()) {
            case R.id.menu_about /*2131362146*/:
                Toast.makeText(this, "Sorry,under development", 0).show();
                return;
            case R.id.menu_account /*2131362147*/:
                Toast.makeText(this, "Sorry,under development", 0).show();
                return;
            case R.id.menu_home /*2131362148*/:
                changeFragment(this.homeFragment, this.icMenuHome, this.lblMenuHome);
                return;
            case R.id.menu_list /*2131362149*/:
                Toast.makeText(this, "Sorry,under development", 0).show();
                return;
            default:
                return;
        }
    }

    private void changeFragment(Fragment fragment, ImageView imageView, TextView textView) {
        clearActiveMenu();
        imageView.setImageTintList(ContextCompat.getColorStateList(this, R.color.colorPrimary));
        textView.setTextColor(ContextCompat.getColorStateList(this, R.color.colorPrimary));
        getSupportFragmentManager().beginTransaction().replace(R.id.fragment_container, fragment).commit();
    }

    private void clearActiveMenu() {
        this.icMenuHome.setImageTintList(ContextCompat.getColorStateList(this, R.color.colorInActive));
        this.lblMenuHome.setTextColor(ContextCompat.getColorStateList(this, R.color.colorInActive));
    }
}
