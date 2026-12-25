.class public Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;
.super Ljava/lang/Object;
.source "Country.java"


# instance fields
.field name:Ljava/lang/String;

.field selected:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->name:Ljava/lang/String;

    .line 13
    iput-boolean p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->selected:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isSelected()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->selected:Z

    return v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->name:Ljava/lang/String;

    return-void
.end method

.method public setSelected(Z)V
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->selected:Z

    return-void
.end method
