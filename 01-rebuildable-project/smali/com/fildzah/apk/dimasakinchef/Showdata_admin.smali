.class public Lcom/fildzah/apk/dimasakinchef/Showdata_admin;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Showdata_admin.java"


# instance fields
.field fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field listView:Landroid/widget/ListView;

.field modeldata:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;",
            ">;"
        }
    .end annotation
.end field

.field textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private getshow()V
    .locals 5

    .line 61
    new-instance v0, Lcom/android/volley/toolbox/StringRequest;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;

    invoke-direct {v1, p0}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Showdata_admin;)V

    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$3;

    invoke-direct {v2, p0}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$3;-><init>(Lcom/fildzah/apk/dimasakinchef/Showdata_admin;)V

    const/4 v3, 0x0

    const-string v4, "http://192.168.1.14/dimasakin_chef/showadmin.php"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/volley/toolbox/StringRequest;-><init>(ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 88
    invoke-static {p0}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    .line 89
    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 38
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0035

    .line 39
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->setContentView(I)V

    const p1, 0x7f0a0147

    .line 41
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->listView:Landroid/widget/ListView;

    .line 42
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->modeldata:Ljava/util/ArrayList;

    const p1, 0x7f0a00f1

    .line 43
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 44
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Showdata_admin;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a01e9

    .line 51
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->textView:Landroid/widget/TextView;

    .line 53
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "data1"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 54
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bahan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Tag"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Showdata_admin;->getshow()V

    return-void
.end method
