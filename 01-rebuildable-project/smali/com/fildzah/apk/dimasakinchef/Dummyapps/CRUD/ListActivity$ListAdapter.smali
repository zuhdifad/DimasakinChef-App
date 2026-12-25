.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;",
        ">;"
    }
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;


# direct methods
.method public constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;",
            ">;)V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 77
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->context:Landroid/content/Context;

    .line 78
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 72
    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;

    invoke-virtual {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;I)V
    .locals 7

    .line 89
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    .line 90
    iget-object v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->nama:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getMenu()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->bahan:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getBahan()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->update:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getStatus()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->delete:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Rp."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getTotal()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    const/4 v2, 0x0

    iput v2, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->a:I

    .line 95
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iput v2, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->i:I

    :goto_0
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->i:I

    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_0

    .line 96
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v4, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->a:I

    iget-object v5, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    iget-object v6, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v6, v6, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->i:I

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-virtual {v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getTotal()I

    move-result v5

    add-int/2addr v4, v5

    iput v4, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->a:I

    .line 95
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v4, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->i:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->i:I

    goto :goto_0

    .line 98
    :cond_0
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->total:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v3, v3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->a:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    const-string v3, ""

    iput-object v3, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->bahan:Ljava/lang/String;

    const/4 v1, 0x0

    .line 100
    :goto_1
    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_1

    .line 101
    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getBahan()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->bahan:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 103
    :cond_1
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iput-object v3, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->menu:Ljava/lang/String;

    .line 104
    :goto_2
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_2

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v5, v4, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->menu:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-virtual {v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getMenu()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->menu:Ljava/lang/String;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 108
    :cond_2
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    add-int/lit8 p2, p2, 0x1

    iput p2, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->no:I

    .line 109
    invoke-static {}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->access$000()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "totl3 = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->no:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->nma:Ljava/lang/String;

    .line 112
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    const v1, 0x7f0a01b7

    invoke-virtual {p2, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 113
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;

    invoke-direct {v1, p0, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->update:Landroid/widget/TextView;

    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;

    invoke-direct {p2, p0, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 72
    invoke-virtual {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;
    .locals 2

    .line 83
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d0049

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 84
    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;

    invoke-direct {p2, p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;Landroid/view/View;)V

    return-object p2
.end method
