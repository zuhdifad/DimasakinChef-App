.class Lcom/fildzah/apk/dimasakinchef/Showchef$1;
.super Ljava/lang/Object;
.source "Showchef.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Showchef;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Showchef;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 67
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->access$000(Lcom/fildzah/apk/dimasakinchef/Showchef;)V

    .line 68
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Haloo saya   *  "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object p3, p3, Lcom/fildzah/apk/dimasakinchef/Showchef;->nma:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "  *  dari DimasakinChef ingin dimasakin ~ "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object p3, p3, Lcom/fildzah/apk/dimasakinchef/Showchef;->bahan:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " ~  berikut bahan yang saya punya = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/fildzah/apk/dimasakinchef/Showchef;->judul:Ljava/lang/String;

    .line 69
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->access$100(Lcom/fildzah/apk/dimasakinchef/Showchef;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 70
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->access$200(Lcom/fildzah/apk/dimasakinchef/Showchef;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 72
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 73
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "https://api.whatsapp.com/send?phone=+6288211741940&text="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object p3, p3, Lcom/fildzah/apk/dimasakinchef/Showchef;->judul:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    iget-object p3, p3, Lcom/fildzah/apk/dimasakinchef/Showchef;->a:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 74
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    invoke-virtual {p2, p1}, Lcom/fildzah/apk/dimasakinchef/Showchef;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 76
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Showchef$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Showchef;

    const/4 p2, 0x0

    const-string p3, "app not install"

    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
