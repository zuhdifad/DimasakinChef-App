.class Lcom/fildzah/apk/dimasakinchef/Showdata_admin$1;
.super Ljava/lang/Object;
.source "Showdata_admin.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Showdata_admin;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 47
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/Adddata;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 48
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showdata_admin;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
