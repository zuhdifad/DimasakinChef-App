.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;
.super Ljava/lang/Object;
.source "Logindummy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 50
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->access$000(Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;)V

    .line 51
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 52
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
