.class public Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SingleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private employees:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->context:Landroid/content/Context;

    .line 25
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getAll()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getSelected()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;"
        }
    .end annotation

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 86
    :goto_0
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 87
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-virtual {v2}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->isCheckbox()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 88
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 18
    check-cast p1, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;I)V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-virtual {p1, p2}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->bind(Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;
    .locals 2

    .line 37
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d004a

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 38
    new-instance p2, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;-><init>(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setEmployees(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;",
            ">;)V"
        }
    .end annotation

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->employees:Ljava/util/ArrayList;

    .line 31
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;->notifyDataSetChanged()V

    return-void
.end method
