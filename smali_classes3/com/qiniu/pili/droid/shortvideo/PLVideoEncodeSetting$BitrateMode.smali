.class public final enum Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;
.super Ljava/lang/Enum;
.source "PLVideoEncodeSetting.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BitrateMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

.field public static final enum BITRATE_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

.field public static final enum CONSTANT_QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

.field public static final enum QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    const-string v1, "QUALITY_PRIORITY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    new-instance v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    const-string v3, "BITRATE_PRIORITY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->BITRATE_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    new-instance v3, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    const-string v5, "CONSTANT_QUALITY_PRIORITY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->CONSTANT_QUALITY_PRIORITY:Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;
    .locals 1

    const-class v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    return-object p0
.end method

.method public static values()[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->$VALUES:[Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    invoke-virtual {v0}, [Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qiniu/pili/droid/shortvideo/PLVideoEncodeSetting$BitrateMode;

    return-object v0
.end method
