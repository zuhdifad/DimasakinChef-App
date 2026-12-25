.class public Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;
.super Ljava/lang/Object;
.source "GetLocation.java"

# interfaces
.implements Landroid/location/LocationListener;


# instance fields
.field context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getLocation()Landroid/location/Location;
    .locals 11

    .line 22
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->context:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 23
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->context:Landroid/content/Context;

    const-string v3, "Permission not granted"

    invoke-static {v0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-object v1

    .line 27
    :cond_0
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->context:Landroid/content/Context;

    const-string v3, "location"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    const-string v9, "gps"

    .line 28
    invoke-virtual {v0, v9}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v3

    const-string v10, "network"

    .line 29
    invoke-virtual {v0, v10}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-wide/16 v5, 0x3e8

    const/high16 v7, 0x3f800000    # 1.0f

    const-string v4, "network"

    move-object v3, v0

    move-object v8, p0

    .line 32
    invoke-virtual/range {v3 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 33
    invoke-virtual {v0, v10}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    return-object v0

    :cond_1
    if-eqz v3, :cond_2

    const-wide/16 v5, 0x3e8

    const/high16 v7, 0x3f800000    # 1.0f

    const-string v4, "gps"

    move-object v3, v0

    move-object v8, p0

    .line 36
    invoke-virtual/range {v3 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 37
    invoke-virtual {v0, v9}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    return-object v0

    .line 40
    :cond_2
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->context:Landroid/content/Context;

    const-string v3, "Please Enable GPS"

    invoke-static {v0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-object v1
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 0

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
