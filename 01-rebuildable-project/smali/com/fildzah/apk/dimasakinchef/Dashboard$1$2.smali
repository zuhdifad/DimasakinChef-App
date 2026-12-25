.class Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;
.super Ljava/lang/Object;
.source "Dashboard.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/volley/Response$Listener<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

.field final synthetic val$employees:Ljava/util/ArrayList;

.field final synthetic val$recyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;Ljava/util/ArrayList;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 204
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->val$employees:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->val$recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 204
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->onResponse(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onResponse(Lorg/json/JSONObject;)V
    .locals 8

    const-string v0, "id_menu"

    :try_start_0
    const-string v1, "result"

    .line 208
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v1, 0x0

    .line 209
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 210
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 211
    new-instance v3, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-direct {v3}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;-><init>()V

    .line 212
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    iget-object v5, v5, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object v5, v5, Lcom/fildzah/apk/dimasakinchef/Dashboard;->idmenu:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "bahan dasar"

    const-string v6, "bahan"

    const-string v7, "nama_bahan"

    if-nez v4, :cond_0

    :try_start_1
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 214
    :cond_0
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setNama_bahan(Ljava/lang/String;)V

    .line 215
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setId_menu(Ljava/lang/String;)V

    .line 217
    :cond_1
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    .line 218
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 219
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setNama_bahan(Ljava/lang/String;)V

    .line 220
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setId_menu(Ljava/lang/String;)V

    .line 222
    :cond_2
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->val$employees:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 224
    :cond_3
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->val$employees:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 225
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;->val$recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 228
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method
