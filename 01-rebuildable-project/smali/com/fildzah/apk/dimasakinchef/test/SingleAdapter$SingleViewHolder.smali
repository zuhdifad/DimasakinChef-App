.class Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SingleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SingleViewHolder"
.end annotation


# instance fields
.field private bahan:Landroid/widget/TextView;

.field private idmenu:Landroid/widget/TextView;

.field private imageView:Landroid/widget/ImageView;

.field private textView:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;Landroid/view/View;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->this$0:Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter;

    .line 57
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f0a0228

    .line 58
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->textView:Landroid/widget/TextView;

    const p1, 0x7f0a011c

    .line 59
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->idmenu:Landroid/widget/TextView;

    const p1, 0x7f0a006d

    .line 60
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->bahan:Landroid/widget/TextView;

    const p1, 0x7f0a0123

    .line 61
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->imageView:Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$000(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;)Landroid/widget/ImageView;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->imageView:Landroid/widget/ImageView;

    return-object p0
.end method


# virtual methods
.method bind(Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;)V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->isCheckbox()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 66
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->textView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getNama_bahan()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->idmenu:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getId_menu()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->bahan:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->getBahan()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;

    invoke-direct {v1, p0, p1}, Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder$1;-><init>(Lcom/fildzah/apk/dimasakinchef/test/SingleAdapter$SingleViewHolder;Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
