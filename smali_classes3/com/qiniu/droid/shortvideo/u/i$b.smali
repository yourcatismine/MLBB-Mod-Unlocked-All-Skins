.class public final enum Lcom/qiniu/droid/shortvideo/u/i$b;
.super Ljava/lang/Enum;
.source "SharedLibraryNameHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/u/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/droid/shortvideo/u/i$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/qiniu/droid/shortvideo/u/i$b;

.field public static final enum b:Lcom/qiniu/droid/shortvideo/u/i$b;

.field public static final enum c:Lcom/qiniu/droid/shortvideo/u/i$b;

.field public static final enum d:Lcom/qiniu/droid/shortvideo/u/i$b;

.field private static final synthetic e:[Lcom/qiniu/droid/shortvideo/u/i$b;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/i$b;

    const-string v1, "PL_SO_TYPE_MM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/i$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/droid/shortvideo/u/i$b;->a:Lcom/qiniu/droid/shortvideo/u/i$b;

    new-instance v1, Lcom/qiniu/droid/shortvideo/u/i$b;

    const-string v3, "PL_SO_TYPE_AMIX"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/droid/shortvideo/u/i$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/droid/shortvideo/u/i$b;->b:Lcom/qiniu/droid/shortvideo/u/i$b;

    new-instance v3, Lcom/qiniu/droid/shortvideo/u/i$b;

    const-string v5, "PL_SO_TYPE_DECODER"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/droid/shortvideo/u/i$b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/droid/shortvideo/u/i$b;->c:Lcom/qiniu/droid/shortvideo/u/i$b;

    new-instance v5, Lcom/qiniu/droid/shortvideo/u/i$b;

    const-string v7, "PL_SO_TYPE_ENCODER"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/qiniu/droid/shortvideo/u/i$b;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/qiniu/droid/shortvideo/u/i$b;->d:Lcom/qiniu/droid/shortvideo/u/i$b;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/qiniu/droid/shortvideo/u/i$b;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/qiniu/droid/shortvideo/u/i$b;->e:[Lcom/qiniu/droid/shortvideo/u/i$b;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/droid/shortvideo/u/i$b;
    .locals 1

    const-class v0, Lcom/qiniu/droid/shortvideo/u/i$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/droid/shortvideo/u/i$b;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/droid/shortvideo/u/i$b;
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/i$b;->e:[Lcom/qiniu/droid/shortvideo/u/i$b;

    invoke-virtual {v0}, [Lcom/qiniu/droid/shortvideo/u/i$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/droid/shortvideo/u/i$b;

    return-object v0
.end method
