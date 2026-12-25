.class Lcom/fildzah/apk/dimasakinchef/Dashboard$2;
.super Ljava/lang/Object;
.source "Dashboard.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dashboard;->showmenu()V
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
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dashboard;)V
    .locals 0

    .line 296
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 296
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 4

    .line 301
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    .line 302
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    .line 303
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 304
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 305
    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-direct {v2}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;-><init>()V

    const-string v3, "id_menu"

    .line 306
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setId(Ljava/lang/String;)V

    const-string v3, "nama_masakan"

    .line 307
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setMenu(Ljava/lang/String;)V

    const-string v3, "kategori"

    .line 308
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setKategori(Ljava/lang/String;)V

    const-string v3, "harga"

    .line 309
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setHarga(I)V

    .line 312
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dashboard;->menumodels:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 314
    :cond_0
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f0d004c

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dashboard;->menumodels:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;-><init>(Landroid/content/Context;ILjava/util/ArrayList;)V

    .line 315
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 317
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method
