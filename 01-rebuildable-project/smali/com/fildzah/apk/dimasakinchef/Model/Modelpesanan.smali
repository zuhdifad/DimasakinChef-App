.class public Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;
.super Ljava/lang/Object;
.source "Modelpesanan.java"


# instance fields
.field bahan_makanan:Ljava/lang/String;

.field id:Ljava/lang/String;

.field nama_chef:Ljava/lang/String;

.field nama_customer:Ljava/lang/String;

.field nama_masakan:Ljava/lang/String;

.field status:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->id:Ljava/lang/String;

    .line 9
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_masakan:Ljava/lang/String;

    .line 10
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->bahan_makanan:Ljava/lang/String;

    .line 11
    iput-object p4, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_customer:Ljava/lang/String;

    .line 12
    iput-object p5, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_chef:Ljava/lang/String;

    .line 13
    iput-object p6, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->status:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBahan_makanan()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->bahan_makanan:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getNama_chef()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_chef:Ljava/lang/String;

    return-object v0
.end method

.method public getNama_customer()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_customer:Ljava/lang/String;

    return-object v0
.end method

.method public getNama_masakan()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_masakan:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->status:Ljava/lang/String;

    return-object v0
.end method

.method public setBahan_makanan(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->bahan_makanan:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->id:Ljava/lang/String;

    return-void
.end method

.method public setNama_chef(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_chef:Ljava/lang/String;

    return-void
.end method

.method public setNama_customer(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_customer:Ljava/lang/String;

    return-void
.end method

.method public setNama_masakan(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->nama_masakan:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modelpesanan;->status:Ljava/lang/String;

    return-void
.end method
