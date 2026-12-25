.class public Lcom/fildzah/apk/dimasakinchef/Dashboard;
.super Landroidx/fragment/app/Fragment;
.source "Dashboard.java"


# static fields
.field public static final EXTRA_BAHAN:Ljava/lang/String; = "nama_masakan"

.field public static final EXTRA_NAMA:Ljava/lang/String; = "nama"


# instance fields
.field EmailHolder:Ljava/lang/String;

.field LogOut:Landroid/widget/Button;

.field private final ad1:Landroid/view/View$OnClickListener;

.field add1:Landroid/widget/ImageView;

.field add2:Landroid/widget/ImageView;

.field add3:Landroid/widget/ImageView;

.field count:I

.field harga:I

.field hargatotal:Landroid/widget/TextView;

.field hrg:Landroid/widget/TextView;

.field id:Ljava/lang/String;

.field idmenu:Ljava/lang/String;

.field item:Ljava/lang/String;

.field layout:Landroid/widget/LinearLayout;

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

.field nma:Landroid/widget/TextView;

.field sharedpreferences:Landroid/content/SharedPreferences;

.field private sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

.field sum:Ljava/lang/String;

.field totalpc:Landroid/widget/TextView;

.field totl:Ljava/lang/String;

.field username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->count:I

    .line 332
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$4;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$4;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->ad1:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/Dashboard;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->hitung(I)V

    return-void
.end method

