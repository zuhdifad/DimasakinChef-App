.class public Lcom/fildzah/apk/dimasakinchef/fragment;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "fragment.java"


# instance fields
.field private homeFragment:Lcom/fildzah/apk/dimasakinchef/Dashboard;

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

    .line 15
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 16
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-direct {v0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    return-void
.end method

.method private changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 2

    .line 65
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/fragment;->clearActiveMenu()V

    const v0, 0x7f060033

    .line 66
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 67
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 69
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/fragment;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    .line 70
    invoke-virtual {p2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    const p3, 0x7f0a00ff

    .line 71
    invoke-virtual {p2, p3, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 72
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private clearActiveMenu()V
    .locals 3

    .line 77
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->icMenuHome:Landroid/widget/ImageView;

    const v1, 0x7f060032

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 78
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->lblMenuHome:Landroid/widget/TextView;

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method


# virtual methods
.method public menuNavigationClick(Landroid/view/View;)V
    .locals 2

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x0

    const-string v1, "Sorry,under development"

    packed-switch p1, :pswitch_data_0

    return-void

    .line 54
    :pswitch_0
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 45
    :pswitch_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->icMenuHome:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->lblMenuHome:Landroid/widget/TextView;

    invoke-direct {p0, p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/fragment;->changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    goto :goto_0

    .line 51
    :pswitch_2
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 48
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

    .line 28
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0022

    .line 29
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/fragment;->setContentView(I)V

    const p1, 0x7f0a0118

    .line 30
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/fragment;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->icMenuHome:Landroid/widget/ImageView;

    const p1, 0x7f0a0136

    .line 36
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/fragment;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->lblMenuHome:Landroid/widget/TextView;

    .line 40
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->homeFragment:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/fragment;->icMenuHome:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1, p1}, Lcom/fildzah/apk/dimasakinchef/fragment;->changeFragment(Landroidx/fragment/app/Fragment;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    return-void
.end method
