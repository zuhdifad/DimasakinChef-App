.class Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;
.super Ljava/lang/Object;
.source "JarakActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10

    .line 40
    new-instance p1, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Chef/GetLocation;->getLocation()Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 43
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    .line 44
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    .line 45
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->latitude:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    .line 46
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->longitude:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    .line 48
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->lokasiSaya:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v9, ", "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "gps = "

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v8, "FadeMove"

    invoke-static {v8, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {p1, v4, v5, v0, v1}, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->access$000(Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const/4 p1, 0x2

    .line 51
    invoke-static {v0, v1, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->round(DI)D

    .line 52
    iget-object v2, p0, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;

    iget-object v2, v2, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->value:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1, p1}, Lcom/fildzah/apk/dimasakinchef/Chef/JarakActivity;->round(DI)D

    move-result-wide v0

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, " meter"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
