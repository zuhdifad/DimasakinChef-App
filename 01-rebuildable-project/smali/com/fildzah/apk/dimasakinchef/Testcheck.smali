.class public Lcom/fildzah/apk/dimasakinchef/Testcheck;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Testcheck.java"


# instance fields
.field a:Ljava/lang/String;

.field bahan:Ljava/lang/String;

.field judul:Ljava/lang/String;

.field private message:Landroid/widget/EditText;

.field send:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/Testcheck;)Landroid/widget/EditText;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck;->message:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/fildzah/apk/dimasakinchef/Testcheck;)Z
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->appInstall()Z

    move-result p0

    return p0
.end method

.method private appInstall()Z
    .locals 3

    .line 53
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "com.whatsapp"

    .line 56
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
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 24
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0088

    .line 25
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->setContentView(I)V

    const p1, 0x7f0a00de

    .line 27
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck;->message:Landroid/widget/EditText;

    const p1, 0x7f0a0167

    .line 28
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck;->send:Landroid/widget/LinearLayout;

    .line 29
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "data1"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck;->a:Ljava/lang/String;

    .line 30
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "nama_masakan"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck;->bahan:Ljava/lang/String;

    .line 32
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck;->send:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Testcheck;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
