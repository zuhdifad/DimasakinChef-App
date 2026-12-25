.class Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;
.super Ljava/lang/Object;
.source "Dashboardchef.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->showpesanan()V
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
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 98
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 6

    const-string v0, "bahan_makanan"

    .line 103
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    .line 104
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v1, 0x0

    .line 105
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 106
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 107
    new-instance v3, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;

    invoke-direct {v3}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;-><init>()V

    .line 108
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->setBahan_makanan(Ljava/lang/String;)V

    const-string v4, "nama_customer"

    .line 109
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->setNama_customer(Ljava/lang/String;)V

    const-string v4, "nama_masakan"

    .line 110
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->setNama_masakan(Ljava/lang/String;)V

    .line 112
    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    iget-object v4, v4, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->modelpesanans:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "FadeMove"

    .line 113
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "no = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 115
    :cond_0
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    const v1, 0x7f0d004c

    iget-object v2, v0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->modelpesanans:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    .line 116
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 118
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method
