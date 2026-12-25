.class Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;
.super Ljava/lang/Object;
.source "Fragmentcustom.java"

# interfaces
.implements Lcom/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigationItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 34
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x7f0a014a

    if-eq p1, v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "Sorry,under development"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 45
    :pswitch_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 39
    :pswitch_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 42
    :pswitch_2
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    const/4 p1, 0x0

    goto :goto_1

    .line 36
    :cond_0
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-direct {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;-><init>()V

    .line 47
    :goto_1
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom$1;->this$0:Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/test/Fragmentcustom;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const v1, 0x7f0a0101

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x7f0a0054
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
