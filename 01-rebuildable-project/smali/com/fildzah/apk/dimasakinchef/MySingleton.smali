.class public Lcom/fildzah/apk/dimasakinchef/MySingleton;
.super Ljava/lang/Object;
.source "MySingleton.java"


# static fields
.field private static mInstance:Lcom/fildzah/apk/dimasakinchef/MySingleton;


# instance fields
.field private mCtx:Landroid/content/Context;

.field private mRequestQueue:Lcom/android/volley/RequestQueue;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mCtx:Landroid/content/Context;

    .line 22
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/MySingleton;->getmRequestQueue()Lcom/android/volley/RequestQueue;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mRequestQueue:Lcom/android/volley/RequestQueue;

    return-void
.end method

.method public static declared-synchronized getmInstance(Landroid/content/Context;)Lcom/fildzah/apk/dimasakinchef/MySingleton;
    .locals 2

    const-class v0, Lcom/fildzah/apk/dimasakinchef/MySingleton;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mInstance:Lcom/fildzah/apk/dimasakinchef/MySingleton;

    if-nez v1, :cond_0

    .line 38
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/MySingleton;

    invoke-direct {v1, p0}, Lcom/fildzah/apk/dimasakinchef/MySingleton;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mInstance:Lcom/fildzah/apk/dimasakinchef/MySingleton;

    .line 40
    :cond_0
    sget-object p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mInstance:Lcom/fildzah/apk/dimasakinchef/MySingleton;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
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

    .line 45
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mRequestQueue:Lcom/android/volley/RequestQueue;

    invoke-virtual {v0, p1}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method public getmRequestQueue()Lcom/android/volley/RequestQueue;
    .locals 3

    .line 26
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mRequestQueue:Lcom/android/volley/RequestQueue;

    if-nez v0, :cond_0

    .line 27
    new-instance v0, Lcom/android/volley/toolbox/DiskBasedCache;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mCtx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-direct {v0, v1, v2}, Lcom/android/volley/toolbox/DiskBasedCache;-><init>(Ljava/io/File;I)V

    .line 28
    new-instance v1, Lcom/android/volley/toolbox/BasicNetwork;

    new-instance v2, Lcom/android/volley/toolbox/HurlStack;

    invoke-direct {v2}, Lcom/android/volley/toolbox/HurlStack;-><init>()V

    invoke-direct {v1, v2}, Lcom/android/volley/toolbox/BasicNetwork;-><init>(Lcom/android/volley/toolbox/BaseHttpStack;)V

    .line 29
    new-instance v2, Lcom/android/volley/RequestQueue;

    invoke-direct {v2, v0, v1}, Lcom/android/volley/RequestQueue;-><init>(Lcom/android/volley/Cache;Lcom/android/volley/Network;)V

    iput-object v2, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mRequestQueue:Lcom/android/volley/RequestQueue;

    .line 30
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mRequestQueue:Lcom/android/volley/RequestQueue;

    .line 32
    :cond_0
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/MySingleton;->mRequestQueue:Lcom/android/volley/RequestQueue;

    return-object v0
.end method
