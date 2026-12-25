.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;
.super Ljava/lang/Object;
.source "dashboarddumy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 299
    sget-object p1, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "show = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shBahan:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shMenu:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
