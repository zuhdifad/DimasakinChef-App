.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;
.super Landroid/widget/ArrayAdapter;
.source "dashboarddumy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyCustomAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;",
        ">;"
    }
.end annotation


# instance fields
.field private countryList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;


# direct methods
.method public constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;",
            ">;)V"
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    .line 312
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 313
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->countryList:Ljava/util/ArrayList;

    .line 314
    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 306
    iget-object p0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->countryList:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 329
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroidx/fragment/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0d0048

    const/4 v0, 0x0

    .line 331
    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 333
    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;)V

    const v0, 0x7f0a009e

    .line 334
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;->code:Landroid/widget/TextView;

    const v0, 0x7f0a008c

    .line 335
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;->name:Landroid/widget/CheckBox;

    .line 336
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 338
    iget-object v0, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;->name:Landroid/widget/CheckBox;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$1;

    invoke-direct {v1, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 351
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;

    .line 354
    :goto_0
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->countryList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    .line 356
    iget-object v0, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;->name:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object v0, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;->name:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->isSelected()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 358
    iget-object p3, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$ViewHolder;->name:Landroid/widget/CheckBox;

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    return-object p2
.end method
