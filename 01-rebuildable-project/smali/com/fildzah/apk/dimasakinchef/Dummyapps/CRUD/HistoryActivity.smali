.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;
.super Landroidx/fragment/app/Fragment;
.source "HistoryActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;
    }
.end annotation


# instance fields
.field adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field bahan:Ljava/lang/String;

.field dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

.field list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;",
            ">;"
        }
    .end annotation
.end field

.field menu:Ljava/lang/String;

.field qty:Ljava/lang/String;

.field recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field stts:Ljava/lang/String;

.field totl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->list:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0d0024

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 38
    new-instance p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    const p2, 0x7f0a01c3

    .line 39
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 40
    new-instance p3, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p3, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 41
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p3, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {p3}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    return-object p1
.end method

.method public onResume()V
    .locals 3

    .line 47
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 48
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;->getAll()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->list:Ljava/util/List;

    .line 49
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->list:Ljava/util/List;

    invoke-direct {v0, p0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity$ListAdapter;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    .line 50
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/HistoryActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method
