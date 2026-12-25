.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ListActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;
    }
.end annotation


# static fields
.field private static final KEY_NAME:Ljava/lang/String; = "keyname"

.field private static final SHARED_PREF_NAME:Ljava/lang/String; = "mysharedpref"

.field private static final TAG:Ljava/lang/String; = "com.fildzah.apk.dimasakinchef.Dummyapps.CRUD.ListActivity"


# instance fields
.field a:I

.field adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field bahan:Ljava/lang/String;

.field currentDate:Ljava/lang/String;

.field dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

.field dbpesan:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

.field i:I

.field j:I

.field judul:Ljava/lang/String;

.field lists:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;",
            ">;"
        }
    .end annotation
.end field

.field menu:Ljava/lang/String;

.field modelpesans:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;",
            ">;"
        }
    .end annotation
.end field

.field name:Ljava/lang/String;

.field nma:Ljava/lang/String;

.field no:I

.field recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field total:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->lists:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 49
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0028

    .line 50
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->setContentView(I)V

    .line 51
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    invoke-direct {p1, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    .line 52
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    invoke-direct {p1, p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->dbpesan:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    const p1, 0x7f0a01c3

    .line 53
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const p1, 0x7f0a023b

    .line 54
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->total:Landroid/widget/TextView;

    .line 56
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/4 v0, 0x0

    .line 57
    invoke-static {v0}, Ljava/text/DateFormat;->getDateInstance(I)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->currentDate:Ljava/lang/String;

    .line 58
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 59
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {v1}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    const-string p1, "mysharedpref"

    .line 60
    invoke-virtual {p0, p1, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "keyname"

    const/4 v1, 0x0

    .line 61
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->name:Ljava/lang/String;

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 66
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 67
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;->getAll()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->lists:Ljava/util/List;

    .line 68
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->lists:Ljava/util/List;

    invoke-direct {v0, p0, p0, v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->adapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    .line 69
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method
