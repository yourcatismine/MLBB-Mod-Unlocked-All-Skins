.class public Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;
.super Ljava/lang/Object;
.source "MPSMediaInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/mpeg12/MPSMediaInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MPEGTrackMetadata"
.end annotation


# instance fields
.field codec:Lorg/jcodec/common/Codec;

.field probeData:Ljava/nio/ByteBuffer;

.field streamId:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTrackMetadata;->streamId:I

    return-void
.end method


# virtual methods
.method public getAudioFormat()Lorg/jcodec/common/AudioFormat;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getChannelLables()[Lorg/jcodec/common/model/ChannelLabel;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCodedSize()Lorg/jcodec/common/model/Size;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDisplaySize()Lorg/jcodec/common/model/Size;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDuration()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getFourcc()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFps()F
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getFpsR()Lorg/jcodec/common/model/Rational;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getNumFrames()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getTimecode()Lorg/jcodec/codecs/mpeg12/MPSMediaInfo$MPEGTimecodeMetadata;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
