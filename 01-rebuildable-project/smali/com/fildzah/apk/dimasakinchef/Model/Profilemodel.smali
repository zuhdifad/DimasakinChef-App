.class public Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;
.super Ljava/lang/Object;
.source "Profilemodel.java"


# instance fields
.field alamat:Ljava/lang/String;

.field email:Ljava/lang/String;

.field foto:Ljava/lang/String;

.field id_area:Ljava/lang/String;

.field id_chef:Ljava/lang/String;

.field jarak:Ljava/lang/String;

.field jk:Ljava/lang/String;

.field latitude:Ljava/lang/String;

.field longitude:Ljava/lang/String;

.field nama:Ljava/lang/String;

.field no_telp:Ljava/lang/String;

.field password:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->id_chef:Ljava/lang/String;

    .line 13
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->nama:Ljava/lang/String;

    .line 14
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->email:Ljava/lang/String;

    .line 15
    iput-object p4, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->no_telp:Ljava/lang/String;

    .line 16
    iput-object p5, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->password:Ljava/lang/String;

    .line 17
    iput-object p6, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->foto:Ljava/lang/String;

    .line 18
    iput-object p7, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->jk:Ljava/lang/String;

    .line 19
    iput-object p8, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->longitude:Ljava/lang/String;

    .line 20
    iput-object p9, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->latitude:Ljava/lang/String;

    .line 21
    iput-object p10, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->alamat:Ljava/lang/String;

    .line 22
    iput-object p11, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->id_area:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAlamat()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->alamat:Ljava/lang/String;

    return-object v0
.end method

.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->email:Ljava/lang/String;

    return-object v0
.end method

.method public getFoto()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->foto:Ljava/lang/String;

    return-object v0
.end method

.method public getId_area()Ljava/lang/String;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->id_area:Ljava/lang/String;

    return-object v0
.end method

.method public getId_chef()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->id_chef:Ljava/lang/String;

    return-object v0
.end method

.method public getJarak()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->jarak:Ljava/lang/String;

    return-object v0
.end method

.method public getJk()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->jk:Ljava/lang/String;

    return-object v0
.end method

.method public getLatitude()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->latitude:Ljava/lang/String;

    return-object v0
.end method

.method public getLongitude()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->longitude:Ljava/lang/String;

    return-object v0
.end method

.method public getNama()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->nama:Ljava/lang/String;

    return-object v0
.end method

.method public getNo_telp()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->no_telp:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->password:Ljava/lang/String;

    return-object v0
.end method

.method public setAlamat(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->alamat:Ljava/lang/String;

    return-void
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->email:Ljava/lang/String;

    return-void
.end method

.method public setFoto(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->foto:Ljava/lang/String;

    return-void
.end method

.method public setId_area(Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->id_area:Ljava/lang/String;

    return-void
.end method

.method public setId_chef(Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->id_chef:Ljava/lang/String;

    return-void
.end method

.method public setJarak(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->jarak:Ljava/lang/String;

    return-void
.end method

.method public setJk(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->jk:Ljava/lang/String;

    return-void
.end method

.method public setLatitude(Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->latitude:Ljava/lang/String;

    return-void
.end method

.method public setLongitude(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->longitude:Ljava/lang/String;

    return-void
.end method

.method public setNama(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->nama:Ljava/lang/String;

    return-void
.end method

.method public setNo_telp(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->no_telp:Ljava/lang/String;

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Profilemodel;->password:Ljava/lang/String;

    return-void
.end method
