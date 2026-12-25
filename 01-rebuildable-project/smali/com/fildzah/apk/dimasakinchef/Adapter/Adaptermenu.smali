.class public Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;
.super Landroid/widget/ArrayAdapter;
.source "Adaptermenu.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
        ">;"
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field listdata:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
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
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 26
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;->listdata:Ljava/util/ArrayList;

    .line 27
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;->context:Landroid/content/Context;

    .line 28
    iput p2, p0, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;->resource:I

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 35
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0d004c

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 36
    invoke-virtual {p2, p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 38
    :cond_0
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Adapter/Adaptermenu;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    const p3, 0x7f0a0161

    .line 39
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x7f0a0133

    .line 40
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0a0199

    .line 41
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0a010e

    .line 42
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 45
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getMenu()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getId()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getKategori()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getKategori()Ljava/lang/String;

    move-result-object p3

    const-string v1, "Easy Food"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const p3, -0xffff01

    .line 49
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 50
    :cond_1
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getKategori()Ljava/lang/String;

    move-result-object p3

    const-string v1, "Medium Food"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const p3, -0xff01

    .line 51
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    :cond_2
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getKategori()Ljava/lang/String;

    move-result-object p3

    const-string v1, "Expert Food"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    const/high16 p3, -0x1000000

    .line 53
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    :cond_3
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Rp."

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getHarga()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
