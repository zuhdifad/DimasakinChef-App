.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;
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

    .line 282
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 285
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string v0, "mysharedpref"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 286
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 287
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 288
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 289
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Logindummy;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 290
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
