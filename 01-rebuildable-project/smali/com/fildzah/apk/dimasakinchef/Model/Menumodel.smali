.class public Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;
.super Ljava/lang/Object;
.source "Menumodel.java"


# instance fields
.field bahan:Ljava/lang/String;

.field checkbox:Z

.field harga:I

.field id:Ljava/lang/String;

.field id_bahan:Ljava/lang/String;

.field id_menu:Ljava/lang/String;

.field kategori:Ljava/lang/String;

.field menu:Ljava/lang/String;

.field nama_bahan:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->menu:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id_menu:Ljava/lang/String;

    .line 12
    iput-object p4, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->nama_bahan:Ljava/lang/String;

    .line 13
    iput-object p5, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->bahan:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBahan()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->bahan:Ljava/lang/String;

    return-object v0
.end method

.method public getHarga()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->harga:I

    return v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getId_bahan()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id_bahan:Ljava/lang/String;

    return-object v0
.end method

.method public getId_menu()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id_menu:Ljava/lang/String;

    return-object v0
.end method

.method public getKategori()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->kategori:Ljava/lang/String;

    return-object v0
.end method

.method public getMenu()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->menu:Ljava/lang/String;

    return-object v0
.end method

.method public getNama_bahan()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->nama_bahan:Ljava/lang/String;

    return-object v0
.end method

.method public isCheckbox()Z
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->checkbox:Z

    return v0
.end method

.method public setBahan(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->bahan:Ljava/lang/String;

    return-void
.end method

.method public setCheckbox(Z)V
    .locals 0

    .line 88
    iput-boolean p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->checkbox:Z

    return-void
.end method

.method public setHarga(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->harga:I

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id:Ljava/lang/String;

    return-void
.end method

.method public setId_bahan(Ljava/lang/String;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id_bahan:Ljava/lang/String;

    return-void
.end method

.method public setId_menu(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->id_menu:Ljava/lang/String;

    return-void
.end method

.method public setKategori(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->kategori:Ljava/lang/String;

    return-void
.end method

.method public setMenu(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->menu:Ljava/lang/String;

    return-void
.end method

.method public setNama_bahan(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Menumodel;->nama_bahan:Ljava/lang/String;

    return-void
.end method
