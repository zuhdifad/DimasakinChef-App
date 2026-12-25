.class Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;
.super Ljava/lang/Object;
.source "Dashboardchef.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 82
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    const-string v0, "CurrentUser"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 83
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    const-string v2, "CurrentChef"

    invoke-virtual {v0, v2, v1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 84
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 85
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 86
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 87
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 88
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 89
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 90
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 91
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
