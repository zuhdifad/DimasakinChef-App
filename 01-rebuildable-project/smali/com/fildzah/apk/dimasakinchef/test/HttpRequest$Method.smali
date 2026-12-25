.class public final enum Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;
.super Ljava/lang/Enum;
.source "HttpRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fildzah/apk/dimasakinchef/test/HttpRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Method"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

.field public static final enum DELETE:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

.field public static final enum GET:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

.field public static final enum POST:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

.field public static final enum PUT:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 41
    new-instance v0, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    const-string v1, "POST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->POST:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    new-instance v1, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    const-string v3, "PUT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->PUT:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    new-instance v3, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    const-string v5, "DELETE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->DELETE:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    new-instance v5, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    const-string v7, "GET"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->GET:Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 40
    sput-object v7, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->$VALUES:[Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;
    .locals 1

    .line 40
    const-class v0, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    return-object p0
.end method

.method public static values()[Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;
    .locals 1

    .line 40
    sget-object v0, Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->$VALUES:[Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    invoke-virtual {v0}, [Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/fildzah/apk/dimasakinchef/test/HttpRequest$Method;

    return-object v0
.end method
