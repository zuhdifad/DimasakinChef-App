.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1$1;
.super Ljava/lang/Object;
.source "HistoryActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1$1;->this$2:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 109
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1$1;->this$2:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 110
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1$1;->this$2:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {v0, p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->startActivity(Landroid/content/Intent;)V

    .line 111
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
