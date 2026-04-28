.class public final enum Lcom/ss/bytertc/engine/data/AudioChannel;
.super Ljava/lang/Enum;
.source "AudioChannel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/AudioChannel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/AudioChannel;

.field public static final enum AUDIO_CHANNEL_AUTO:Lcom/ss/bytertc/engine/data/AudioChannel;

.field public static final enum AUDIO_CHANNEL_MONO:Lcom/ss/bytertc/engine/data/AudioChannel;

.field public static final enum AUDIO_CHANNEL_STEREO:Lcom/ss/bytertc/engine/data/AudioChannel;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioChannel;

    const/4 v1, -0x1

    const-string v2, "AUDIO_CHANNEL_AUTO"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/data/AudioChannel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/AudioChannel;->AUDIO_CHANNEL_AUTO:Lcom/ss/bytertc/engine/data/AudioChannel;

    new-instance v1, Lcom/ss/bytertc/engine/data/AudioChannel;

    const-string v2, "AUDIO_CHANNEL_MONO"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v4}, Lcom/ss/bytertc/engine/data/AudioChannel;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/AudioChannel;->AUDIO_CHANNEL_MONO:Lcom/ss/bytertc/engine/data/AudioChannel;

    new-instance v2, Lcom/ss/bytertc/engine/data/AudioChannel;

    const-string v5, "AUDIO_CHANNEL_STEREO"

    const/4 v6, 0x2

    invoke-direct {v2, v5, v6, v6}, Lcom/ss/bytertc/engine/data/AudioChannel;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/data/AudioChannel;->AUDIO_CHANNEL_STEREO:Lcom/ss/bytertc/engine/data/AudioChannel;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/ss/bytertc/engine/data/AudioChannel;

    aput-object v0, v5, v3

    aput-object v1, v5, v4

    aput-object v2, v5, v6

    sput-object v5, Lcom/ss/bytertc/engine/data/AudioChannel;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioChannel;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioChannel;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/AudioChannel;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/AudioChannel;->values()[Lcom/ss/bytertc/engine/data/AudioChannel;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/AudioChannel;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/AudioChannel;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/AudioChannel;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/AudioChannel;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioChannel;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioChannel;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/AudioChannel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/AudioChannel;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioChannel$1;->$SwitchMap$com$ss$bytertc$engine$data$AudioChannel:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/AudioChannel;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const-string v0, "kAudioChannelUnknown"

    goto :goto_0

    :cond_0
    const-string v0, "kAudioChannelStereo"

    goto :goto_0

    :cond_1
    const-string v0, "kAudioChannelMono"

    goto :goto_0

    :cond_2
    const-string v0, "kAudioChannelAuto"

    :goto_0
    return-object v0
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/AudioChannel;->value:I

    return v0
.end method
