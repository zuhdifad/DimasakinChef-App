.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListHolder"
.end annotation


# instance fields
.field bahan:Landroid/widget/TextView;

.field menu:Landroid/widget/TextView;

.field status:Landroid/widget/TextView;

.field tgl:Landroid/widget/TextView;

.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

.field total:Landroid/widget/TextView;

.field updt:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;Landroid/view/View;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    .line 159
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f0a018c

    .line 160
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->menu:Landroid/widget/TextView;

    const p1, 0x7f0a0198

    .line 161
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->bahan:Landroid/widget/TextView;

    const p1, 0x7f0a018b

    .line 162
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->tgl:Landroid/widget/TextView;

    const p1, 0x7f0a023a

    .line 163
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->total:Landroid/widget/TextView;

    const p1, 0x7f0a0209

    .line 164
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->status:Landroid/widget/TextView;

    const p1, 0x7f0a007d

    .line 165
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter$ListHolder;->updt:Landroid/widget/Button;

    return-void
.end method
