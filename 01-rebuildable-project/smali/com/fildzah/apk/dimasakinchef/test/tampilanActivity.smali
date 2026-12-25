.class public Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "tampilanActivity.java"


# instance fields
.field private btnlogout:Landroid/widget/Button;

.field private preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

.field private tvhobby:Landroid/widget/TextView;

.field private tvname:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;)Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 21
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0032

    .line 22
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->setContentView(I)V

    .line 24
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    invoke-direct {p1, p0}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    const p1, 0x7f0a0245

    .line 26
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->tvhobby:Landroid/widget/TextView;

    const p1, 0x7f0a0246

    .line 27
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->tvname:Landroid/widget/TextView;

    const p1, 0x7f0a0079

    .line 28
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->btnlogout:Landroid/widget/Button;

    .line 30
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->tvname:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Welcome "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    invoke-virtual {v1}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->tvhobby:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Your hobby is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->preferenceHelper:Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;

    invoke-virtual {v1}, Lcom/fildzah/apk/dimasakinchef/test/SharedPrefrencesHelper;->getHobby()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;->btnlogout:Landroid/widget/Button;

    new-instance v0, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity$1;-><init>(Lcom/fildzah/apk/dimasakinchef/test/tampilanActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
