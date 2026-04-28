.class public Lcom/bytedance/bae/codec/MediaCodecAACEncoder;
.super Ljava/lang/Object;
.source "MediaCodecAACEncoder.java"


# static fields
.field private static final MAX_WAITING_TIME:I = 0x12c

.field private static final TAG:Ljava/lang/String; = "MediaCodecAACEncoder"


# instance fields
.field private mAACEncoder:Landroid/media/MediaCodec;

.field private mBitrate:I

.field private mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private mChannels:I

.field private mEncodedData:[B

.field private mFrameSize:I

.field private mInputBuffers:[Ljava/nio/ByteBuffer;

.field private mMimeType:Ljava/lang/String;

.field private mOutputBuffers:[Ljava/nio/ByteBuffer;

.field private mProfile:I

.field private mSampleRate:I


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "audio/mp4a-latm"

    iput-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mMimeType:Ljava/lang/String;

    const v0, 0xac44

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mSampleRate:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mChannels:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    const v0, 0xfa00

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBitrate:I

    const/16 v0, 0x400

    iput v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mFrameSize:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const-string v0, "MediaCodecAACEncoder"

    const-string v1, "MediaCodecAAC Encoder Created"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public closeEncoder()V
    .locals 2

    const-string v0, "MediaCodecAACEncoder"

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const-string v1, "close AAC encoder success"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v1, "close AAC encoder failed"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public configAndStartEncoder()Z
    .locals 5

    const-string v0, "MediaCodecAACEncoder"

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mMimeType:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mSampleRate:I

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mChannels:I

    invoke-static {v1, v2, v3}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v1

    const-string v2, "bitrate"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBitrate:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "aac-profile"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "profile"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "max-input-size"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mChannels:I

    iget v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mFrameSize:I

    mul-int v3, v3, v4

    mul-int/lit8 v3, v3, 0x64

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4, v4, v3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-string v1, "config AAC encoder success"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v1, "Config and Start Encoder Error"

    invoke-static {v0, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public encodeProcess([B)Z
    .locals 11

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mEncodedData:[B

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v5

    const/16 v1, 0x15

    if-ltz v5, :cond_2

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v1, :cond_1

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v5}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getInputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mInputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v2, v2, v5

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :goto_0
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const/4 v6, 0x0

    array-length v7, p1

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :cond_2
    iget-object p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v3, 0x0

    invoke-virtual {p1, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v2, v2, Landroid/media/MediaCodec$BufferInfo;->size:I

    const/4 v3, 0x1

    if-lez v2, :cond_5

    if-gez p1, :cond_3

    goto :goto_2

    :cond_3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mOutputBuffers:[Ljava/nio/ByteBuffer;

    aget-object v1, v1, p1

    iget-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    :goto_1
    new-array v4, v2, [B

    iput-object v4, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mEncodedData:[B

    iget-object v5, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v5, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v1, v4, v5, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1, p1, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_2
    return v3

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "MediaCodecAACEncoder"

    const-string v1, "AAC Encoder Encode failed"

    invoke-static {p1, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public getEncodedData()[B
    .locals 1

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mEncodedData:[B

    return-object v0
.end method

.method public getFrameSize()I
    .locals 1

    iget v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mFrameSize:I

    return v0
.end method

.method public openEncoder()Z
    .locals 3

    const-string v0, "MediaCodecAACEncoder"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mMimeType:Ljava/lang/String;

    invoke-static {v2}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v2

    iput-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const-string v2, "open AAC encoder success"

    invoke-static {v0, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v0, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1

    :catch_0
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const-string v2, "Open AAC encoder failed"

    invoke-static {v0, v2}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public setBitRateValue(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBitrate:I

    return-void
.end method

.method public setBitrate(I)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mMimeType:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mSampleRate:I

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mChannels:I

    invoke-static {v1, v2, v3}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v1

    const-string v2, "bitrate"

    invoke-virtual {v1, v2, p1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v2, "aac-profile"

    iget v3, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v2, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4, v4, v3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mAACEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mBitrate:I

    return v3

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "MediaCodecAACEncoder"

    const-string v1, "Config and Start Encoder Error"

    invoke-static {p1, v1}, Lcom/bytedance/bae/base/BaeLogging;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public setChannelsValue(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mChannels:I

    return-void
.end method

.method public setProfileValue(Ljava/lang/String;)V
    .locals 2

    const-string v0, "he_aac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0x800

    if-eqz v0, :cond_0

    const/4 p1, 0x5

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    iput v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mFrameSize:I

    goto :goto_0

    :cond_0
    const-string v0, "he_aac_v2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x1d

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    iput v1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mFrameSize:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mProfile:I

    const/16 p1, 0x400

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mFrameSize:I

    :goto_0
    return-void
.end method

.method public setSampeRateValue(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/bae/codec/MediaCodecAACEncoder;->mSampleRate:I

    return-void
.end method
