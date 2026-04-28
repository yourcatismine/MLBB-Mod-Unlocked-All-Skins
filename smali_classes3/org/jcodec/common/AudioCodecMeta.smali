.class public Lorg/jcodec/common/AudioCodecMeta;
.super Lorg/jcodec/common/CodecMeta;
.source "AudioCodecMeta.java"


# instance fields
.field private bytesPerFrame:I

.field private bytesPerPacket:I

.field private channelCount:I

.field private endian:Ljava/nio/ByteOrder;

.field private labels:[Lorg/jcodec/common/model/Label;

.field private pcm:Z

.field private sampleRate:I

.field private sampleSize:I

.field private samplesPerPacket:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/common/CodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public static createAudioCodecMeta(Ljava/lang/String;IIILjava/nio/ByteOrder;Z[Lorg/jcodec/common/model/Label;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 1

    new-instance v0, Lorg/jcodec/common/AudioCodecMeta;

    invoke-direct {v0, p0, p7}, Lorg/jcodec/common/AudioCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    iput p1, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    iput p2, v0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    iput p3, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleRate:I

    iput-object p4, v0, Lorg/jcodec/common/AudioCodecMeta;->endian:Ljava/nio/ByteOrder;

    iput-boolean p5, v0, Lorg/jcodec/common/AudioCodecMeta;->pcm:Z

    iput-object p6, v0, Lorg/jcodec/common/AudioCodecMeta;->labels:[Lorg/jcodec/common/model/Label;

    return-object v0
.end method

.method public static createAudioCodecMeta2(Ljava/lang/String;IIILjava/nio/ByteOrder;Z[Lorg/jcodec/common/model/Label;IIILjava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 1

    new-instance v0, Lorg/jcodec/common/AudioCodecMeta;

    invoke-direct {v0, p0, p10}, Lorg/jcodec/common/AudioCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    iput p1, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    iput p2, v0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    iput p3, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleRate:I

    iput-object p4, v0, Lorg/jcodec/common/AudioCodecMeta;->endian:Ljava/nio/ByteOrder;

    iput p7, v0, Lorg/jcodec/common/AudioCodecMeta;->samplesPerPacket:I

    iput p8, v0, Lorg/jcodec/common/AudioCodecMeta;->bytesPerPacket:I

    iput p9, v0, Lorg/jcodec/common/AudioCodecMeta;->bytesPerFrame:I

    iput-boolean p5, v0, Lorg/jcodec/common/AudioCodecMeta;->pcm:Z

    iput-object p6, v0, Lorg/jcodec/common/AudioCodecMeta;->labels:[Lorg/jcodec/common/model/Label;

    return-object v0
.end method

.method public static createAudioCodecMeta3(Ljava/lang/String;Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;Z[Lorg/jcodec/common/model/Label;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 1

    new-instance v0, Lorg/jcodec/common/AudioCodecMeta;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/common/AudioCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getSampleSizeInBits()I

    move-result p0

    shr-int/lit8 p0, p0, 0x3

    iput p0, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getChannels()I

    move-result p0

    iput p0, v0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result p0

    iput p0, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleRate:I

    invoke-virtual {p2}, Lorg/jcodec/common/AudioFormat;->isBigEndian()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_0

    :cond_0
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    :goto_0
    iput-object p0, v0, Lorg/jcodec/common/AudioCodecMeta;->endian:Ljava/nio/ByteOrder;

    iput-boolean p3, v0, Lorg/jcodec/common/AudioCodecMeta;->pcm:Z

    iput-object p4, v0, Lorg/jcodec/common/AudioCodecMeta;->labels:[Lorg/jcodec/common/model/Label;

    return-object v0
.end method

.method public static fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 2

    new-instance v0, Lorg/jcodec/common/AudioCodecMeta;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lorg/jcodec/common/AudioCodecMeta;-><init>(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    invoke-virtual {p0}, Lorg/jcodec/common/AudioFormat;->getSampleSizeInBits()I

    move-result v1

    shr-int/lit8 v1, v1, 0x3

    iput v1, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    invoke-virtual {p0}, Lorg/jcodec/common/AudioFormat;->getChannels()I

    move-result v1

    iput v1, v0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    invoke-virtual {p0}, Lorg/jcodec/common/AudioFormat;->getSampleRate()I

    move-result v1

    iput v1, v0, Lorg/jcodec/common/AudioCodecMeta;->sampleRate:I

    invoke-virtual {p0}, Lorg/jcodec/common/AudioFormat;->isBigEndian()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_0

    :cond_0
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    :goto_0
    iput-object p0, v0, Lorg/jcodec/common/AudioCodecMeta;->endian:Ljava/nio/ByteOrder;

    const/4 p0, 0x0

    iput-boolean p0, v0, Lorg/jcodec/common/AudioCodecMeta;->pcm:Z

    return-object v0
.end method


# virtual methods
.method public getBytesPerFrame()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->bytesPerFrame:I

    return v0
.end method

.method public getBytesPerPacket()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->bytesPerPacket:I

    return v0
.end method

.method public getChannelCount()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    return v0
.end method

.method public getChannelLabels()[Lorg/jcodec/common/model/Label;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/AudioCodecMeta;->labels:[Lorg/jcodec/common/model/Label;

    return-object v0
.end method

.method public getEndian()Ljava/nio/ByteOrder;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/AudioCodecMeta;->endian:Ljava/nio/ByteOrder;

    return-object v0
.end method

.method public getFormat()Lorg/jcodec/common/AudioFormat;
    .locals 7

    new-instance v6, Lorg/jcodec/common/AudioFormat;

    iget v1, p0, Lorg/jcodec/common/AudioCodecMeta;->sampleRate:I

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    shl-int/lit8 v2, v0, 0x3

    iget v3, p0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    const/4 v4, 0x1

    iget-object v0, p0, Lorg/jcodec/common/AudioCodecMeta;->endian:Ljava/nio/ByteOrder;

    sget-object v5, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v0, v5, :cond_0

    const/4 v0, 0x1

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_0
    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/common/AudioFormat;-><init>(IIIZZ)V

    return-object v6
.end method

.method public getFrameSize()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    iget v1, p0, Lorg/jcodec/common/AudioCodecMeta;->channelCount:I

    mul-int v0, v0, v1

    return v0
.end method

.method public getSampleRate()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->sampleRate:I

    return v0
.end method

.method public getSampleSize()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->sampleSize:I

    return v0
.end method

.method public getSamplesPerPacket()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/AudioCodecMeta;->samplesPerPacket:I

    return v0
.end method

.method public isPCM()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/common/AudioCodecMeta;->pcm:Z

    return v0
.end method
