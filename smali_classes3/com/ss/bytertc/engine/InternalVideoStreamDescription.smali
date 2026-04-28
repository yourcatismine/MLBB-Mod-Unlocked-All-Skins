.class public Lcom/ss/bytertc/engine/InternalVideoStreamDescription;
.super Ljava/lang/Object;
.source "InternalVideoStreamDescription.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;,
        Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;,
        Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;,
        Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;
    }
.end annotation


# instance fields
.field public encodePreference:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

.field public frameRate:I

.field public height:I

.field public maxKbps:I

.field public scaleMode:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

.field public width:I


# direct methods
.method public constructor <init>(Lcom/ss/bytertc/engine/VideoStreamDescription;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    iget-object v0, p1, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->width:I

    iget-object v0, p1, Lcom/ss/bytertc/engine/VideoStreamDescription;->videoSize:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->height:I

    iget v0, p1, Lcom/ss/bytertc/engine/VideoStreamDescription;->frameRate:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->frameRate:I

    iget v0, p1, Lcom/ss/bytertc/engine/VideoStreamDescription;->maxKbps:I

    iput v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->maxKbps:I

    iget-object v0, p1, Lcom/ss/bytertc/engine/VideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;

    invoke-direct {p0, v0}, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->ConvertEnumValue(Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;)Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    iget-object p1, p1, Lcom/ss/bytertc/engine/VideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;

    invoke-direct {p0, p1}, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->ConvertEnumValue(Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;)Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    move-result-object p1

    iput-object p1, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    return-void
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoStreamDescription$CodecMode;)Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;->VIDEO_CODEC_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$1;->$SwitchMap$com$ss$bytertc$engine$VideoStreamDescription$CodecMode:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoStreamDescription$CodecMode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;->VIDEO_CODEC_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;->VIDEO_CODEC_MODE_SOFTWARE:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;->VIDEO_CODEC_MODE_HARDWARE:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;->VIDEO_CODEC_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecMode;

    :goto_0
    return-object p1
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;)Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;->VIDEO_CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$1;->$SwitchMap$com$ss$bytertc$engine$VideoStreamDescription$VideoCodecType:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoStreamDescription$VideoCodecType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;->VIDEO_CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;->VIDEO_CODEC_TYPE_BYTEVC1:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;->VIDEO_CODEC_TYPE_H264:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;->VIDEO_CODEC_TYPE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoCodecType;

    :goto_0
    return-object p1
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;)Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;
    .locals 2

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    sget-object v1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$1;->$SwitchMap$com$ss$bytertc$engine$VideoStreamDescription$EncoderPreference:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoStreamDescription$EncoderPreference;->ordinal()I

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
    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_BALANCE:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_QUALITY:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;->VIDEO_ENCODER_PREFERENCE_MAINTAIN_FRAMERATE:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    :goto_0
    return-object v0
.end method

.method private ConvertEnumValue(Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;)Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;
    .locals 1

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    sget-object v0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$1;->$SwitchMap$com$ss$bytertc$engine$VideoStreamDescription$ScaleMode:[I

    invoke-virtual {p1}, Lcom/ss/bytertc/engine/VideoStreamDescription$ScaleMode;->ordinal()I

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

    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_FIT_WITH_FILLING:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_FIT_WITH_CROPPING:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    goto :goto_0

    :cond_2
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_MODE_STRETCH:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;->VIDEO_STREAM_SCALE_MODE_AUTO:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    :goto_0
    return-object p1
.end method


# virtual methods
.method getEncoderPreference()Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->encodePreference:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoEncoderPreference;

    return-object v0
.end method

.method getFrameRate()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->frameRate:I

    return v0
.end method

.method getHeight()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->height:I

    return v0
.end method

.method getMaxKBps()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->maxKbps:I

    return v0
.end method

.method getScaleMode()Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;
    .locals 1

    iget-object v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->scaleMode:Lcom/ss/bytertc/engine/InternalVideoStreamDescription$VideoStreamScaleMode;

    return-object v0
.end method

.method getWidth()I
    .locals 1

    iget v0, p0, Lcom/ss/bytertc/engine/InternalVideoStreamDescription;->width:I

    return v0
.end method
