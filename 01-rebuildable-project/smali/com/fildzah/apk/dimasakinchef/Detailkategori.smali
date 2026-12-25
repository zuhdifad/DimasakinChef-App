.class public Lcom/fildzah/apk/dimasakinchef/Detailkategori;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Detailkategori.java"


# instance fields
.field listView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 14
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0020

    .line 15
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Detailkategori;->setContentView(I)V

    const p1, 0x7f0a0148

    .line 17
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Detailkategori;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Detailkategori;->listView:Landroid/widget/ListView;

    return-void
.end method
