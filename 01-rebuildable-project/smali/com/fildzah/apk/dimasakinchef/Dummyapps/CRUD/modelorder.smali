.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;
.super Ljava/lang/Object;
.source "modelorder.java"


# instance fields
.field bahan:Ljava/lang/String;

.field chef:Ljava/lang/String;

.field id:I

.field menu:Ljava/lang/String;

.field status:Ljava/lang/String;

.field tgl:Ljava/lang/String;

.field total:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->id:I

    .line 10
    iput p6, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->total:I

    .line 11
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->menu:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->bahan:Ljava/lang/String;

    .line 13
    iput-object p4, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->status:Ljava/lang/String;

    .line 14
    iput-object p5, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->chef:Ljava/lang/String;

    .line 15
    iput-object p7, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->tgl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBahan()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->bahan:Ljava/lang/String;

    return-object v0
.end method

.method public getChef()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->chef:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->id:I

    return v0
.end method

.method public getMenu()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->menu:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->status:Ljava/lang/String;

    return-object v0
.end method

.method public getTgl()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->tgl:Ljava/lang/String;

    return-object v0
.end method

.method public getTotal()I
    .locals 1

    .line 27
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->total:I

    return v0
.end method

.method public setBahan(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->bahan:Ljava/lang/String;

    return-void
.end method

.method public setChef(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->chef:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->id:I

    return-void
.end method

.method public setMenu(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->menu:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->status:Ljava/lang/String;

    return-void
.end method

.method public setTgl(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->tgl:Ljava/lang/String;

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    .line 31
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelorder;->total:I

    return-void
.end method
