.class Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;
.super Ljava/lang/Object;
.source "Splashscreen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Splashscreen;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Splashscreen;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Splashscreen;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Splashscreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 36
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Splashscreen;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Splashscreen;

    invoke-virtual {v2}, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-class v3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->startActivity(Landroid/content/Intent;)V

    .line 37
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Splashscreen;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->finish()V

    return-void
.end method
