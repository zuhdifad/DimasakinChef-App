.class public Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;
.super Landroid/widget/ArrayAdapter;
.source "Adapterpesanan.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;",
        ">;"
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field listdata:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;",
            ">;"
        }
    .end annotation
.end field

.field resource:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;",
            ">;)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 25
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;->listdata:Ljava/util/ArrayList;

    .line 26
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;->context:Landroid/content/Context;

    .line 27
    iput p2, p0, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;->resource:I

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 34
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0d0082

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 35
    invoke-virtual {p2, p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 37
    :cond_0
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Adapter/Adapterpesanan;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;

    const p3, 0x7f0a018b

    .line 38
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x7f0a018c

    .line 39
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0a0198

    .line 40
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 45
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->getNama_customer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->getNama_masakan()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->getBahan_makanan()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
