.class public final enum Lcom/ss/bytertc/engine/data/AudioMixingState;
.super Ljava/lang/Enum;
.source "AudioMixingState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/AudioMixingState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_FINISHED:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_PAUSED:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_PCM_DISABLED:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_PCM_ENABLED:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_PLAYING:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_PRELOADED:Lcom/ss/bytertc/engine/data/AudioMixingState;

.field public static final enum AUDIO_MIXING_STATE_STOPPED:Lcom/ss/bytertc/engine/data/AudioMixingState;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v1, "AUDIO_MIXING_STATE_PRELOADED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_PRELOADED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v1, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v3, "AUDIO_MIXING_STATE_PLAYING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_PLAYING:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v3, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v5, "AUDIO_MIXING_STATE_PAUSED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_PAUSED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v5, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v7, "AUDIO_MIXING_STATE_STOPPED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_STOPPED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v7, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v9, "AUDIO_MIXING_STATE_FAILED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v9, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v11, "AUDIO_MIXING_STATE_FINISHED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_FINISHED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v11, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v13, "AUDIO_MIXING_STATE_PCM_ENABLED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_PCM_ENABLED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    new-instance v13, Lcom/ss/bytertc/engine/data/AudioMixingState;

    const-string v15, "AUDIO_MIXING_STATE_PCM_DISABLED"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lcom/ss/bytertc/engine/data/AudioMixingState;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/bytertc/engine/data/AudioMixingState;->AUDIO_MIXING_STATE_PCM_DISABLED:Lcom/ss/bytertc/engine/data/AudioMixingState;

    const/16 v15, 0x8

    new-array v15, v15, [Lcom/ss/bytertc/engine/data/AudioMixingState;

    aput-object v0, v15, v2

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    const/4 v0, 0x6

    aput-object v11, v15, v0

    aput-object v13, v15, v14

    sput-object v15, Lcom/ss/bytertc/engine/data/AudioMixingState;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingState;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioMixingState;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/AudioMixingState;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/AudioMixingState;->values()[Lcom/ss/bytertc/engine/data/AudioMixingState;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/AudioMixingState;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/AudioMixingState;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/AudioMixingState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/AudioMixingState;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/AudioMixingState;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioMixingState;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingState;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/AudioMixingState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/AudioMixingState;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioMixingState$1;->$SwitchMap$com$ss$bytertc$engine$data$AudioMixingState:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/AudioMixingState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    goto :goto_0

    :pswitch_0
    const-string v0, "AUDIO_MIXING_STATE_PCM_DISABLED"

    goto :goto_0

    :pswitch_1
    const-string v0, "AUDIO_MIXING_STATE_PCM_ENABLED"

    goto :goto_0

    :pswitch_2
    const-string v0, "AUDIO_MIXING_STATE_FINISHED"

    goto :goto_0

    :pswitch_3
    const-string v0, "AUDIO_MIXING_STATE_FAILED"

    goto :goto_0

    :pswitch_4
    const-string v0, "AUDIO_MIXING_STATE_STOPPED"

    goto :goto_0

    :pswitch_5
    const-string v0, "AUDIO_MIXING_STATE_PAUSED"

    goto :goto_0

    :pswitch_6
    const-string v0, "AUDIO_MIXING_STATE_PLAYING"

    goto :goto_0

    :pswitch_7
    const-string v0, "AUDIO_MIXING_STATE_PRELOADED"

    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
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

    iget v0, p0, Lcom/ss/bytertc/engine/data/AudioMixingState;->value:I

    return v0
.end method
