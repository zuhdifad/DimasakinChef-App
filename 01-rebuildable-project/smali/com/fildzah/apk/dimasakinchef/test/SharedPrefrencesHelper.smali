.class public Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;
.super Ljava/lang/Object;
.source "SharedPrefrencesHelper.java"


# instance fields
.field private final HOBBY:Ljava/lang/String;

.field private final INTRO:Ljava/lang/String;

.field private final NAME:Ljava/lang/String;

.field private app_prefs:Landroid/content/SharedPreferences;

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "intro"

    .line 7
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->INTRO:Ljava/lang/String;

    const-string v0, "nama"

    .line 8
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->NAME:Ljava/lang/String;

    const-string v0, "email"

    .line 9
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->HOBBY:Ljava/lang/String;

    const-string v0, "shared"

    const/4 v1, 0x0

    .line 14
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    .line 16
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getHobby()Ljava/lang/String;
    .locals 3

    .line 43
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    const-string v1, "email"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIsLogin()Z
    .locals 3

    .line 25
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    const-string v1, "intro"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    const-string v1, "nama"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public putHobby(Ljava/lang/String;)V
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "email"

    .line 39
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 40
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public putIsLogin(Z)V
    .locals 2

    .line 20
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "intro"

    .line 21
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 22
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public putName(Ljava/lang/String;)V
    .locals 2

    .line 29
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->app_prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "nama"

    .line 30
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 31
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
