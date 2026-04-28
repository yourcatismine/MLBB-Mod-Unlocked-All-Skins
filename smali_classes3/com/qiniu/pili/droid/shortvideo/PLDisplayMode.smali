.class public final enum Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;
.super Ljava/lang/Enum;
.source "PLDisplayMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field public static final enum FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

.field public static final enum FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    const-string v1, "FULL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FULL:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    const-string v3, "FIT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->FIT:Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/PLDisplayMode;

    return-object v0
.end method
