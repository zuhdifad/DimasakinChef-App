.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;
.super Ljava/lang/Object;
.source "Modelmenu.java"


# instance fields
.field harga:I

.field kategori:Ljava/lang/String;

.field menu:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->menu:Ljava/lang/String;

    .line 11
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->kategori:Ljava/lang/String;

    .line 12
    iput p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->harga:I

    return-void
.end method


# virtual methods
.method public getHarga()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->harga:I

    return v0
.end method

.method public getKategori()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->kategori:Ljava/lang/String;

    return-object v0
.end method

.method public getMenu()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->menu:Ljava/lang/String;

    return-object v0
.end method

.method public setHarga(I)V
    .locals 0

    .line 36
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->harga:I

    return-void
.end method

.method public setKategori(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->kategori:Ljava/lang/String;

    return-void
.end method

.method public setMenu(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->menu:Ljava/lang/String;

    return-void
.end method
