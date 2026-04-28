.class public final enum Lcom/ss/bytertc/engine/type/AudioDeviceType;
.super Ljava/lang/Enum;
.source "AudioDeviceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/type/AudioDeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/type/AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_CAPTURE_DEVICE:Lcom/ss/bytertc/engine/type/AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_RENDER_DEVICE:Lcom/ss/bytertc/engine/type/AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_SCREEN_CAPTURE_DEVICE:Lcom/ss/bytertc/engine/type/AudioDeviceType;

.field public static final enum AUDIO_DEVICE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/type/AudioDeviceType;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/ss/bytertc/engine/type/AudioDeviceType;

    const/4 v1, -0x1

    const-string v2, "AUDIO_DEVICE_TYPE_UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/type/AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/type/AudioDeviceType;->AUDIO_DEVICE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/type/AudioDeviceType;

    new-instance v1, Lcom/ss/bytertc/engine/type/AudioDeviceType;

    const-string v2, "AUDIO_DEVICE_TYPE_RENDER_DEVICE"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Lcom/ss/bytertc/engine/type/AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/type/AudioDeviceType;->AUDIO_DEVICE_TYPE_RENDER_DEVICE:Lcom/ss/bytertc/engine/type/AudioDeviceType;

    new-instance v2, Lcom/ss/bytertc/engine/type/AudioDeviceType;

    const-string v5, "AUDIO_DEVICE_TYPE_CAPTURE_DEVICE"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v4}, Lcom/ss/bytertc/engine/type/AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/type/AudioDeviceType;->AUDIO_DEVICE_TYPE_CAPTURE_DEVICE:Lcom/ss/bytertc/engine/type/AudioDeviceType;

    new-instance v5, Lcom/ss/bytertc/engine/type/AudioDeviceType;

    const-string v7, "AUDIO_DEVICE_TYPE_SCREEN_CAPTURE_DEVICE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v6}, Lcom/ss/bytertc/engine/type/AudioDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/type/AudioDeviceType;->AUDIO_DEVICE_TYPE_SCREEN_CAPTURE_DEVICE:Lcom/ss/bytertc/engine/type/AudioDeviceType;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/ss/bytertc/engine/type/AudioDeviceType;

    aput-object v0, v7, v3

    aput-object v1, v7, v4

    aput-object v2, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/ss/bytertc/engine/type/AudioDeviceType;->$VALUES:[Lcom/ss/bytertc/engine/type/AudioDeviceType;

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

    const/4 p1, 0x0

    iput p1, p0, Lcom/ss/bytertc/engine/type/AudioDeviceType;->value:I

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

    iput p3, p0, Lcom/ss/bytertc/engine/type/AudioDeviceType;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/type/AudioDeviceType;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/type/AudioDeviceType;->values()[Lcom/ss/bytertc/engine/type/AudioDeviceType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/type/AudioDeviceType;->value()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/ss/bytertc/engine/type/AudioDeviceType;->AUDIO_DEVICE_TYPE_UNKNOWN:Lcom/ss/bytertc/engine/type/AudioDeviceType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/type/AudioDeviceType;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/type/AudioDeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/type/AudioDeviceType;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/type/AudioDeviceType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/type/AudioDeviceType;->$VALUES:[Lcom/ss/bytertc/engine/type/AudioDeviceType;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/type/AudioDeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/type/AudioDeviceType;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/type/AudioDeviceType;->value:I

    return v0
.end method
