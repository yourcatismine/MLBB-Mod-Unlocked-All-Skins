.class public final enum Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
.super Ljava/lang/Enum;
.source "HWEncoderBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/encode/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/encode/d$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

.field public static final enum b:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

.field private static final synthetic c:[Lcom/qiniu/pili/droid/shortvideo/encode/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    const-string v1, "VIDEO_ENCODER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->a:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    const-string v3, "AUDIO_ENCODER"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->b:Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->c:[Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/encode/d$a;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->c:[Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/encode/d$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/encode/d$a;

    return-object v0
.end method
