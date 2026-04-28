.class public Lcom/bytedance/bae/codec/MediaCodecAACDecoder;
.super Ljava/lang/Object;
.source "MediaCodecAACDecoder.java"


# static fields
.field private static final MAX_WAITING_TIME:I = 0x12c

.field private static final TAG:Ljava/lang/String; = "MediaCodecAACDecoder"


# instance fields
.field private input_ts:J

.field private mAACDecoder:Landroid/media/MediaCodec;

.field private mAsc:[B

.field private mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private mChannels:I

.field private mDecodedData:[B

.field private mHasADTS:I

.field private mInputBuffers:[Ljava/nio/ByteBuffer;

.field private mMimeType:Ljava/lang/String;

.field private mOutputBuffers:[Ljava/nio/ByteBuffer;

.field private mOutputFormat:Landroid/media/MediaFormat;

.field private mProfile:I

.field private mSampleRate:I

.field private output_ts:J


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "audio/mp4a-latm"

    iput-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mMimeType:Ljava/lang/String;

    const v0, 0xac44

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mSampleRate:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mChannels:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mProfile:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mHasADTS:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->input_ts:J

    iput-wide v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->output_ts:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    const-string v0, "MediaCodecAACDecoder"

    const-string v1, "MediaCodecAAC Decoder Created"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private genAsc()V
    .locals 11

    iget v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mProfile:I

    const/4 v1, 0x4

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    new-array v3, v2, [B

    iput-object v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAsc:[B

    goto :goto_0

    :cond_0
    new-array v3, v1, [B

    iput-object v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAsc:[B

    :goto_0
    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mSampleRate:I

    const/4 v4, 0x7

    const/4 v5, 0x3

    const/4 v6, 0x0

    const v7, 0xbb80

    if-ne v7, v3, :cond_1

    const/4 v1, 0x6

    const/4 v1, 0x3

    const/4 v3, 0x6

    goto :goto_1

    :cond_1
    const v7, 0xac44

    if-ne v7, v3, :cond_2

    const/4 v3, 0x7

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_1
    iget v7, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mChannels:I

    const/4 v8, 0x1

    if-ne v8, v7, :cond_3

    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    if-ne v2, v7, :cond_4

    const/4 v7, 0x2

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    int-to-byte v9, v0

    if-ne v2, v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAsc:[B

    shl-int/lit8 v2, v9, 0x3

    shr-int/lit8 v3, v1, 0x1

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v6

    shl-int/2addr v1, v4

    shl-int/lit8 v2, v7, 0x3

    or-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, v0, v8

    goto :goto_3

    :cond_5
    const/4 v10, 0x5

    if-ne v10, v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAsc:[B

    shl-int/2addr v9, v5

    shr-int/lit8 v10, v3, 0x1

    or-int/2addr v9, v10

    int-to-byte v9, v9

    aput-byte v9, v0, v6

    shl-int/2addr v3, v4

    shl-int/2addr v7, v5

    or-int/2addr v3, v7

    shr-int/lit8 v7, v1, 0x1

    or-int/2addr v3, v7

    int-to-byte v3, v3

    aput-byte v3, v0, v8

    shl-int/2addr v1, v4

    or-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    aput-byte v6, v0, v5

    goto :goto_3

    :cond_6
    const/16 v7, 0x1d

    if-ne v7, v0, :cond_7

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAsc:[B

    shl-int/lit8 v7, v9, 0x3

    shr-int/lit8 v9, v3, 0x1

    or-int/2addr v7, v9

    int-to-byte v7, v7

    aput-byte v7, v0, v6

    shl-int/2addr v3, v4

    or-int/lit8 v3, v3, 0x8

    shr-int/lit8 v7, v1, 0x1

    or-int/2addr v3, v7

    int-to-byte v3, v3

    aput-byte v3, v0, v8

    shl-int/2addr v1, v4

    or-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    aput-byte v1, v0, v2

    aput-byte v6, v0, v5

    :cond_7
    :goto_3
    return-void
.end method


# virtual methods
.method public closeDecoder()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "MediaCodecAACDecoder"

    const-string v1, "close AAC decoder failed"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public configAndStartDecoder()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mMimeType:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mSampleRate:I

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mChannels:I

    invoke-static {v1, v2, v3}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v1

    const-string v2, "aac-profile"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mProfile:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "is-adts"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mHasADTS:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "aac-max-output-channel_count"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mChannels:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->genAsc()V

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAsc:[B

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    const-string v3, "csd-0"

    invoke-virtual {v1, v3, v2}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v3, v0}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    invoke-virtual {p0}, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->closeDecoder()V

    const-string v1, "MediaCodecAACDecoder"

    const-string v2, "Config and Start Decoder Error"

    invoke-static {v1, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public decodeProcess([B)Z
    .locals 12

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mDecodedData:[B

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v5

    const-wide/32 v1, 0xf4240

    const/16 v3, 0x15

    if-ltz v5, :cond_2

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v3, :cond_1

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v4, v5}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v4}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v4

    iput-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mInputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v4, v4, v5

    array-length v6, p1

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :goto_0
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v4, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    const/4 v6, 0x0

    array-length v7, p1

    iget-wide v8, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->input_ts:J

    mul-long v8, v8, v1

    iget p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mSampleRate:I

    int-to-long v10, p1

    div-long/2addr v8, v10

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :cond_2
    iget-object p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v5, 0x0

    invoke-virtual {p1, v4, v5, v6}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    const/4 v5, 0x1

    if-lez v4, :cond_5

    if-gez p1, :cond_3

    goto :goto_2

    :cond_3
    iget-object v6, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v6, v6, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v8, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mSampleRate:I

    int-to-long v8, v8

    mul-long v6, v6, v8

    div-long/2addr v6, v1

    iput-wide v6, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->output_ts:J

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_4

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mOutputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v1, v1, p1

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :goto_1
    new-array v2, v4, [B

    iput-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mDecodedData:[B

    iget-object v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v1, v2, v3, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1}, Landroid/media/MediaCodec;->getOutputFormat(I)Landroid/media/MediaFormat;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mOutputFormat:Landroid/media/MediaFormat;

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_2
    return v5

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "MediaCodecAACDecoder"

    const-string v1, "AAC Decoder Decode failed"

    invoke-static {p1, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public getDecodedData()[B
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mDecodedData:[B

    return-object v0
.end method

.method public getOutputChannels()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mOutputFormat:Landroid/media/MediaFormat;

    const-string v1, "channel-count"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getOutputSampleRate()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mOutputFormat:Landroid/media/MediaFormat;

    const-string v1, "sample-rate"

    invoke-virtual {v0, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getOutputTs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->output_ts:J

    return-wide v0
.end method

.method public openEncoder()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mMimeType:Ljava/lang/String;

    invoke-static {v1}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mAACDecoder:Landroid/media/MediaCodec;

    const-string v1, "MediaCodecAACDecoder"

    const-string v2, "Open AAC Decoder failed"

    invoke-static {v1, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public setADTSValue(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mHasADTS:I

    return-void
.end method

.method public setChannelsValue(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mChannels:I

    return-void
.end method

.method public setInputTs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->input_ts:J

    return-void
.end method

.method public setProfileValue(Ljava/lang/String;)V
    .locals 1

    const-string v0, "he_aac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x5

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mProfile:I

    goto :goto_0

    :cond_0
    const-string v0, "he_aac_v2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1d

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mProfile:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mProfile:I

    :goto_0
    return-void
.end method

.method public setSampeRateValue(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACDecoder;->mSampleRate:I

    return-void
.end method
