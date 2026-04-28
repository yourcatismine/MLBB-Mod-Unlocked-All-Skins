.class public final enum Lcom/ss/bytertc/engine/data/AudioMixingError;
.super Ljava/lang/Enum;
.source "AudioMixingError.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/data/AudioMixingError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_ID_NOT_FOUND:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_ID_TYPE_INVALID_PITCH:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_ID_TYPE_NOT_MATCH:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_INVALID_AUDIO_TRACK:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_INVALID_VOLUME:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_IS_STARTING:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_LOAD_CONFLICT:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_OK:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_PRELOAD_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_SET_POSITION_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingError;

.field public static final enum AUDIO_MIXING_ERROR_START_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingError;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v1, "AUDIO_MIXING_ERROR_OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_OK:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v1, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v3, "AUDIO_MIXING_ERROR_PRELOAD_FAILED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_PRELOAD_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v3, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v5, "AUDIO_MIXING_ERROR_START_FAILED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_START_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v5, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v7, "AUDIO_MIXING_ERROR_ID_NOT_FOUND"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_ID_NOT_FOUND:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v7, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v9, "AUDIO_MIXING_ERROR_SET_POSITION_FAILED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_SET_POSITION_FAILED:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v9, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v11, "AUDIO_MIXING_ERROR_INVALID_VOLUME"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_INVALID_VOLUME:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v11, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v13, "AUDIO_MIXING_ERROR_LOAD_CONFLICT"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_LOAD_CONFLICT:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v13, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v15, "AUDIO_MIXING_ERROR_ID_TYPE_NOT_MATCH"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_ID_TYPE_NOT_MATCH:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v15, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v14, "AUDIO_MIXING_ERROR_ID_TYPE_INVALID_PITCH"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12, v12}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_ID_TYPE_INVALID_PITCH:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v14, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v12, "AUDIO_MIXING_ERROR_INVALID_AUDIO_TRACK"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10, v10}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_INVALID_AUDIO_TRACK:Lcom/ss/bytertc/engine/data/AudioMixingError;

    new-instance v12, Lcom/ss/bytertc/engine/data/AudioMixingError;

    const-string v10, "AUDIO_MIXING_ERROR_IS_STARTING"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8, v8}, Lcom/ss/bytertc/engine/data/AudioMixingError;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/ss/bytertc/engine/data/AudioMixingError;->AUDIO_MIXING_ERROR_IS_STARTING:Lcom/ss/bytertc/engine/data/AudioMixingError;

    const/16 v10, 0xb

    new-array v10, v10, [Lcom/ss/bytertc/engine/data/AudioMixingError;

    aput-object v0, v10, v2

    aput-object v1, v10, v4

    aput-object v3, v10, v6

    const/4 v0, 0x3

    aput-object v5, v10, v0

    const/4 v0, 0x4

    aput-object v7, v10, v0

    const/4 v0, 0x5

    aput-object v9, v10, v0

    const/4 v0, 0x6

    aput-object v11, v10, v0

    const/4 v0, 0x7

    aput-object v13, v10, v0

    const/16 v0, 0x8

    aput-object v15, v10, v0

    const/16 v0, 0x9

    aput-object v14, v10, v0

    aput-object v12, v10, v8

    sput-object v10, Lcom/ss/bytertc/engine/data/AudioMixingError;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingError;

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

    iput p3, p0, Lcom/ss/bytertc/engine/data/AudioMixingError;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/data/AudioMixingError;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/data/AudioMixingError;->values()[Lcom/ss/bytertc/engine/data/AudioMixingError;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/data/AudioMixingError;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/data/AudioMixingError;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/data/AudioMixingError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/data/AudioMixingError;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/data/AudioMixingError;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioMixingError;->$VALUES:[Lcom/ss/bytertc/engine/data/AudioMixingError;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/data/AudioMixingError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/data/AudioMixingError;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/data/AudioMixingError$1;->$SwitchMap$com$ss$bytertc$engine$data$AudioMixingError:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/data/AudioMixingError;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    goto :goto_0

    :pswitch_0
    const-string v0, "AUDIO_MIXING_ERROR_IS_STARTING"

    goto :goto_0

    :pswitch_1
    const-string v0, "AUDIO_MIXING_ERROR_INVALID_AUDIO_TRACK"

    goto :goto_0

    :pswitch_2
    const-string v0, "AUDIO_MIXING_ERROR_ID_TYPE_INVALID_PITCH"

    goto :goto_0

    :pswitch_3
    const-string v0, "AUDIO_MIXING_ERROR_ID_TYPE_NOT_MATCH"

    goto :goto_0

    :pswitch_4
    const-string v0, "AUDIO_MIXING_ERROR_LOAD_CONFLICT"

    goto :goto_0

    :pswitch_5
    const-string v0, "AUDIO_MIXING_ERROR_INVALID_VOLUME"

    goto :goto_0

    :pswitch_6
    const-string v0, "AUDIO_MIXING_ERROR_SET_POSITION_FAILED"

    goto :goto_0

    :pswitch_7
    const-string v0, "AUDIO_MIXING_ERROR_ID_NOT_FOUND"

    goto :goto_0

    :pswitch_8
    const-string v0, "AUDIO_MIXING_ERROR_START_FAILED"

    goto :goto_0

    :pswitch_9
    const-string v0, "AUDIO_MIXING_ERROR_PRELOAD_FAILED"

    goto :goto_0

    :pswitch_a
    const-string v0, "AUDIO_MIXING_ERROR_OK"

    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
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

    iget v0, p0, Lcom/ss/bytertc/engine/data/AudioMixingError;->value:I

    return v0
.end method