.method private hitung(I)V
    .locals 3

    .line 281
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->count:I

    add-int/lit8 v0, p1, 0x0

    add-int/2addr v0, p1

    .line 288
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "FadeMove"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->hargatotal:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->totalpc:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showmenu()V
    .locals 5

    .line 296
    new-instance v0, Lcom/android/volley/toolbox/StringRequest;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;

    invoke-direct {v1, p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard;)V

    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Dashboard$3;

    invoke-direct {v2, p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$3;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard;)V

    const/4 v3, 0x0

    const-string v4, "http://192.168.1.16/dimasakin_chef/show/showdata_menu.php"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/volley/toolbox/StringRequest;-><init>(ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 326
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    .line 327
    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5

    const p3, 0x7f0d001d

    const/4 v0, 0x0

    .line 78
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a01ee

    .line 79
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/daimajia/slider/library/SliderLayout;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

    .line 81
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    const-string p3, "nama"

    .line 82
    invoke-virtual {p2, p3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const v1, 0x7f0a010f

    .line 84
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->hargatotal:Landroid/widget/TextView;

    const v1, 0x7f0a0189

    .line 87
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->nma:Landroid/widget/TextView;

    const v1, 0x7f0a013a

    .line 88
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->layout:Landroid/widget/LinearLayout;

    const v1, 0x7f0a0130

    .line 89
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->totalpc:Landroid/widget/TextView;

    const v1, 0x7f0a010e

    .line 90
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->hrg:Landroid/widget/TextView;

    const v1, 0x7f0a01a6

    .line 91
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->logout:Landroid/widget/ImageView;

    .line 92
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->ad1:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "CurrentUser"

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 94
    invoke-interface {v0, p3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->username:Ljava/lang/String;

    .line 95
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->nma:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    const-string v0, "Referensi makanan 1"

    const-string v1, "https://asset.kompas.com/crops/nyypamW1iUi5p37VrU_VsJq6zyI=/0x0:780x520/750x500/data/photo/2020/10/14/5f85efda3a75f.jpg"

    .line 99
    invoke-virtual {p3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Referensi makanan 2"

    const-string v1, "https://asset-a.grid.id/crop/70x46:630x418/945x630/photo/2021/12/27/sauteed-tempehjpg-20211227111918.jpg"

    .line 100
    invoke-virtual {p3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Referensi makanan 3"

    const-string v1, "https://t-2.tstatic.net/medan/foto/bank/images/resep-sop-bakso-emplung-jagung-enak.jpg"

    .line 101
    invoke-virtual {p3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Referensi makanan 4"

    const-string v1, "https://asset.kompas.com/crops/-MuY3_Cn0uOaZ1hvjmlV-UpjhpQ=/0x0:845x563/750x500/data/photo/2021/03/24/605ace631d3ff.jpg"

    .line 102
    invoke-virtual {p3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Referensi makanan 5"

    const-string v1, "https://img-global.cpcdn.com/recipes/630260a81591df78/751x532cq70/ayam-saus-asam-manis-nanas-foto-resep-utama.jpg"

    .line 103
    invoke-virtual {p3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    invoke-virtual {p3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 106
    new-instance v2, Lcom/daimajia/slider/library/SliderTypes/TextSliderView;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/daimajia/slider/library/SliderTypes/TextSliderView;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v2, v1}, Lcom/daimajia/slider/library/SliderTypes/TextSliderView;->description(Ljava/lang/String;)Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;

    move-result-object v3

    .line 110
    invoke-virtual {p3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;->image(Ljava/lang/String;)Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;

    move-result-object v3

    sget-object v4, Lcom/daimajia/slider/library/SliderTypes/BaseSliderView$ScaleType;->CenterCrop:Lcom/daimajia/slider/library/SliderTypes/BaseSliderView$ScaleType;

    .line 111
    invoke-virtual {v3, v4}, Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;->setScaleType(Lcom/daimajia/slider/library/SliderTypes/BaseSliderView$ScaleType;)Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;

    .line 113
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v2, v3}, Lcom/daimajia/slider/library/SliderTypes/TextSliderView;->bundle(Landroid/os/Bundle;)Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;

    .line 114
    invoke-virtual {v2}, Lcom/daimajia/slider/library/SliderTypes/TextSliderView;->getBundle()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "extra"

    .line 115
    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

    invoke-virtual {v1, v2}, Lcom/daimajia/slider/library/SliderLayout;->addSlider(Lcom/daimajia/slider/library/SliderTypes/BaseSliderView;)V

    goto :goto_0

    .line 118
    :cond_0
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

    sget-object v0, Lcom/daimajia/slider/library/SliderLayout$Transformer;->Accordion:Lcom/daimajia/slider/library/SliderLayout$Transformer;

    invoke-virtual {p3, v0}, Lcom/daimajia/slider/library/SliderLayout;->setPresetTransformer(Lcom/daimajia/slider/library/SliderLayout$Transformer;)V

    .line 119
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

    sget-object v0, Lcom/daimajia/slider/library/SliderLayout$PresetIndicators;->Left_Top:Lcom/daimajia/slider/library/SliderLayout$PresetIndicators;

    invoke-virtual {p3, v0}, Lcom/daimajia/slider/library/SliderLayout;->setPresetIndicator(Lcom/daimajia/slider/library/SliderLayout$PresetIndicators;)V

    .line 120
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

    new-instance v0, Lcom/daimajia/slider/library/Animations/DescriptionAnimation;

    invoke-direct {v0}, Lcom/daimajia/slider/library/Animations/DescriptionAnimation;-><init>()V

    invoke-virtual {p3, v0}, Lcom/daimajia/slider/library/SliderLayout;->setCustomAnimation(Lcom/daimajia/slider/library/Animations/BaseAnimationInterface;)V

    .line 121
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->sliderLayout:Lcom/daimajia/slider/library/SliderLayout;

    const-wide/16 v0, 0xfa0

    invoke-virtual {p3, v0, v1}, Lcom/daimajia/slider/library/SliderLayout;->setDuration(J)V

    const p3, 0x7f0a0145

    .line 123
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ListView;

    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->listView:Landroid/widget/ListView;

    .line 124
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;

    invoke-direct {v0, p0, p2}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 274
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard;->menumodels:Ljava/util/ArrayList;

    .line 275
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->showmenu()V

    return-object p1
.end method
