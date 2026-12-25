.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;
.super Landroid/widget/BaseAdapter;
.source "ListAdapterdum.java"


# instance fields
.field private inflater:Landroid/view/LayoutInflater;

.field private myList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;",
            ">;"
        }
    .end annotation
.end field

.field private parentActivity:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->parentActivity:Landroid/app/Activity;

    .line 25
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->myList:Ljava/util/ArrayList;

    const-string p2, "layout_inflater"

    .line 27
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->myList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->myList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 50
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->inflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0d007b

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_0
    const p3, 0x7f0a0233

    .line 52
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v0, 0x7f0a020c

    .line 53
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0a010e

    .line 54
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 55
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/ListAdapterdum;->myList:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Rp. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getHarga()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getMenu()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 58
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getKategori()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getKategori()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getKategori()Ljava/lang/String;

    move-result-object p3

    const-string v1, "Easy Food"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const p3, -0xffff01

    .line 61
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 62
    :cond_1
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getKategori()Ljava/lang/String;

    move-result-object p3

    const-string v1, "Medium Food"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const p3, -0xff01

    .line 63
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    :cond_2
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getKategori()Ljava/lang/String;

    move-result-object p1

    const-string p3, "Expert Food"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/high16 p1, -0x1000000

    .line 65
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    return-object p2
.end method
