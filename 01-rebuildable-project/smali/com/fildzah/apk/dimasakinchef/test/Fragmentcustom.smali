.class public Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Fragmentcustom.java"


# instance fields
.field private homeFragment:Lcom/fildzah/apk/dimasakinchef/Dashboard;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 17
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 21
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0023

    .line 22
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;->setContentView(I)V

    const p1, 0x7f0a00af

    .line 24
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;

    const/high16 v0, 0x7f0e0000

    .line 25
    invoke-virtual {p1, v0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->inflateMenu(I)V

    .line 29
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-direct {v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;-><init>()V

    const v2, 0x7f0a0101

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 30
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;-><init>(Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;)V

    invoke-virtual {p1, v0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->setOnNavigationItemSelectedListener(Lcom/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener;)V

    return-void
.end method
