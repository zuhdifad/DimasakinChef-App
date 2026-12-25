.class Lcom/fildzah/apk/dimasakinchef/Testcheck$1;
.super Ljava/lang/Object;
.source "Testcheck.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Testcheck;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Testcheck;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 35
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Haloo saya  * Raras * dari DimasakinChef ingin dimasakin ~ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Testcheck;->bahan:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ~  berikut bahan yang saya punya = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Testcheck;->judul:Ljava/lang/String;

    .line 36
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->access$000(Lcom/fildzah/apk/dimasakinchef/Testcheck;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 37
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->access$100(Lcom/fildzah/apk/dimasakinchef/Testcheck;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 39
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.whatsapp.com/send?phone=+6288211741940&text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Testcheck;->judul:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Testcheck;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 41
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Testcheck;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 43
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Testcheck$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Testcheck;

    const/4 v0, 0x0

    const-string v1, "app not install"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
