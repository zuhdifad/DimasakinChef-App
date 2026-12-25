.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;
.super Ljava/lang/Object;
.source "dashboarddumy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

.field final synthetic val$alert:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;Landroidx/appcompat/app/AlertDialog;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->val$alert:Landroidx/appcompat/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 182
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->check:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 183
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->sum:I

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->totalpesan:I

    add-int/2addr v1, v2

    iput v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->sum:I

    .line 184
    sget-object p1, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Total Price is:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->sum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->count:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->count:I

    .line 186
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->totl:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v3, v3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v3, v3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->count:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->bayar:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->sum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 188
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    .line 191
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->dataAdapter:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

    invoke-static {v1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->access$000(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;)Ljava/util/ArrayList;

    move-result-object v1

    .line 192
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 193
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    .line 194
    invoke-virtual {v2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 195
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 196
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->bahan:Ljava/lang/String;

    .line 197
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shBahan:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v3, v3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v3, v3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->bahan:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 200
    :cond_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->dbhelp:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shMenu:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shBahan:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shStts:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shChef:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget v5, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->totalpesan:I

    invoke-virtual/range {v0 .. v5}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/DatabaseHelper;->insertData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 202
    sget-object p1, Lcom/fildzah/apk/dimasakinchef/Service/AppController;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->bahan:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;->val$alert:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method
