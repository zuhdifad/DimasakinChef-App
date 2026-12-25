.class Lcom/fildzah/apk/dimasakinchef/Dashboard$1$3;
.super Ljava/lang/Object;
.source "Dashboard.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$3;->this$1:Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 0

    .line 232
    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->printStackTrace()V

    return-void
.end method
