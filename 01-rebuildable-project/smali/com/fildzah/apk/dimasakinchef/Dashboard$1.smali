.class Lcom/fildzah/apk/dimasakinchef/Dashboard$1;
.super Ljava/lang/Object;
.source "Dashboard.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dashboard;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

.field final synthetic val$a:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dashboard;Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->val$a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Addd()V
    .locals 2

    .line 269
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 270
    invoke-virtual {v0, v1}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1AddEmployee;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method static synthetic access$100(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;)V
    .locals 0

    .line 124
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->Addd()V

    return-void
.end method

.method private show()V
    .locals 11

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 153
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v2}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 154
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v2}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0d0033

    const/4 v4, 0x0

    .line 156
    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f080069

    .line 157
    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 158
    new-instance v3, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;

    iget-object v4, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v4}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 160
    new-instance v4, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1;

    invoke-direct {v4, p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;)V

    const-string v5, "Masukan Ke Keranjang"

    invoke-virtual {v1, v5, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 192
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    const v4, 0x7f0a01c2

    .line 194
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    .line 196
    new-instance v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v5, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v5}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 198
    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 199
    iget-object v3, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {v3}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v3

    .line 201
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 203
    new-instance v10, Lcom/android/volley/toolbox/JsonObjectRequest;

    new-instance v8, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;

    invoke-direct {v8, p0, v0, v2}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;Ljava/util/ArrayList;Landroidx/recyclerview/widget/RecyclerView;)V

    new-instance v9, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$3;

    invoke-direct {v9, p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1$3;-><init>(Lcom/fildzah/apk/dimasakinchef/Dashboard$1;)V

    const/4 v5, 0x0

    const-string v6, "http://192.168.1.16/dimasakin_chef/show/showbahan_makanan.php"

    const/4 v7, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 235
    invoke-virtual {v3, v10}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    const/4 v0, 0x0

    .line 236
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 237
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 128
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dashboard;->layout:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 130
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dashboard;->menumodels:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    .line 131
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getMenu()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/fildzah/apk/dimasakinchef/Dashboard;->item:Ljava/lang/String;

    .line 132
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getId()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/fildzah/apk/dimasakinchef/Dashboard;->idmenu:Ljava/lang/String;

    .line 133
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getHarga()I

    move-result p1

    iput p1, p2, Lcom/fildzah/apk/dimasakinchef/Dashboard;->harga:I

    .line 134
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "no2 = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget p2, p2, Lcom/fildzah/apk/dimasakinchef/Dashboard;->harga:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FadeMove"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dashboard;

    iget p2, p1, Lcom/fildzah/apk/dimasakinchef/Dashboard;->harga:I

    invoke-static {p1, p2}, Lcom/fildzah/apk/dimasakinchef/Dashboard;->access$000(Lcom/fildzah/apk/dimasakinchef/Dashboard;I)V

    .line 142
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dashboard$1;->show()V

    return-void
.end method
