.class public final enum Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;
.super Ljava/lang/Enum;
.source "ByteRTCStreamMixingEvent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_BASE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_CHANGE_MIX_TYPE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_FIRST_AUDIO_FRAME_BY_CLIENT_MIX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_FIRST_VIDEO_FRAME_BY_CLIENT_MIX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_MAX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_REQUEST_PARAM_ERROR:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_START:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_START_FAILED:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_START_SUCCESS:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_START_TIMEOUT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_STOP:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_UPDATE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

.field public static final enum STREAM_MIXING_UPDATE_TIMEOUT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v1, "STREAM_MIXING_BASE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_BASE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v3, "STREAM_MIXING_START"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v3, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v5, "STREAM_MIXING_START_SUCCESS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START_SUCCESS:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v5, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v7, "STREAM_MIXING_START_FAILED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8, v8}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START_FAILED:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v7, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v9, "STREAM_MIXING_UPDATE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v10}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_UPDATE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v9, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v11, "STREAM_MIXING_STOP"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v12}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_STOP:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v11, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v13, "STREAM_MIXING_CHANGE_MIX_TYPE"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v14}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_CHANGE_MIX_TYPE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v13, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v15, "STREAM_MIXING_FIRST_AUDIO_FRAME_BY_CLIENT_MIX"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14, v14}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_FIRST_AUDIO_FRAME_BY_CLIENT_MIX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v15, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v14, "STREAM_MIXING_FIRST_VIDEO_FRAME_BY_CLIENT_MIX"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12, v12}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_FIRST_VIDEO_FRAME_BY_CLIENT_MIX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v14, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v12, "STREAM_MIXING_UPDATE_TIMEOUT"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10, v10}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_UPDATE_TIMEOUT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v12, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v10, "STREAM_MIXING_START_TIMEOUT"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8, v8}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v12, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START_TIMEOUT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v10, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const-string v8, "STREAM_MIXING_REQUEST_PARAM_ERROR"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6, v6}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_REQUEST_PARAM_ERROR:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    new-instance v8, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const/16 v6, 0xf

    const-string v4, "STREAM_MIXING_MAX"

    const/16 v2, 0xc

    invoke-direct {v8, v4, v2, v6}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;-><init>(Ljava/lang/String;II)V

    sput-object v8, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_MAX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const/16 v4, 0xd

    new-array v4, v4, [Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    const/4 v6, 0x0

    aput-object v0, v4, v6

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v3, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v7, v4, v0

    const/4 v0, 0x5

    aput-object v9, v4, v0

    const/4 v0, 0x6

    aput-object v11, v4, v0

    const/4 v0, 0x7

    aput-object v13, v4, v0

    const/16 v0, 0x8

    aput-object v15, v4, v0

    const/16 v0, 0x9

    aput-object v14, v4, v0

    const/16 v0, 0xa

    aput-object v12, v4, v0

    const/16 v0, 0xb

    aput-object v10, v4, v0

    aput-object v8, v4, v2

    sput-object v4, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->$VALUES:[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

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

    iput p3, p0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->value:I

    return-void
.end method

.method public static fromId(I)Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;
    .locals 5

    invoke-static {}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->values()[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->value()I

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

.method public static valueOf(Ljava/lang/String;)Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;
    .locals 1

    const-class v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    return-object p0
.end method

.method public static values()[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->$VALUES:[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v0}, [Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    invoke-virtual {p0}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    goto :goto_0

    :pswitch_0
    const-string v0, "STREAM_MIXING_MAX"

    goto :goto_0

    :pswitch_1
    const-string v0, "STREAM_MIXING_REQUEST_PARAM_ERROR"

    goto :goto_0

    :pswitch_2
    const-string v0, "STREAM_MIXING_START_TIMEOUT"

    goto :goto_0

    :pswitch_3
    const-string v0, "STREAM_MIXING_UPDATE_TIMEOUT"

    goto :goto_0

    :pswitch_4
    const-string v0, "STREAM_MIXING_FIRST_VIDEO_FRAME_BY_CLIENT_MIX"

    goto :goto_0

    :pswitch_5
    const-string v0, "STREAM_MIXING_FIRST_AUDIO_FRAME_BY_CLIENT_MIX"

    goto :goto_0

    :pswitch_6
    const-string v0, "STREAM_MIXING_CHANGE_MIX_TYPE"

    goto :goto_0

    :pswitch_7
    const-string v0, "STREAM_MIXING_STOP"

    goto :goto_0

    :pswitch_8
    const-string v0, "STREAM_MIXING_UPDATE"

    goto :goto_0

    :pswitch_9
    const-string v0, "STREAM_MIXING_START_FAILED"

    goto :goto_0

    :pswitch_a
    const-string v0, "STREAM_MIXING_START_SUCCESS"

    goto :goto_0

    :pswitch_b
    const-string v0, "STREAM_MIXING_START"

    goto :goto_0

    :pswitch_c
    const-string v0, "STREAM_MIXING_BASE"

    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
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

    iget v0, p0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->value:I

    return v0
.end method
