.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;",
        ">;"
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;


# direct methods
.method public constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;",
            ">;)V"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 58
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->context:Landroid/content/Context;

    .line 59
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->list:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 53
    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;

    invoke-virtual {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;I)V
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;

    .line 71
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->menu:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getMenu()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->bahan:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getBahan()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->tgl:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getTgl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->status:Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getStatus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->total:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Rp. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getTotal()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Order"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->status:Landroid/widget/TextView;

    const v1, -0xff0100

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 79
    :cond_0
    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cook"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 80
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->status:Landroid/widget/TextView;

    const v1, -0xff0001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    :cond_1
    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Selesai"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 82
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->status:Landroid/widget/TextView;

    const v1, -0xffff01

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 83
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->updt:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 86
    :cond_2
    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->updt:Landroid/widget/Button;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;

    invoke-direct {v1, p0, p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->status:Landroid/widget/TextView;

    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$2;

    invoke-direct {p2, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 53
    invoke-virtual {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;
    .locals 2

    .line 64
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d0082

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 65
    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;

    invoke-direct {p2, p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;Landroid/view/View;)V

    return-object p2
.end method
