.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "fragmentdumy.java"


# instance fields
.field private aboutFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

.field private homeFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

.field private icMenuAccount:Landroid/widget/ImageView;

.field private icMenuAdd:Landroid/widget/ImageView;

.field private icMenuHome:Landroid/widget/ImageView;

.field private icMenuList:Landroid/widget/ImageView;

.field private icMenuTask:Landroid/widget/ImageView;

.field private lblAddMenu:Landroid/widget/TextView;

.field private lblList:Landroid/widget/TextView;

.field private lblMenuAccount:Landroid/widget/TextView;

.field private lblMenuHome:Landroid/widget/TextView;

.field private lblMenuTask:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 19
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    .line 20
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->aboutFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    return-void
.end method

.method private changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 2

    .line 68
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->clearActiveMenu()V

    const v0, 0x7f060033

    .line 69
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 70
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 72
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    .line 73
    invoke-virtual {p2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    const p3, 0x7f0a00ff

    .line 74
    invoke-virtual {p2, p3, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 75
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private clearActiveMenu()V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuHome:Landroid/widget/ImageView;

    const v1, 0x7f060032

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 81
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblMenuHome:Landroid/widget/TextView;

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 83
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuList:Landroid/widget/ImageView;

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 88
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblList:Landroid/widget/TextView;

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method


# virtual methods
.method public menuNavigationClick(Landroid/view/View;)V
    .locals 2

    .line 46
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x0

    const-string v1, "Sorry,under development"

    packed-switch p1, :pswitch_data_0

    return-void

    .line 57
    :pswitch_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->aboutFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuList:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblList:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    goto :goto_0

    .line 48
    :pswitch_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuHome:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblMenuHome:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    goto :goto_0

    .line 54
    :pswitch_2
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 51
    :pswitch_3
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0a0162
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 31
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0022

    .line 32
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->setContentView(I)V

    const p1, 0x7f0a0118

    .line 33
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuHome:Landroid/widget/ImageView;

    const p1, 0x7f0a0119

    .line 37
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuList:Landroid/widget/ImageView;

    const p1, 0x7f0a0136

    .line 39
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblMenuHome:Landroid/widget/TextView;

    const p1, 0x7f0a0137

    .line 42
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblList:Landroid/widget/TextView;

    .line 43
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->icMenuHome:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->lblMenuHome:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/fragmentdumy;->changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    return-void
.end method
