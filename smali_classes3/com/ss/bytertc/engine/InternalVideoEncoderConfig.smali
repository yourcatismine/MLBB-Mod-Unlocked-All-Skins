.class public Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;
.super Ljava/lang/Object;
.source "InternalVideoEncoderConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;,
        Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;,
        Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;,
        Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;
    }
.end annotation


# instance fields
.field public encodePreference:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

.field public frameRate:I

.field public height:I

.field public maxBitrate:I

.field public scaleMode:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

.field public width:I


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/VideoEncoderConfig;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    iget v0, p1, Lcom/ss/bytertc/engine/VideoEncoderConfig;->width:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->width:I

    iget v0, p1, Lcom/ss/bytertc/engine/VideoEncoderConfig;->height:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->height:I

    iget v0, p1, Lcom/ss/bytertc/engine/VideoEncoderConfig;->frameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->frameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/VideoEncoderConfig;->maxBitrate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->maxBitrate:I

    iget-object v0, p1, Lcom/ss/bytertc/engine/VideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->ConvertEnumValue(Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    iget-object p1, p1, Lcom/ss/bytertc/engine/VideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->ConvertEnumValue(Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    return-void
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoEncoderConfig$CodecMode;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;->VIDEO_CODEC_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$1;->$SwitchMap$com$ss$bytertc$engine$VideoEncoderConfig$CodecMode:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoEncoderConfig$CodecMode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;->VIDEO_CODEC_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;->VIDEO_CODEC_MODE_SOFTWARE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;->VIDEO_CODEC_MODE_HARDWARE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;->VIDEO_CODEC_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecMode;

    :goto_0
    return-object p1
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoEncoderConfig$VideoCodecType;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;->VIDEO_CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$1;->$SwitchMap$com$ss$bytertc$engine$VideoEncoderConfig$VideoCodecType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoEncoderConfig$VideoCodecType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;->VIDEO_CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;->VIDEO_CODEC_TYPE_BYTEVC1:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;->VIDEO_CODEC_TYPE_H264:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;->VIDEO_CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoCodecType;

    :goto_0
    return-object p1
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    sget-object v1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$1;->$SwitchMap$com$ss$bytertc$engine$VideoEncoderConfig$EncoderPreference:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoEncoderConfig$EncoderPreference;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_BALANCE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_QUALITY:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    :goto_0
    return-object v0
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;)Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$1;->$SwitchMap$com$ss$bytertc$engine$VideoEncoderConfig$ScaleMode:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoEncoderConfig$ScaleMode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_FIT_WITH_FILLING:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_FIT_WITH_CROPPING:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_STRETCH:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    :goto_0
    return-object p1
.end method


# virtual methods
.method getEncoderPreference()Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->encodePreference:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderPreference;

    return-object v0
.end method

.method getFrameRate()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->frameRate:I

    return v0
.end method

.method getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->height:I

    return v0
.end method

.method getMaxKBps()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->maxBitrate:I

    return v0
.end method

.method getScaleMode()Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->scaleMode:Lcom/ss/bytertc/engine/InternalVideoEncoderConfig$InternalVideoEncoderScaleMode;

    return-object v0
.end method

.method getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoEncoderConfig;->width:I

    return v0
.end method
