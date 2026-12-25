.class Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;
.super Ljava/lang/Object;
.source "Showdata_admin.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->getshow()V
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
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Showdata_admin;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 61
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 4

    .line 66
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    .line 67
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    .line 68
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 69
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 70
    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;

    invoke-direct {v2}, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;-><init>()V

    const-string v3, "nama"

    .line 71
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->setNama(Ljava/lang/String;)V

    const-string v3, "email"

    .line 72
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->setEmail(Ljava/lang/String;)V

    const-string v3, "no_telp"

    .line 73
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->setNo(Ljava/lang/String;)V

    .line 74
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->modeldata:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    :cond_0
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Adapter/AdapterList;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d004b

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->modeldata:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Adapter/AdapterList;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    .line 77
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 79
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method
