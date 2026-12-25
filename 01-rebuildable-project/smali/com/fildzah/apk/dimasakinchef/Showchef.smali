.class public Lcom/fildzah/apk/dimasakinchef/Showchef;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Showchef.java"


# instance fields
.field a:Ljava/lang/String;

.field bahan:Ljava/lang/String;

.field judul:Ljava/lang/String;

.field listView:Landroid/widget/ListView;

.field private message:Landroid/widget/EditText;

.field nma:Ljava/lang/String;

.field profilemodels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;",
            ">;"
        }
    .end annotation
.end field

.field send:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/Showchef;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->postpesenan()V

    return-void
.end method

.method static synthetic access$100(Lcom/fildzah/apk/dimasakinchef/Showchef;)Landroid/widget/EditText;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->message:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lcom/fildzah/apk/dimasakinchef/Showchef;)Z
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->appInstall()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/fildzah/apk/dimasakinchef/Showchef;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/fildzah/apk/dimasakinchef/Showchef;->getDistance(Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method private appInstall()Z
    .locals 3

    .line 152
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "com.whatsapp"

    .line 155
    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private getDistance(Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)Ljava/lang/Double;
    .locals 10

    const-wide v0, 0x400921fb54442d11L    # 3.14159265358979

    .line 95
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-wide v1, 0x41584dae00000000L    # 6371000.0

    .line 100
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 102
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide v6, 0x4066800000000000L    # 180.0

    div-double/2addr v4, v6

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 103
    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    div-double/2addr v8, v6

    mul-double v3, v3, v8

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    .line 104
    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    sub-double/2addr v4, v8

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    div-double/2addr v8, v6

    mul-double v4, v4, v8

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 105
    invoke-virtual {p4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p3

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    sub-double/2addr p3, v4

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    div-double/2addr v4, v6

    mul-double p3, p3, v4

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    .line 108
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p3

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr p3, v4

    invoke-static {p3, p4}, Ljava/lang/Math;->sin(D)D

    move-result-wide p3

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double p3, p3, v6

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double v6, v6, v2

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v6, v6, v2

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    div-double/2addr p1, v4

    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    mul-double v6, v6, p1

    add-double/2addr p3, v6

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    invoke-static {p2, p3, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    mul-double p1, p1, v4

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 110
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p2

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    mul-double p2, p2, v0

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method private postpesenan()V
    .locals 2

    .line 146
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;-><init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 147
    invoke-virtual {v0, v1}, Lcom/fildzah/apk/dimasakinchef/Showchef$1AddEmployee;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public static round(DI)D
    .locals 4

    if-ltz p2, :cond_0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    int-to-double v2, p2

    .line 88
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    long-to-double v0, v0

    mul-double p0, p0, v0

    .line 90
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-double p0, p0

    div-double/2addr p0, v0

    return-wide p0

    .line 86
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private showchef()V
    .locals 5

    .line 164
    new-instance v0, Lcom/android/volley/toolbox/StringRequest;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Showchef$2;

    invoke-direct {v1, p0}, Lcom/fildzah/apk/dimasakinchef/Showchef$2;-><init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V

    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Showchef$3;

    invoke-direct {v2, p0}, Lcom/fildzah/apk/dimasakinchef/Showchef$3;-><init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V

    const/4 v3, 0x0

    const-string v4, "http://172.16.8.197/dimasakin_chef/show/showdata_chef.php"

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/volley/toolbox/StringRequest;-><init>(ILjava/lang/String;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 218
    invoke-static {p0}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    .line 219
    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 51
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d002f

    .line 52
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->setContentView(I)V

    const p1, 0x7f0a0144

    .line 54
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->listView:Landroid/widget/ListView;

    .line 55
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->profilemodels:Ljava/util/ArrayList;

    .line 56
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->showchef()V

    const p1, 0x7f0a00de

    .line 57
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->message:Landroid/widget/EditText;

    const p1, 0x7f0a0167

    .line 58
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->send:Landroid/widget/LinearLayout;

    .line 59
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "data1"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->a:Ljava/lang/String;

    .line 60
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "nama_masakan"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->bahan:Ljava/lang/String;

    .line 61
    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/Showchef;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "nama"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->nma:Ljava/lang/String;

    .line 63
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef;->listView:Landroid/widget/ListView;

    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Showchef$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
