.class final enum Lcom/qiniu/pili/droid/shortvideo/core/u$d;
.super Ljava/lang/Enum;
.source "ZeusManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/core/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/core/u$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

.field public static final enum b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

.field public static final enum c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

.field private static final synthetic d:[Lcom/qiniu/pili/droid/shortvideo/core/u$d;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    const-string v1, "UnCheck"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/core/u$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->a:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    const-string v3, "Authorized"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/core/u$d;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->b:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    const-string v5, "UnAuthorized"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/core/u$d;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->c:Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->d:[Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/core/u$d;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/core/u$d;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/core/u$d;->d:[Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/core/u$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/core/u$d;

    return-object v0
.end method
