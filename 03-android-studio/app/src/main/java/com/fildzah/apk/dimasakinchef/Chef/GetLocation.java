package com.fildzah.apk.dimasakinchef.Chef;

import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.widget.Toast;
import androidx.core.content.ContextCompat;

public class GetLocation implements LocationListener {
    Context context;

    public void onLocationChanged(Location location) {
    }

    public void onProviderDisabled(String str) {
    }

    public void onProviderEnabled(String str) {
    }

    public void onStatusChanged(String str, int i, Bundle bundle) {
    }

    public GetLocation(Context context2) {
        this.context = context2;
    }

    public Location getLocation() {
        if (ContextCompat.checkSelfPermission(this.context, "android.permission.ACCESS_FINE_LOCATION") != 0) {
            Toast.makeText(this.context, "Permission not granted", 0).show();
            return null;
        }
        LocationManager locationManager = (LocationManager) this.context.getSystemService("location");
        boolean isProviderEnabled = locationManager.isProviderEnabled("gps");
        if (locationManager.isProviderEnabled("network")) {
            locationManager.requestLocationUpdates("network", 1000, 1.0f, this);
            return locationManager.getLastKnownLocation("network");
        } else if (isProviderEnabled) {
            locationManager.requestLocationUpdates("gps", 1000, 1.0f, this);
            return locationManager.getLastKnownLocation("gps");
        } else {
            Toast.makeText(this.context, "Please Enable GPS", 0).show();
            return null;
        }
    }
}
