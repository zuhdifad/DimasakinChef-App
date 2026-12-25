.class public Lcom/fildzah/apk/dimasakinchef/Service/AppController;
.super Landroid/app/Application;
.source "AppController.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "AppController"

.field private static mInstance:Lcom/fildzah/apk/dimasakinchef/Service/AppController;


# instance fields
.field private mRequestQueue:Lcom/android/volley/RequestQueue;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/fildzah/apk/dimasakinchef/Service/AppController;
    .locals 2

    const-class v0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;

    monitor-enter v0

    .line 26
    :try_start_0
    sget-object v1, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->mInstance:Lcom/fildzah/apk/dimasakinchef/Service/AppController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public addToRequestQueue(Lcom/android/volley/Request;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/android/volley/Request<",
            "TT;>;)V"
        }
    .end annotation

    .line 43
    sget-object v0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->TAG:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/android/volley/Request;->setTag(Ljava/lang/Object;)Lcom/android/volley/Request;

    .line 44
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->getRequestQueue()Lcom/android/volley/RequestQueue;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method public addToRequestQueue(Lcom/android/volley/Request;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/android/volley/Request<",
            "TT;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p2, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->TAG:Ljava/lang/String;

    :cond_0
    invoke-virtual {p1, p2}, Lcom/android/volley/Request;->setTag(Ljava/lang/Object;)Lcom/android/volley/Request;

    .line 39
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->getRequestQueue()Lcom/android/volley/RequestQueue;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method public cancelPendingRequests(Ljava/lang/Object;)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->mRequestQueue:Lcom/android/volley/RequestQueue;

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {v0, p1}, Lcom/android/volley/RequestQueue;->cancelAll(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public getRequestQueue()Lcom/android/volley/RequestQueue;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->mRequestQueue:Lcom/android/volley/RequestQueue;

    if-nez v0, :cond_0

    .line 31
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->mRequestQueue:Lcom/android/volley/RequestQueue;

    .line 34
    :cond_0
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->mRequestQueue:Lcom/android/volley/RequestQueue;

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 21
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 22
    sput-object p0, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->mInstance:Lcom/fildzah/apk/dimasakinchef/Service/AppController;

    return-void
.end method
