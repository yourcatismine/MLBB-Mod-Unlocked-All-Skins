.class public final enum Lcom/ss/bytertc/engine/video/FrameRate;
.super Ljava/lang/Enum;
.source "FrameRate.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/video/FrameRate;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/video/FrameRate;

.field public static final enum FRAME_RATE_FPS_1:Lcom/ss/bytertc/engine/video/FrameRate;

.field public static final enum FRAME_RATE_FPS_10:Lcom/ss/bytertc/engine/video/FrameRate;

.field public static final enum FRAME_RATE_FPS_15:Lcom/ss/bytertc/engine/video/FrameRate;

.field public static final enum FRAME_RATE_FPS_24:Lcom/ss/bytertc/engine/video/FrameRate;

.field public static final enum FRAME_RATE_FPS_30:Lcom/ss/bytertc/engine/video/FrameRate;

.field public static final enum FRAME_RATE_FPS_7:Lcom/ss/bytertc/engine/video/FrameRate;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lcom/ss/bytertc/engine/video/FrameRate;

    const-string v1, "FRAME_RATE_FPS_1"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/ss/bytertc/engine/video/FrameRate;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/video/FrameRate;->FRAME_RATE_FPS_1:Lcom/ss/bytertc/engine/video/FrameRate;

    new-instance v1, Lcom/ss/bytertc/engine/video/FrameRate;

    const-string v4, "FRAME_RATE_FPS_7"

    const/4 v5, 0x7

    invoke-direct {v1, v4, v3, v5}, Lcom/ss/bytertc/engine/video/FrameRate;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/video/FrameRate;->FRAME_RATE_FPS_7:Lcom/ss/bytertc/engine/video/FrameRate;

    new-instance v4, Lcom/ss/bytertc/engine/video/FrameRate;

    const/16 v5, 0xa

    const-string v6, "FRAME_RATE_FPS_10"

    const/4 v7, 0x2

    invoke-direct {v4, v6, v7, v5}, Lcom/ss/bytertc/engine/video/FrameRate;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/video/FrameRate;->FRAME_RATE_FPS_10:Lcom/ss/bytertc/engine/video/FrameRate;

    new-instance v5, Lcom/ss/bytertc/engine/video/FrameRate;

    const/16 v6, 0xf

    const-string v8, "FRAME_RATE_FPS_15"

    const/4 v9, 0x3

    invoke-direct {v5, v8, v9, v6}, Lcom/ss/bytertc/engine/video/FrameRate;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/video/FrameRate;->FRAME_RATE_FPS_15:Lcom/ss/bytertc/engine/video/FrameRate;

    new-instance v6, Lcom/ss/bytertc/engine/video/FrameRate;

    const/16 v8, 0x18

    const-string v10, "FRAME_RATE_FPS_24"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/ss/bytertc/engine/video/FrameRate;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/video/FrameRate;->FRAME_RATE_FPS_24:Lcom/ss/bytertc/engine/video/FrameRate;

    new-instance v8, Lcom/ss/bytertc/engine/video/FrameRate;

    const/16 v10, 0x1e

    const-string v12, "FRAME_RATE_FPS_30"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/ss/bytertc/engine/video/FrameRate;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/video/FrameRate;->FRAME_RATE_FPS_30:Lcom/ss/bytertc/engine/video/FrameRate;

    const/4 v10, 0x6

    new-array v10, v10, [Lcom/ss/bytertc/engine/video/FrameRate;

    aput-object v0, v10, v2

    aput-object v1, v10, v3

    aput-object v4, v10, v7

    aput-object v5, v10, v9

    aput-object v6, v10, v11

    aput-object v8, v10, v13

    sput-object v10, Lcom/ss/bytertc/engine/video/FrameRate;->$VALUES:[Lcom/ss/bytertc/engine/video/FrameRate;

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

    iput p3, p0, Lcom/ss/bytertc/engine/video/FrameRate;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/video/FrameRate;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/video/FrameRate;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/video/FrameRate;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/video/FrameRate;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/video/FrameRate;->$VALUES:[Lcom/ss/bytertc/engine/video/FrameRate;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/video/FrameRate;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/video/FrameRate;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/video/FrameRate;->value:I

    return v0
.end method
