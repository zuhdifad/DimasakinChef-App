.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;
.super Ljava/lang/Object;
.source "ListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

.field final synthetic val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private appInstall()Z
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "com.whatsapp"

    .line 138
    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 116
    invoke-static {}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "total2 = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v2, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->no:I

    add-int/lit8 v3, v2, -0x1

    iput v3, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->no:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->dbpesan:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->menu:Ljava/lang/String;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v2, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->bahan:Ljava/lang/String;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getStatus()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v4, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->nma:Ljava/lang/String;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v5, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->a:I

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v6, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->currentDate:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/Databasepesan;->insertData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 118
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Haloo saya   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\nDari DimasakinChef ingin dimasakin\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->no:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " menu : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->menu:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\nBerikut bahan yang saya punya : \n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->bahan:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->judul:Ljava/lang/String;

    .line 121
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->appInstall()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 123
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.whatsapp.com/send?phone=+6289654615801&text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->judul:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 125
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 127
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    const/4 v0, 0x0

    const-string v1, "app not install"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
