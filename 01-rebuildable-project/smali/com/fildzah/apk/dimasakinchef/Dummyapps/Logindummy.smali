.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Logindummy.java"


# static fields
.field private static final KEY_NAME:Ljava/lang/String; = "keyname"

.field private static final SHARED_PREF_NAME:Ljava/lang/String; = "mysharedpref"


# instance fields
.field editText:Landroid/widget/EditText;

.field name:Ljava/lang/String;

.field save:Landroid/widget/Button;

.field session:Ljava/lang/Boolean;

.field sharedpreferences:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 21
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->session:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->saveName()V

    return-void
.end method

.method private displayName()V
    .locals 0

    return-void
.end method

.method private saveName()V
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->editText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->name:Ljava/lang/String;

    .line 61
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->editText:Landroid/widget/EditText;

    const-string v1, "Name required"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 63
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->editText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    :cond_0
    const/4 v0, 0x0

    const-string v1, "mysharedpref"

    .line 67
    invoke-virtual {p0, v1, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 68
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 70
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->name:Ljava/lang/String;

    const-string v2, "keyname"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 72
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 74
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->editText:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 26
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d002a

    .line 27
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->setContentView(I)V

    const p1, 0x7f0a00e3

    .line 29
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->editText:Landroid/widget/EditText;

    const p1, 0x7f0a000e

    .line 30
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->save:Landroid/widget/Button;

    .line 32
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->session:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v0, "keyname"

    if-eqz p1, :cond_0

    .line 33
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 34
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->name:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 35
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->finish()V

    .line 36
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->startActivity(Landroid/content/Intent;)V

    :cond_0
    const-string p1, "mysharedpref"

    const/4 v1, 0x0

    .line 38
    invoke-virtual {p0, p1, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->sharedpreferences:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    .line 39
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 41
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 42
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->startActivity(Landroid/content/Intent;)V

    .line 45
    :cond_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->sharedpreferences:Landroid/content/SharedPreferences;

    const-string v0, "session_status"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->session:Ljava/lang/Boolean;

    .line 47
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->save:Landroid/widget/Button;

    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
