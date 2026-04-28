.class public final enum Lcom/ss/bytertc/engine/data/AudioSampleRate;
.super Ljava/lang/Enum;
.source "AudioSampleRate.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/AudioSampleRate;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field public static final enum AUDIO_SAMPLE_RATE_16000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field public static final enum AUDIO_SAMPLE_RATE_32000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field public static final enum AUDIO_SAMPLE_RATE_44100:Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field public static final enum AUDIO_SAMPLE_RATE_48000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field public static final enum AUDIO_SAMPLE_RATE_8000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

.field public static final enum AUDIO_SAMPLE_RATE_AUTO:Lcom/ss/bytertc/engine/data/AudioSampleRate;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const/4 v1, -0x1

    const-string v2, "AUDIO_SAMPLE_RATE_AUTO"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/ss/bytertc/engine/data/AudioSampleRate;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/AudioSampleRate;->AUDIO_SAMPLE_RATE_AUTO:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    new-instance v1, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const/16 v2, 0x1f40

    const-string v4, "AUDIO_SAMPLE_RATE_8000"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/ss/bytertc/engine/data/AudioSampleRate;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/AudioSampleRate;->AUDIO_SAMPLE_RATE_8000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    new-instance v2, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const/16 v4, 0x3e80

    const-string v6, "AUDIO_SAMPLE_RATE_16000"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/ss/bytertc/engine/data/AudioSampleRate;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/ss/bytertc/engine/data/AudioSampleRate;->AUDIO_SAMPLE_RATE_16000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    new-instance v4, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const/16 v6, 0x7d00

    const-string v8, "AUDIO_SAMPLE_RATE_32000"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/ss/bytertc/engine/data/AudioSampleRate;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/ss/bytertc/engine/data/AudioSampleRate;->AUDIO_SAMPLE_RATE_32000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    new-instance v6, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const v8, 0xac44

    const-string v10, "AUDIO_SAMPLE_RATE_44100"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/ss/bytertc/engine/data/AudioSampleRate;-><init>(Ljava/lang/String;II)V

    sput-object v6, Lcom/ss/bytertc/engine/data/AudioSampleRate;->AUDIO_SAMPLE_RATE_44100:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    new-instance v8, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const v10, 0xbb80

    const-string v12, "AUDIO_SAMPLE_RATE_48000"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/ss/bytertc/engine/data/AudioSampleRate;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/data/AudioSampleRate;->AUDIO_SAMPLE_RATE_48000:Lcom/ss/bytertc/engine/data/AudioSampleRate;

    const/4 v10, 0x6

    new-array v10, v10, [Lcom/ss/bytertc/engine/data/AudioSampleRate;

    aput-object v0, v10, v3

    aput-object v1, v10, v5

    aput-object v2, v10, v7

    aput-object v4, v10, v9

    aput-object v6, v10, v11

    aput-object v8, v10, v13

    sput-object v10, Lcom/ss/bytertc/engine/data/AudioSampleRate;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioSampleRate;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/AudioSampleRate;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->values()[Lcom/ss/bytertc/engine/data/AudioSampleRate;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/AudioSampleRate;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/AudioSampleRate;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/AudioSampleRate;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioSampleRate;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioSampleRate;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/AudioSampleRate;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/AudioSampleRate;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioSampleRate$1;->$SwitchMap$com$ss$bytertc$engine$data$AudioSampleRate:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/AudioSampleRate;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    goto :goto_0

    :pswitch_0
    const-string v0, "kAudioSampleRate48000"

    goto :goto_0

    :pswitch_1
    const-string v0, "kAudioSampleRate44100"

    goto :goto_0

    :pswitch_2
    const-string v0, "kAudioSampleRate32000"

    goto :goto_0

    :pswitch_3
    const-string v0, "kAudioSampleRate16000"

    goto :goto_0

    :pswitch_4
    const-string v0, "kAudioSampleRate8000"

    goto :goto_0

    :pswitch_5
    const-string v0, "kAudioSampleRateAuto"

    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public value()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/data/AudioSampleRate;->value:I

    return v0
.end method
