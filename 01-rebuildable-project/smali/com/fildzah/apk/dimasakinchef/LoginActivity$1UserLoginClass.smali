.class Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;
.super Landroid/os/AsyncTask;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/LoginActivity;->UserLoginFunction(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "UserLoginClass"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

.field final synthetic val$email:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/LoginActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->val$email:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 185
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 233
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    const-string v2, "nama"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    const-string v1, "password"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->httpParse:Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->HttpURL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;->postRequest(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finalResult:Ljava/lang/String;

    .line 237
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finalResult:Ljava/lang/String;

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 185
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 4

    .line 197
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 199
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->progressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const-string v0, "Data Matched"

    .line 201
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 203
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finish()V

    .line 205
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->sharedpreferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "session_status"

    .line 206
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 207
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->id:Ljava/lang/String;

    const-string v1, "id"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 208
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->val$email:Ljava/lang/String;

    const-string v2, "nama"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 209
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 212
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    const-class v3, Lcom/fildzah/apk/dimasakinchef/fragment;

    invoke-direct {p1, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 213
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->id:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->val$email:Ljava/lang/String;

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 215
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finish()V

    .line 216
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 226
    :cond_0
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 189
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 191
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    const-string v1, "Loading Data"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v1

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->progressDialog:Landroid/app/ProgressDialog;

    return-void
.end method
