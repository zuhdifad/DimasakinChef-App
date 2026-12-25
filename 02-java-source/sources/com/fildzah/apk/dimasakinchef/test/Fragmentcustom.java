package com.fildzah.apk.dimasakinchef.test;

import android.os.Bundle;
import android.view.MenuItem;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import com.fildzah.apk.dimasakinchef.Dashboard;
import com.fildzah.apk.dimasakinchef.Dummyapps.dashboarddumy;
import com.fildzah.apk.dimasakinchef.R;
import com.google.android.material.bottomnavigation.BottomNavigationView;

public class Fragmentcustom extends AppCompatActivity {
    private Dashboard homeFragment = new Dashboard();

    /* access modifiers changed from: protected */
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView((int) R.layout.activity_fragmentcustom);
        CustomBottomNavigationView1 customBottomNavigationView1 = (CustomBottomNavigationView1) findViewById(R.id.customBottomBar);
        customBottomNavigationView1.inflateMenu(R.menu.bottom_menu);
        getSupportFragmentManager().beginTransaction().replace(R.id.framecontainer, new dashboarddumy()).commit();
        customBottomNavigationView1.setOnNavigationItemSelectedListener(new BottomNavigationView.OnNavigationItemSelectedListener() {
            public boolean onNavigationItemSelected(MenuItem menuItem) {
                dashboarddumy dashboarddumy;
                int itemId = menuItem.getItemId();
                if (itemId != R.id.mHome) {
                    switch (itemId) {
                        case R.id.action_music /*2131361876*/:
                            Toast.makeText(Fragmentcustom.this, "Sorry,under development", 0).show();
                            break;
                        case R.id.action_schedules /*2131361877*/:
                            Toast.makeText(Fragmentcustom.this, "Sorry,under development", 0).show();
                            break;
                        case R.id.action_schedules1 /*2131361878*/:
                            Toast.makeText(Fragmentcustom.this, "Sorry,under development", 0).show();
                            break;
                    }
                    dashboarddumy = null;
                } else {
                    dashboarddumy = new dashboarddumy();
                }
                Fragmentcustom.this.getSupportFragmentManager().beginTransaction().replace(R.id.framecontainer, dashboarddumy).commit();
                return true;
            }
        });
    }
}
