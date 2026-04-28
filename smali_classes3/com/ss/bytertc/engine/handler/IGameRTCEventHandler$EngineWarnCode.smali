.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EngineWarnCode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

.field public static final enum ENGINE_WARN_ADM_NO_PLAYOUT_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

.field public static final enum ENGINE_WARN_ADM_NO_RECORDING_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

.field public static final enum ENGINE_WARN_ADM_PLAYOUT_START_FAIL:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

.field public static final enum ENGINE_WARN_ADM_RECORDING_START_FAIL:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

.field public static final enum ENGINE_WARN_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

.field public static final enum ENGINE_WARN_NO_MICROPHONE_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/4 v1, -0x1

    const-string v2, "ENGINE_WARN_INVALID"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_INVALID:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/16 v2, -0x138a

    const-string v4, "ENGINE_WARN_NO_MICROPHONE_PERMISSION"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_NO_MICROPHONE_PERMISSION:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/16 v4, -0x138b

    const-string v6, "ENGINE_WARN_ADM_RECORDING_START_FAIL"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_RECORDING_START_FAIL:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    new-instance v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/16 v6, -0x138c

    const-string v8, "ENGINE_WARN_ADM_PLAYOUT_START_FAIL"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_PLAYOUT_START_FAIL:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    new-instance v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/16 v8, -0x138d

    const-string v10, "ENGINE_WARN_ADM_NO_RECORDING_DEVICE"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_NO_RECORDING_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    new-instance v8, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/16 v10, -0x138e

    const-string v12, "ENGINE_WARN_ADM_NO_PLAYOUT_DEVICE"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->ENGINE_WARN_ADM_NO_PLAYOUT_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    const/4 v10, 0x6

    new-array v10, v10, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    aput-object v0, v10, v3

    aput-object v1, v10, v5

    aput-object v2, v10, v7

    aput-object v4, v10, v9

    aput-object v6, v10, v11

    aput-object v8, v10, v13

    sput-object v10, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$EngineWarnCode;->value:I

    return v0
.end method
