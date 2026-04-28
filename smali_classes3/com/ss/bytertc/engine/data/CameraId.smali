.class public final enum Lcom/ss/bytertc/engine/data/CameraId;
.super Ljava/lang/Enum;
.source "CameraId.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/CameraId;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/CameraId;

.field public static final enum CAMERA_ID_BACK:Lcom/ss/bytertc/engine/data/CameraId;

.field public static final enum CAMERA_ID_FRONT:Lcom/ss/bytertc/engine/data/CameraId;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/ss/bytertc/engine/data/CameraId;

    const-string v1, "CAMERA_ID_FRONT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/CameraId;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/CameraId;->CAMERA_ID_FRONT:Lcom/ss/bytertc/engine/data/CameraId;

    new-instance v1, Lcom/ss/bytertc/engine/data/CameraId;

    const-string v3, "CAMERA_ID_BACK"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/CameraId;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/CameraId;->CAMERA_ID_BACK:Lcom/ss/bytertc/engine/data/CameraId;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/ss/bytertc/engine/data/CameraId;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/ss/bytertc/engine/data/CameraId;->$VALUES:[Lcom/ss/bytertc/engine/data/CameraId;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/CameraId;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/CameraId;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/CameraId;->values()[Lcom/ss/bytertc/engine/data/CameraId;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/CameraId;->value()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/CameraId;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/CameraId;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/CameraId;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/CameraId;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/CameraId;->$VALUES:[Lcom/ss/bytertc/engine/data/CameraId;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/CameraId;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/CameraId;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/CameraId$1;->$SwitchMap$com$ss$bytertc$engine$data$CameraId:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/CameraId;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, "kCameraIDBack"

    goto :goto_0

    :cond_1
    const-string v0, "kCameraIDFront"

    :goto_0
    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/CameraId;->value:I

    return v0
.end method
