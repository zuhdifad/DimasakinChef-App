.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "UpdateActivity.java"


# instance fields
.field btnSimpan:Landroid/widget/Button;

.field dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

.field etAlamat:Landroid/widget/EditText;

.field etNama:Landroid/widget/EditText;

.field model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 19
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0034

    .line 20
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->setContentView(I)V

    const p1, 0x7f0a00ea

    .line 21
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->etNama:Landroid/widget/EditText;

    const p1, 0x7f0a00e8

    .line 22
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->etAlamat:Landroid/widget/EditText;

    const p1, 0x7f0a007c

    .line 23
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->btnSimpan:Landroid/widget/Button;

    .line 24
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    invoke-direct {p1, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    .line 25
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 27
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    const-string v1, "ID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;->getData(I)Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    .line 28
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->etNama:Landroid/widget/EditText;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getMenu()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 29
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->etAlamat:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;->model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getBahan()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
