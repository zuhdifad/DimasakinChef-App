.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "InsertActivity.java"


# instance fields
.field btnSimpan:Landroid/widget/Button;

.field btnView:Landroid/widget/Button;

.field dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

.field etNama:Landroid/widget/EditText;

.field etbahan:Landroid/widget/EditText;

.field etchef:Landroid/widget/EditText;

.field etstatus:Landroid/widget/EditText;

.field listener:Landroid/view/View$OnClickListener;

.field total:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x1

    .line 18
    iput v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->total:I

    .line 35
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->listener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 22
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0025

    .line 23
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->setContentView(I)V

    const p1, 0x7f0a00ea

    .line 24
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etNama:Landroid/widget/EditText;

    const p1, 0x7f0a00ec

    .line 25
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etbahan:Landroid/widget/EditText;

    const p1, 0x7f0a00eb

    .line 26
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etstatus:Landroid/widget/EditText;

    const p1, 0x7f0a00e9

    .line 27
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->etchef:Landroid/widget/EditText;

    const p1, 0x7f0a007c

    .line 28
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->btnSimpan:Landroid/widget/Button;

    const p1, 0x7f0a007e

    .line 29
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->btnView:Landroid/widget/Button;

    .line 30
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->btnSimpan:Landroid/widget/Button;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->listener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->btnView:Landroid/widget/Button;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->listener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    invoke-direct {p1, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/InsertActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    return-void
.end method
