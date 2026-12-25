.class Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;
.super Ljava/lang/Object;
.source "tampilanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 36
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->access$000(Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;)Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->putIsLogin(Z)V

    .line 37
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/MainActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x10008000

    .line 38
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 39
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->startActivity(Landroid/content/Intent;)V

    .line 40
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->finish()V

    return-void
.end method
