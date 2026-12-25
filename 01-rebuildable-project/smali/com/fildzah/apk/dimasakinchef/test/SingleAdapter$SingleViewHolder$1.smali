.class Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;
.super Ljava/lang/Object;
.source "SingleAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->bind(Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;

.field final synthetic val$employee:Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;->this$1:Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;->val$employee:Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 73
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;->val$employee:Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->isCheckbox()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->setCheckbox(Z)V

    .line 74
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;->this$1:Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;

    invoke-static {p1}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->access$000(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;->val$employee:Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->isCheckbox()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
