.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;
.super Ljava/lang/Object;
.source "modelpesan.java"


# instance fields
.field bahan:Ljava/lang/String;

.field chef:Ljava/lang/String;

.field id:I

.field menu:Ljava/lang/String;

.field status:Ljava/lang/String;

.field total:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->id:I

    .line 9
    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->menu:Ljava/lang/String;

    .line 10
    iput-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->bahan:Ljava/lang/String;

    .line 11
    iput-object p4, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->status:Ljava/lang/String;

    .line 12
    iput-object p5, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->chef:Ljava/lang/String;

    .line 13
    iput p6, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->total:I

    return-void
.end method


# virtual methods
.method public getBahan()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->bahan:Ljava/lang/String;

    return-object v0
.end method

.method public getChef()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->chef:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->id:I

    return v0
.end method

.method public getMenu()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->menu:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->status:Ljava/lang/String;

    return-object v0
.end method

.method public getTotal()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->total:I

    return v0
.end method

.method public setBahan(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->bahan:Ljava/lang/String;

    return-void
.end method

.method public setChef(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->chef:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->id:I

    return-void
.end method

.method public setMenu(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->menu:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->status:Ljava/lang/String;

    return-void
.end method

.method public setTotal(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->total:I

    return-void
.end method
