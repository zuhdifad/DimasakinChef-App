.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListHolder"
.end annotation


# instance fields
.field bahan:Landroid/widget/TextView;

.field delete:Landroid/widget/TextView;

.field nama:Landroid/widget/TextView;

.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

.field update:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;Landroid/view/View;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    .line 190
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f0a0248

    .line 191
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->nama:Landroid/widget/TextView;

    const p1, 0x7f0a0247

    .line 192
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->bahan:Landroid/widget/TextView;

    const p1, 0x7f0a007d

    .line 193
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->update:Landroid/widget/TextView;

    const p1, 0x7f0a007a

    .line 194
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;->delete:Landroid/widget/TextView;

    return-void
.end method
