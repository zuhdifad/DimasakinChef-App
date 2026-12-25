.class Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;
.super Landroid/os/AsyncTask;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/LoginActivity;->ChefLoginFunction(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "UserLoginClas"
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

    .line 119
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->val$email:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 119
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->doInBackground([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    const-string v2, "nama"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    const-string v1, "password"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->httpParse:Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->HttpURLchef:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;->postRequest(Ljava/util/HashMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finalResult:Ljava/lang/String;

    .line 173
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finalResult:Ljava/lang/String;

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 119
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 6

    .line 131
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 133
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->progressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const-string v0, "Data Matched"

    .line 135
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 137
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finish()V

    .line 139
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->sharedpreferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "session_status"

    .line 140
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 141
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->id:Ljava/lang/String;

    const-string v1, "id"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 142
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->val$email:Ljava/lang/String;

    const-string v2, "nama"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "role"

    const-string v3, "Chef"

    .line 143
    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 144
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 147
    new-instance p1, Landroid/content/Intent;

    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    const-class v5, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    invoke-direct {p1, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 148
    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v4, v4, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->id:Ljava/lang/String;

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->val$email:Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finish()V

    .line 152
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 162
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    const-string v1, "Anda Bukan Chef atau Email dan Password Anda Salah"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 123
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 125
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    const-string v1, "Loading Data"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v1

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->progressDialog:Landroid/app/ProgressDialog;

    return-void
.end method
