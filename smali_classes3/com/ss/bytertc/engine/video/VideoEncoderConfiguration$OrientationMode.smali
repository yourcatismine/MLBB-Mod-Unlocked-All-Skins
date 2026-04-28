.class public final enum Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;
.super Ljava/lang/Enum;
.source "VideoEncoderConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "OrientationMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

.field public static final enum ORIENTATION_MODE_ADAPTIVE:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

.field public static final enum ORIENTATION_MODE_FIXED_LANDSCAPE:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

.field public static final enum ORIENTATION_MODE_FIXED_PORTRAIT:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    const-string v1, "ORIENTATION_MODE_ADAPTIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->ORIENTATION_MODE_ADAPTIVE:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    new-instance v1, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    const-string v3, "ORIENTATION_MODE_FIXED_LANDSCAPE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->ORIENTATION_MODE_FIXED_LANDSCAPE:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    new-instance v3, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    const-string v5, "ORIENTATION_MODE_FIXED_PORTRAIT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->ORIENTATION_MODE_FIXED_PORTRAIT:Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->$VALUES:[Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->$VALUES:[Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/video/VideoEncoderConfiguration$OrientationMode;->value:I

    return v0
.end method
