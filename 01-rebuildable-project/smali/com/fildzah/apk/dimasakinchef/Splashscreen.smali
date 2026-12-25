.class public Lcom/fildzah/apk/dimasakinchef/Splashscreen;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Splashscreen.java"


# instance fields
.field imageView:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 21
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0031

    .line 22
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->setContentView(I)V

    const p1, 0x7f0a0105

    .line 23
    invoke-virtual {p0, p1}, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->imageView:Landroid/widget/ImageView;

    .line 24
    invoke-static {p0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;

    move-result-object p1

    const v0, 0x7f080070

    .line 26
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/DrawableTypeRequest;

    move-result-object p1

    .line 27
    invoke-virtual {p1}, Lcom/bumptech/glide/DrawableTypeRequest;->asGif()Lcom/bumptech/glide/GifTypeRequest;

    move-result-object p1

    sget-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->SOURCE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 29
    invoke-virtual {p1, v0}, Lcom/bumptech/glide/GifTypeRequest;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/GifRequestBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Splashscreen;->imageView:Landroid/widget/ImageView;

    .line 30
    invoke-virtual {p1, v0}, Lcom/bumptech/glide/GifRequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/Target;

    .line 31
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 32
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;

    invoke-direct {v0, p0}, Lcom/fildzah/apk/dimasakinchef/Splashscreen$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Splashscreen;)V

    const-wide/16 v1, 0xdac

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
