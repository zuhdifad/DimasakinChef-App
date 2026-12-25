.class Lcom/fildzah/apk/dimasakinchef/Showchef$2;
.super Ljava/lang/Object;
.source "Showchef.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Showchef;->showchef()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/volley/Response$Listener<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 164
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 13

    const-string v0, "FadeMove"

    .line 169
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    .line 170
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v1, 0x0

    .line 171
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 172
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 173
    new-instance v3, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;

    invoke-direct {v3}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;-><init>()V

    const-string v4, "nama"

    .line 174
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setNama(Ljava/lang/String;)V

    const-string v4, "no_telp"

    .line 175
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setNo_telp(Ljava/lang/String;)V

    const-string v4, "alamat"

    .line 176
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setAlamat(Ljava/lang/String;)V

    const-string v4, "latitude"

    .line 177
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setLatitude(Ljava/lang/String;)V

    const-string v4, "longitude"

    .line 178
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setLongitude(Ljava/lang/String;)V

    const-string v4, "jarak"

    .line 179
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setJarak(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v3}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->getLatitude()Ljava/lang/String;

    move-result-object v2

    .line 181
    invoke-virtual {v3}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->getLongitude()Ljava/lang/String;

    move-result-object v4

    .line 183
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "no = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    new-instance v5, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;

    iget-object v6, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-virtual {v6}, Lcom/fildzah/apk/dimasakinchef/Showchef;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v5}, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->getLocation()Landroid/location/Location;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 187
    invoke-virtual {v5}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    .line 188
    invoke-virtual {v5}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    .line 189
    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    .line 190
    invoke-static {v4}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    .line 193
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "gps = "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v12, ", "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-static {v2, v10, v4, v5, v6}, Lcom/fildzah/apk/dimasakinchef/Showchef;->access$300(Lcom/fildzah/apk/dimasakinchef/Showchef;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const/4 v2, 0x2

    .line 195
    invoke-static {v4, v5, v2}, Lcom/fildzah/apk/dimasakinchef/Showchef;->round(DI)D

    const/16 v6, 0x3e8

    .line 197
    invoke-static {v4, v5, v2}, Lcom/fildzah/apk/dimasakinchef/Showchef;->round(DI)D

    move-result-wide v4

    int-to-double v6, v6

    div-double/2addr v4, v6

    .line 199
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v5, v2}, Lcom/fildzah/apk/dimasakinchef/Showchef;->round(DI)D

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " KM"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->setJarak(Ljava/lang/String;)V

    .line 204
    :cond_0
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Showchef;->profilemodels:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 206
    :cond_1
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Adapter/AdapterProfile;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    const v1, 0x7f0d0088

    iget-object v2, v0, Lcom/fildzah/apk/dimasakinchef/Showchef;->profilemodels:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Adapter/AdapterProfile;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    .line 207
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Showchef;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 209
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method
