.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;
.super Ljava/lang/Object;
.source "InsertActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 38
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a007c

    if-eq p1, v0, :cond_1

    const v0, 0x7f0a007e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    const-class v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 41
    :cond_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "Data Tersimpan"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 42
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etNama:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    .line 43
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etbahan:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    .line 44
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etstatus:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    .line 45
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etchef:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    :goto_0
    return-void
.end method
