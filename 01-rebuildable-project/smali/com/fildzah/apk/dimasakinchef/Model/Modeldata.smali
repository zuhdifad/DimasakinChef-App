.class public Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;
.super Ljava/lang/Object;
.source "Modeldata.java"


# instance fields
.field email:Ljava/lang/String;

.field id:Ljava/lang/String;

.field nama:Ljava/lang/String;

.field no:Ljava/lang/String;

.field password:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->nama:Ljava/lang/String;

    .line 9
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->email:Ljava/lang/String;

    .line 10
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->no:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getEmail()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->email:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getNama()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->nama:Ljava/lang/String;

    return-object v0
.end method

.method public getNo()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->no:Ljava/lang/String;

    return-object v0
.end method

.method public setEmail(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->email:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->id:Ljava/lang/String;

    return-void
.end method

.method public setNama(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->nama:Ljava/lang/String;

    return-void
.end method

.method public setNo(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Model/Modeldata;->no:Ljava/lang/String;

    return-void
.end method
