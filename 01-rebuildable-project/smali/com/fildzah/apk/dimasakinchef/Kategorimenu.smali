.class public Lcom/fildzah/apk/dimasakinchef/Kategorimenu;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Kategorimenu.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public next(Landroid/view/View;)V
    .locals 1

    .line 18
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/fildzah/apk/dimasakinchef/Detailkategori;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 19
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Kategorimenu;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 13
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0027

    .line 14
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Kategorimenu;->setContentView(I)V

    return-void
.end method
