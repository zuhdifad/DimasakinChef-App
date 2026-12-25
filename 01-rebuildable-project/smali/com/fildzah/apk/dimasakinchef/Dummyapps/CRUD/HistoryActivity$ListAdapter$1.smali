.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;
.super Ljava/lang/Object;
.source "HistoryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

.field final synthetic val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 90
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 91
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getId()I

    move-result v0

    const-string v1, "ID"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 93
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 95
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;->getData(I)Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;

    move-result-object p1

    .line 96
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getMenu()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->menu:Ljava/lang/String;

    .line 97
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getBahan()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->bahan:Ljava/lang/String;

    .line 98
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    const-string v1, "Selesai"

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->stts:Ljava/lang/String;

    .line 99
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getTotal()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->totl:Ljava/lang/String;

    .line 100
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getChef()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->qty:Ljava/lang/String;

    .line 103
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getId()I

    move-result v1

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v2, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->menu:Ljava/lang/String;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v3, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->bahan:Ljava/lang/String;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v4, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->stts:Ljava/lang/String;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v5, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->qty:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;->updateData(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "Terima Kasih "

    .line 105
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 106
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;)V

    const-string v1, "OK"

    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 115
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
