.class synthetic Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;
.super Ljava/lang/Object;
.source "ByteRTCStreamMixingEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->values()[Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    :try_start_0
    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_BASE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START_SUCCESS:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START_FAILED:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_UPDATE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_STOP:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_CHANGE_MIX_TYPE:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_FIRST_AUDIO_FRAME_BY_CLIENT_MIX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_FIRST_VIDEO_FRAME_BY_CLIENT_MIX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_UPDATE_TIMEOUT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_START_TIMEOUT:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_REQUEST_PARAM_ERROR:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v0, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent$1;->$SwitchMap$com$ss$bytertc$engine$live$ByteRTCStreamMixingEvent:[I

    sget-object v1, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->STREAM_MIXING_MAX:Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;

    invoke-virtual {v1}, Lcom/ss/bytertc/engine/live/ByteRTCStreamMixingEvent;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    return-void
.end method
