.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;
.super Landroidx/fragment/app/Fragment;
.source "dashboarddumy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;
    }
.end annotation


# static fields
.field private static final KEY_NAME:Ljava/lang/String; = "keyname"

.field private static final SHARED_PREF_NAME:Ljava/lang/String; = "mysharedpref"

.field public static add:Z = true


# instance fields
.field AlertDialogItems:[Ljava/lang/String;

.field ListViewItems:[Ljava/lang/String;

.field private final ad1:Landroid/view/View$OnClickListener;

.field alertdialogbuilder:Landroidx/appcompat/app/AlertDialog$Builder;

.field bahan:Ljava/lang/String;

.field bayar:Landroid/widget/TextView;

.field check:Landroid/widget/Button;

.field count:I

.field dataAdapter:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

.field dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

.field listView:Landroid/widget/ListView;

.field logout:Landroid/widget/ImageView;

.field lv:Landroid/widget/ListView;

.field menu:Ljava/lang/String;

.field myArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;",
            ">;"
        }
    .end annotation
.end field

.field nama:Landroid/widget/TextView;

.field private final pesn:Landroid/view/View$OnClickListener;

.field shBahan:Landroid/widget/TextView;

.field shChef:Landroid/widget/TextView;

.field shMenu:Landroid/widget/TextView;

.field shStts:Landroid/widget/TextView;

.field show:Landroid/widget/RelativeLayout;

.field sparseBooleanArray:Landroid/util/SparseBooleanArray;

.field sum:I

.field totalpesan:I

.field totl:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 11

    .line 33
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->dataAdapter:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

    const-string v1, "ListView ITEM-1"

    const-string v2, "ListView ITEM-2"

    const-string v3, "ListView ITEM-3"

    const-string v4, "ListView ITEM-4"

    const-string v5, "ListView ITEM-5"

    const-string v6, "ListView ITEM-6"

    const-string v7, "ListView ITEM-7"

    const-string v8, "ListView ITEM-8"

    const-string v9, "ListView ITEM-9"

    const-string v10, "ListView ITEM-10"

    .line 40
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->ListViewItems:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->count:I

    const-string v1, "Bawang Merah"

    const-string v2, "Bawang Putih"

    const-string v3, "Garam"

    const-string v4, "Gula"

    const-string v5, "Bumbu Dapur"

    const-string v6, "Penyedap Rasa"

    const-string v7, "Cabai"

    .line 87
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->AlertDialogItems:[Ljava/lang/String;

    .line 282
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->ad1:Landroid/view/View$OnClickListener;

    .line 293
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$3;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->pesn:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 8

    const p3, 0x7f0d001f

    const/4 v0, 0x0

    .line 97
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a0145

    .line 99
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->listView:Landroid/widget/ListView;

    const p2, 0x7f0a0130

    .line 100
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->totl:Landroid/widget/TextView;

    const p2, 0x7f0a010f

    .line 101
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->bayar:Landroid/widget/TextView;

    const p2, 0x7f0a006d

    .line 102
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shBahan:Landroid/widget/TextView;

    const p2, 0x7f0a0161

    .line 103
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shMenu:Landroid/widget/TextView;

    const p2, 0x7f0a0209

    .line 104
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shStts:Landroid/widget/TextView;

    const p2, 0x7f0a013a

    .line 105
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->show:Landroid/widget/RelativeLayout;

    const p2, 0x7f0a0090

    .line 106
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shChef:Landroid/widget/TextView;

    .line 107
    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    .line 108
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    .line 109
    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Tumis Kangkung"

    const-string v2, "Easy Food"

    const/16 v3, 0x157c

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Oseng Kacang Panjang"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Tempe Orek"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sayur Tahu"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Perkedel"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sapo Tahu"

    const-string v4, "Medium Food"

    const/16 v5, 0x1b58

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Bihun Goreng"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Capcay"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Bakwan Jagung"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Tempe Mendoan"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Telur Balado"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Terong Balado"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Kentang Balado"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Tongkol Balado"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Ayam Goreng"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Rendang"

    const-string v6, "Expert Food"

    const/16 v7, 0x3a98

    invoke-direct {p3, v1, v6, v7}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Bebek Goreng"

    invoke-direct {p3, v1, v6, v7}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Ayam Asam manis"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Pepes Ayam"

    invoke-direct {p3, v1, v6, v7}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Pepes Tahu"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sayur Sop"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sayur Asem"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sayur Lodeh"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sayur Bayam"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Sayur Tige"

    invoke-direct {p3, v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Gulai Daging Sapi"

    invoke-direct {p3, v1, v6, v7}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Soto Ayam"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Soto Daging Santan"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Tongseng Daging Sapi"

    invoke-direct {p3, v1, v6, v7}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Ayam teriyaki"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    const-string v1, " Tongseng Daging Ayam"

    invoke-direct {p3, v1, v4, v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    invoke-direct {p2, p3, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;)V

    .line 142
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->listView:Landroid/widget/ListView;

    invoke-virtual {p3, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p2, 0x7f0a01a6

    .line 143
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->logout:Landroid/widget/ImageView;

    .line 144
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->ad1:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a008f

    .line 145
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->check:Landroid/widget/Button;

    .line 146
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->pesn:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0189

    .line 147
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->nama:Landroid/widget/TextView;

    .line 148
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string p3, "mysharedpref"

    invoke-virtual {p2, p3, v0}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string p3, "keyname"

    const/4 v0, 0x0

    .line 149
    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 152
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->nama:Landroid/widget/TextView;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    :cond_0
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->listView:Landroid/widget/ListView;

    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    invoke-direct {p3, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;)V

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-object p1
.end method
