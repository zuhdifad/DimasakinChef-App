.class public Lcom/fildzah/apk/dimasakinchef/LoginActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "LoginActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LoginActivity"

.field public static final TAG_ID:Ljava/lang/String; = "id"

.field private static final TAG_MESSAGE:Ljava/lang/String; = "message"

.field private static final TAG_SUCCESS:Ljava/lang/String; = "success"

.field public static final TAG_USERNAME:Ljava/lang/String; = "nama"

.field public static final UserEmail:Ljava/lang/String; = ""

.field public static final my_shared_preferences:Ljava/lang/String; = "my_shared_preferences"

.field public static final session_status:Ljava/lang/String; = "session_status"


# instance fields
.field CheckEditText:Ljava/lang/Boolean;

.field Email:Landroid/widget/EditText;

.field EmailHolder:Ljava/lang/String;

.field HttpURL:Ljava/lang/String;

.field HttpURLchef:Ljava/lang/String;

.field LogIn:Landroid/widget/Button;

.field Password:Landroid/widget/EditText;

.field PasswordHolder:Ljava/lang/String;

.field alert:Landroid/widget/CheckBox;

.field finalResult:Ljava/lang/String;

.field hashMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field httpParse:Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;

.field id:Ljava/lang/String;

.field private loginPrefsEditor:Landroid/content/SharedPreferences$Editor;

.field progressDialog:Landroid/app/ProgressDialog;

.field session:Ljava/lang/Boolean;

.field shared:Landroid/content/SharedPreferences;

.field sharedpreferences:Landroid/content/SharedPreferences;

.field success:I

.field tag_json_obj:Ljava/lang/String;

.field username:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "http://172.16.8.197/dimasakin_chef/login.php"

    .line 27
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->HttpURL:Ljava/lang/String;

    const-string v0, "http://172.16.8.197/dimasakin_chef/loginchef.php"

    .line 28
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->HttpURLchef:Ljava/lang/String;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->hashMap:Ljava/util/HashMap;

    .line 32
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->httpParse:Lcom/fildzah/apk/dimasakinchef/Service/HttpParse;

    const-string v0, "json_obj_req"

    .line 40
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->tag_json_obj:Ljava/lang/String;

    const/4 v0, 0x0

    .line 42
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->session:Ljava/lang/Boolean;

    return-void
.end method

.method private ChefLoginFunction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 177
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;

    invoke-direct {v0, p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;-><init>(Lcom/fildzah/apk/dimasakinchef/LoginActivity;Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 178
    invoke-virtual {v0, v1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClas;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/LoginActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->ChefLoginFunction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public CheckEditTextIsEmptyOrNot()V
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->Email:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->EmailHolder:Ljava/lang/String;

    .line 107
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->Password:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->PasswordHolder:Ljava/lang/String;

    .line 108
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->EmailHolder:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->PasswordHolder:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 113
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->CheckEditText:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 110
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->CheckEditText:Ljava/lang/Boolean;

    :goto_1
    return-void
.end method

.method public UserLoginFunction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 241
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;

    invoke-direct {v0, p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;-><init>(Lcom/fildzah/apk/dimasakinchef/LoginActivity;Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 242
    invoke-virtual {v0, v1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1UserLoginClass;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 50
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0029

    .line 51
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->setContentView(I)V

    const p1, 0x7f0a00e3

    .line 53
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->Email:Landroid/widget/EditText;

    const p1, 0x7f0a01b1

    .line 54
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->Password:Landroid/widget/EditText;

    const p1, 0x7f0a000e

    .line 55
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->LogIn:Landroid/widget/Button;

    const p1, 0x7f0a0091

    .line 60
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->alert:Landroid/widget/CheckBox;

    .line 61
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->session:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v0, "nama"

    if-eqz p1, :cond_0

    .line 62
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/fragment;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 63
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->id:Ljava/lang/String;

    const-string v2, "id"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->username:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 65
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->finish()V

    .line 66
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    const-string p1, "CurrentUser"

    const/4 v1, 0x0

    .line 69
    invoke-virtual {p0, p1, v1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->sharedpreferences:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    .line 70
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 72
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fildzah/apk/dimasakinchef/fragment;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 73
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->startActivity(Landroid/content/Intent;)V

    .line 83
    :cond_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->sharedpreferences:Landroid/content/SharedPreferences;

    const-string v0, "session_status"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->session:Ljava/lang/Boolean;

    .line 84
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->sharedpreferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->loginPrefsEditor:Landroid/content/SharedPreferences$Editor;

    .line 86
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->LogIn:Landroid/widget/Button;

    new-instance v0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;-><init>(Lcom/fildzah/apk/dimasakinchef/LoginActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
