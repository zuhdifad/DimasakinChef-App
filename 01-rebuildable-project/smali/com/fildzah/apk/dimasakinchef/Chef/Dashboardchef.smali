.class public Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Dashboardchef.java"


# static fields
.field public static final EXTRA_BAHAN:Ljava/lang/String; = "nama_masakan"

.field public static final EXTRA_NAMA:Ljava/lang/String; = "nama"


# instance fields
.field EmailHolder:Ljava/lang/String;

.field EmailShow:Landroid/widget/TextView;

.field LogOut:Landroid/widget/Button;

.field add1:Landroid/widget/ImageView;

.field add2:Landroid/widget/ImageView;

.field add3:Landroid/widget/ImageView;

.field id:Ljava/lang/String;

.field idmenu:Ljava/lang/String;

.field item:Ljava/lang/String;

.field listView:Landroid/widget/ListView;

.field logout:Landroid/widget/ImageView;

.field menumodels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;"
        }
    .end annotation
.end field

.field modelpesanans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;",
            ">;"
        }
    .end annotation
.end field

.field nma:Landroid/widget/TextView;

.field role:Ljava/lang/String;

.field sharedpreferences:Landroid/content/SharedPreferences;

.field private sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

.field username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private showpesanan()V
    .locals 5

    .line 98
    new-instance v0, Lcom/android/volley/toolbox/StringRequest;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;

    invoke-direct {v1, p0}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;)V

    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$3;

    invoke-direct {v2, p0}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$3;-><init>(Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;)V

    const/4 v3, 0x0

    const-string v4, "http://172.16.8.197/dimasakin_chef/show/showpesanan.php"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/volley/toolbox/StringRequest;-><init>(ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 127
    invoke-static {p0}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    .line 128
    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 58
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d001e

    .line 59
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->setContentView(I)V

    .line 61
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "nama"

    .line 62
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "role"

    .line 63
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    const p1, 0x7f0a0146

    .line 65
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->listView:Landroid/widget/ListView;

    .line 66
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->modelpesanans:Ljava/util/ArrayList;

    const p1, 0x7f0a0189

    .line 69
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->nma:Landroid/widget/TextView;

    const-string p1, "CurrentUser"

    const/4 v2, 0x0

    .line 70
    invoke-virtual {p0, p1, v2}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v3, 0x0

    .line 71
    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->username:Ljava/lang/String;

    .line 72
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->nma:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "CurrentChef"

    .line 73
    invoke-virtual {p0, p1, v2}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "Chef"

    .line 74
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->role:Ljava/lang/String;

    .line 76
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->showpesanan()V

    const p1, 0x7f0a01a6

    .line 78
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;->logout:Landroid/widget/ImageView;

    .line 79
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Chef/Dashboardchef;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
