.class public final enum Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;
.super Ljava/lang/Enum;
.source "IGameRTCEventHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AudioDeviceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_CAPTURE_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_RENDER_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;


# instance fields
.field public final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    const/4 v1, -0x1

    const-string v2, "AUDIO_DEVICE_TYPE_UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->AUDIO_DEVICE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    new-instance v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    const-string v2, "AUDIO_DEVICE_TYPE_RENDER_DEVICE"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->AUDIO_DEVICE_TYPE_RENDER_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    new-instance v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    const-string v5, "AUDIO_DEVICE_TYPE_CAPTURE_DEVICE"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->AUDIO_DEVICE_TYPE_CAPTURE_DEVICE:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    aput-object v0, v5, v3

    aput-object v1, v5, v4

    aput-object v2, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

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

    iput p3, p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget v4, v3, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->value:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->AUDIO_DEVICE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->$VALUES:[Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/handler/IGameRTCEventHandler$AudioDeviceType;

    return-object v0
.end method
