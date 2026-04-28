.class final enum Lcom/qiniu/droid/shortvideo/d/c$d;
.super Ljava/lang/Enum;
.source "ImageComposerSaver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/d/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/droid/shortvideo/d/c$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/qiniu/droid/shortvideo/d/c$d;

.field public static final enum b:Lcom/qiniu/droid/shortvideo/d/c$d;

.field public static final enum c:Lcom/qiniu/droid/shortvideo/d/c$d;

.field public static final enum d:Lcom/qiniu/droid/shortvideo/d/c$d;

.field public static final enum e:Lcom/qiniu/droid/shortvideo/d/c$d;

.field private static final synthetic f:[Lcom/qiniu/droid/shortvideo/d/c$d;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Lcom/qiniu/droid/shortvideo/d/c$d;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/d/c$d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/droid/shortvideo/d/c$d;->a:Lcom/qiniu/droid/shortvideo/d/c$d;

    new-instance v1, Lcom/qiniu/droid/shortvideo/d/c$d;

    const-string v3, "EXPORTING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/droid/shortvideo/d/c$d;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/droid/shortvideo/d/c$d;->b:Lcom/qiniu/droid/shortvideo/d/c$d;

    new-instance v3, Lcom/qiniu/droid/shortvideo/d/c$d;

    const-string v5, "SUCCEED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/droid/shortvideo/d/c$d;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/droid/shortvideo/d/c$d;->c:Lcom/qiniu/droid/shortvideo/d/c$d;

    new-instance v5, Lcom/qiniu/droid/shortvideo/d/c$d;

    const-string v7, "ERROR"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/qiniu/droid/shortvideo/d/c$d;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/qiniu/droid/shortvideo/d/c$d;->d:Lcom/qiniu/droid/shortvideo/d/c$d;

    new-instance v7, Lcom/qiniu/droid/shortvideo/d/c$d;

    const-string v9, "CANCELLED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/qiniu/droid/shortvideo/d/c$d;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/qiniu/droid/shortvideo/d/c$d;->e:Lcom/qiniu/droid/shortvideo/d/c$d;

    const/4 v9, 0x5

    new-array v9, v9, [Lcom/qiniu/droid/shortvideo/d/c$d;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lcom/qiniu/droid/shortvideo/d/c$d;->f:[Lcom/qiniu/droid/shortvideo/d/c$d;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/droid/shortvideo/d/c$d;
    .locals 1

    const-class v0, Lcom/qiniu/droid/shortvideo/d/c$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/droid/shortvideo/d/c$d;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/droid/shortvideo/d/c$d;
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/d/c$d;->f:[Lcom/qiniu/droid/shortvideo/d/c$d;

    invoke-virtual {v0}, [Lcom/qiniu/droid/shortvideo/d/c$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/droid/shortvideo/d/c$d;

    return-object v0
.end method
