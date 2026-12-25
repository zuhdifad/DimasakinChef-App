.class Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;
.super Landroid/os/AsyncTask;
.source "Dashboard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->Addd()V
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

.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 241
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 2

    .line 260
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 261
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->val$a:Ljava/lang/String;

    const-string v1, "nama_masakan"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Service/RequestHandler;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Service/RequestHandler;-><init>()V

    const-string v1, "http://192.168.1.16/dimasakin_chef/insert/insertdata_menu.php"

    .line 264
    invoke-virtual {v0, v1, p1}, Lcom/fildzah/apk/dimasakinchef/Service/RequestHandler;->sendPostRequest(Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 241
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 2

    .line 253
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 254
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->loading:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 255
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 247
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 248
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "Menambahkan..."

    const-string v2, "Tunggu..."

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->loading:Landroid/app/ProgressDialog;

    return-void
.end method
