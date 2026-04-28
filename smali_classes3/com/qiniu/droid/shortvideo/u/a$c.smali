.class final enum Lcom/qiniu/droid/shortvideo/u/a$c;
.super Ljava/lang/Enum;
.source "CompatibleManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/droid/shortvideo/u/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/droid/shortvideo/u/a$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/qiniu/droid/shortvideo/u/a$c;

.field public static final enum b:Lcom/qiniu/droid/shortvideo/u/a$c;

.field public static final enum c:Lcom/qiniu/droid/shortvideo/u/a$c;

.field private static final synthetic d:[Lcom/qiniu/droid/shortvideo/u/a$c;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/qiniu/droid/shortvideo/u/a$c;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/droid/shortvideo/u/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->a:Lcom/qiniu/droid/shortvideo/u/a$c;

    new-instance v1, Lcom/qiniu/droid/shortvideo/u/a$c;

    const-string v3, "YES"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/droid/shortvideo/u/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/droid/shortvideo/u/a$c;->b:Lcom/qiniu/droid/shortvideo/u/a$c;

    new-instance v3, Lcom/qiniu/droid/shortvideo/u/a$c;

    const-string v5, "NO"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/droid/shortvideo/u/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/droid/shortvideo/u/a$c;->c:Lcom/qiniu/droid/shortvideo/u/a$c;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/qiniu/droid/shortvideo/u/a$c;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/qiniu/droid/shortvideo/u/a$c;->d:[Lcom/qiniu/droid/shortvideo/u/a$c;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/droid/shortvideo/u/a$c;
    .locals 1

    const-class v0, Lcom/qiniu/droid/shortvideo/u/a$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/droid/shortvideo/u/a$c;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/droid/shortvideo/u/a$c;
    .locals 1

    sget-object v0, Lcom/qiniu/droid/shortvideo/u/a$c;->d:[Lcom/qiniu/droid/shortvideo/u/a$c;

    invoke-virtual {v0}, [Lcom/qiniu/droid/shortvideo/u/a$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/droid/shortvideo/u/a$c;

    return-object v0
.end method
