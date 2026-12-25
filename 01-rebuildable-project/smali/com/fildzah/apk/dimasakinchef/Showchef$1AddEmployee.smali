.class Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;
.super Landroid/os/AsyncTask;
.source "Showchef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Showchef;->postpesenan()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AddEmployee"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field loading:Landroid/app/ProgressDialog;

.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 115
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 2

    .line 134
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 135
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Showchef;->bahan:Ljava/lang/String;

    const-string v1, "nama_masakan"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Showchef;->a:Ljava/lang/String;

    const-string v1, "bahan_makanan"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Showchef;->nma:Ljava/lang/String;

    const-string v1, "nama_customer"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "status"

    const-string v1, "Waiting"

    .line 138
    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Service/RequestHandler;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Service/RequestHandler;-><init>()V

    const-string v1, "http://172.16.8.197/dimasakin_chef/insert/pesanan.php"

    .line 141
    invoke-virtual {v0, v1, p1}, Lcom/fildzah/apk/dimasakinchef/Service/RequestHandler;->sendPostRequest(Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 115
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 2

    .line 127
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 129
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 121
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    return-void
.end method
