.class public Lcom/fildzah/apk/dimasakinchef/test/ParseContent;
.super Ljava/lang/Object;
.source "ParseContent.java"


# instance fields
.field private final KEY_AddressList:Ljava/lang/String;

.field private final KEY_DATA:Ljava/lang/String;

.field private final KEY_MSG:Ljava/lang/String;

.field private final KEY_SUCCESS:Ljava/lang/String;

.field private activity:Landroid/app/Activity;

.field arraylist:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private hashMap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "status"

    .line 12
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->KEY_SUCCESS:Ljava/lang/String;

    const-string v0, "message"

    .line 13
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->KEY_MSG:Ljava/lang/String;

    const-string v0, "addressList"

    .line 14
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->KEY_AddressList:Ljava/lang/String;

    const-string v0, "Data"

    .line 15
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->KEY_DATA:Ljava/lang/String;

    .line 23
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->activity:Landroid/app/Activity;

    .line 24
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    invoke-direct {v0, p1}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    return-void
.end method


# virtual methods
.method public getErrorMessage(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 46
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "message"

    .line 47
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 50
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    const-string p1, "No data"

    return-object p1
.end method

.method public isSuccess(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 30
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "status"

    .line 31
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "true"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0

    :catch_0
    move-exception p1

    .line 39
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    return v0
.end method

.method public saveInfo(Ljava/lang/String;)V
    .locals 4

    .line 56
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->putIsLogin(Z)V

    .line 58
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "status"

    .line 59
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "true"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "data"

    .line 60
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    .line 61
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 63
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 64
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    const-string v3, "nama"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->putName(Ljava/lang/String;)V

    .line 65
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/test/ParseContent;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    const-string v3, "email"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->putHobby(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    return-void
.end method
