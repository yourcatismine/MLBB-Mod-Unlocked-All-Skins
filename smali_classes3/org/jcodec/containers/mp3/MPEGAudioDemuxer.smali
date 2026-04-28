.class public Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;
.super Ljava/lang/Object;
.source "MPEGAudioDemuxer.java"

# interfaces
.implements Lorg/jcodec/common/Demuxer;
.implements Lorg/jcodec/common/DemuxerTrack;


# static fields
.field private static final BITRATE:I

.field private static final CHANNELS:I

.field private static final LAYER:I

.field private static final MAX_FRAME_SIZE:I = 0x6c0

.field private static final MIN_FRAME_SIZE:I = 0x34

.field private static final MPEG1:I = 0x3

.field private static final MPEG2:I = 0x2

.field private static final MPEG25:I

.field private static final PADDING:I

.field private static final SAMPLE_RATE:I

.field private static final SYNC:I

.field private static final VERSION:I

.field private static bitrateTable:[[[I

.field private static freqTab:[I

.field private static rateReductTab:[I


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private eof:Z

.field private frameNo:I

.field private meta:Lorg/jcodec/common/DemuxerTrackMeta;

.field private readBuffer:Ljava/nio/ByteBuffer;

.field private runningFour:I

.field private sampleRate:I

.field private tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x6

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->CHANNELS:I

    const/16 v0, 0x9

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->PADDING:I

    const/16 v0, 0xa

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->SAMPLE_RATE:I

    const/16 v0, 0xc

    const/4 v3, 0x4

    invoke-static {v0, v3}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->BITRATE:I

    const/16 v0, 0x13

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->VERSION:I

    const/16 v0, 0x11

    invoke-static {v0, v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->LAYER:I

    const/16 v0, 0x15

    const/16 v4, 0xb

    invoke-static {v0, v4}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->field(II)I

    move-result v0

    sput v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->SYNC:I

    new-array v0, v1, [[[I

    const/4 v4, 0x3

    new-array v5, v4, [[I

    const/16 v6, 0xf

    new-array v7, v6, [I

    fill-array-data v7, :array_0

    const/4 v8, 0x0

    aput-object v7, v5, v8

    new-array v7, v6, [I

    fill-array-data v7, :array_1

    aput-object v7, v5, v2

    new-array v7, v6, [I

    fill-array-data v7, :array_2

    aput-object v7, v5, v1

    aput-object v5, v0, v8

    new-array v5, v4, [[I

    new-array v7, v6, [I

    fill-array-data v7, :array_3

    aput-object v7, v5, v8

    new-array v7, v6, [I

    fill-array-data v7, :array_4

    aput-object v7, v5, v2

    new-array v6, v6, [I

    fill-array-data v6, :array_5

    aput-object v6, v5, v1

    aput-object v5, v0, v2

    sput-object v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->bitrateTable:[[[I

    new-array v0, v4, [I

    fill-array-data v0, :array_6

    sput-object v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->freqTab:[I

    new-array v0, v3, [I

    fill-array-data v0, :array_7

    sput-object v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->rateReductTab:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x20
        0x40
        0x60
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x120
        0x140
        0x160
        0x180
        0x1a0
        0x1c0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x20
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x140
        0x180
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0xa0
        0xc0
        0xe0
        0x100
        0x140
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x20
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0x90
        0xa0
        0xb0
        0xc0
        0xe0
        0x100
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x8
        0x10
        0x18
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0x90
        0xa0
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x8
        0x10
        0x18
        0x20
        0x28
        0x30
        0x38
        0x40
        0x50
        0x60
        0x70
        0x80
        0x90
        0xa0
    .end array-data

    :array_6
    .array-data 4
        0xac44
        0xbb80
        0x7d00
    .end array-data

    :array_7
    .array-data 4
        0x2
        0x0
        0x1
        0x0
    .end array-data
.end method

.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    const/high16 p1, 0x40000

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readMoreData()V

    iget-object p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    const/4 v0, 0x4

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->eof:Z

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    invoke-static {p1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->skipJunk()Z

    move-result p1

    iput-boolean p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->eof:Z

    :cond_1
    invoke-direct {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->extractMeta()V

    :goto_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->tracks:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static calcFrameSize(I)I
    .locals 7

    sget v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->BITRATE:I

    invoke-static {p0, v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v0

    sget v1, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->LAYER:I

    invoke-static {p0, v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v1

    const/4 v2, 0x3

    rsub-int/lit8 v1, v1, 0x3

    sget v3, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->VERSION:I

    invoke-static {p0, v3}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v3, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sget-object v6, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->bitrateTable:[[[I

    aget-object v2, v6, v2

    aget-object v2, v2, v1

    aget v0, v2, v0

    mul-int/lit16 v0, v0, 0x3e8

    sget-object v2, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->freqTab:[I

    sget v6, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->SAMPLE_RATE:I

    invoke-static {p0, v6}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v6

    aget v2, v2, v6

    sget-object v6, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->rateReductTab:[I

    aget v6, v6, v3

    shr-int/2addr v2, v6

    sget v6, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->PADDING:I

    invoke-static {p0, v6}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result p0

    if-eqz v3, :cond_1

    const/4 v6, 0x2

    if-ne v3, v6, :cond_2

    :cond_1
    const/4 v4, 0x1

    :cond_2
    if-eqz v1, :cond_4

    if-eq v1, v5, :cond_3

    mul-int/lit16 v0, v0, 0x90

    shl-int v1, v2, v4

    div-int/2addr v0, v1

    add-int/2addr v0, p0

    return v0

    :cond_3
    mul-int/lit16 v0, v0, 0x90

    div-int/2addr v0, v2

    add-int/2addr v0, p0

    return v0

    :cond_4
    mul-int/lit8 v0, v0, 0xc

    div-int/2addr v0, v2

    add-int/2addr v0, p0

    mul-int/lit8 v0, v0, 0x4

    return v0
.end method

.method private extractMeta()V
    .locals 24

    move-object/from16 v0, p0

    iget v1, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    invoke-static {v1}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget v1, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    sget v2, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->LAYER:I

    invoke-static {v1, v2}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v1

    const/4 v2, 0x3

    rsub-int/lit8 v1, v1, 0x3

    iget v3, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    sget v4, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->CHANNELS:I

    invoke-static {v3, v4}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ne v3, v2, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x2

    :goto_0
    iget v2, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    sget v3, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->VERSION:I

    invoke-static {v2, v3}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v2

    sget-object v3, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->freqTab:[I

    iget v6, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    sget v7, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->SAMPLE_RATE:I

    invoke-static {v6, v7}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v6

    aget v3, v3, v6

    sget-object v6, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->rateReductTab:[I

    aget v2, v6, v2

    shr-int v9, v3, v2

    iput v9, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->sampleRate:I

    const-string v6, ".mp3"

    const/16 v7, 0x10

    sget-object v10, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v6 .. v13}, Lorg/jcodec/common/AudioCodecMeta;->createAudioCodecMeta(Ljava/lang/String;IIILjava/nio/ByteOrder;Z[Lorg/jcodec/common/model/Label;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object v23

    if-ne v1, v5, :cond_2

    sget-object v1, Lorg/jcodec/common/Codec;->MP3:Lorg/jcodec/common/Codec;

    :goto_1
    move-object/from16 v16, v1

    goto :goto_2

    :cond_2
    if-ne v1, v4, :cond_3

    sget-object v1, Lorg/jcodec/common/Codec;->MP2:Lorg/jcodec/common/Codec;

    goto :goto_1

    :cond_3
    sget-object v1, Lorg/jcodec/common/Codec;->MP1:Lorg/jcodec/common/Codec;

    goto :goto_1

    :goto_2
    new-instance v1, Lorg/jcodec/common/DemuxerTrackMeta;

    sget-object v15, Lorg/jcodec/common/TrackType;->AUDIO:Lorg/jcodec/common/TrackType;

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object v14, v1

    invoke-direct/range {v14 .. v23}, Lorg/jcodec/common/DemuxerTrackMeta;-><init>(Lorg/jcodec/common/TrackType;Lorg/jcodec/common/Codec;D[IILjava/nio/ByteBuffer;Lorg/jcodec/common/VideoCodecMeta;Lorg/jcodec/common/AudioCodecMeta;)V

    iput-object v1, v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->meta:Lorg/jcodec/common/DemuxerTrackMeta;

    return-void
.end method

.method private static field(II)I
    .locals 1

    const/4 v0, 0x1

    shl-int p1, v0, p1

    sub-int/2addr p1, v0

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    return p0
.end method

.method private static getField(II)I
    .locals 1

    const v0, 0xffff

    and-int/2addr v0, p1

    shr-int/2addr p0, v0

    shr-int/lit8 p1, p1, 0x10

    and-int/2addr p0, p1

    return p0
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 6

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    invoke-static {v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {v0, p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->skipJunkBB(ILjava/nio/ByteBuffer;)I

    move-result v0

    :cond_1
    invoke-static {v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->calcFrameSize(I)I

    move-result v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    if-ge v4, v3, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    if-lez v3, :cond_3

    add-int/lit8 v4, v3, -0x4

    invoke-static {p0, v4}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    goto :goto_0

    :cond_3
    invoke-static {v0, p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->skipJunkBB(ILjava/nio/ByteBuffer;)I

    move-result v0

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    const/4 v5, 0x4

    if-lt v4, v5, :cond_4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/16 v4, 0x34

    if-lt v3, v4, :cond_4

    const/16 v4, 0x6c0

    if-gt v3, v4, :cond_4

    invoke-static {v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result v3

    if-eqz v3, :cond_4

    add-int/lit8 v2, v2, 0x1

    :cond_4
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-ge v3, v5, :cond_0

    :goto_1
    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v1

    return v2
.end method

.method private readFrame(Ljava/nio/ByteBuffer;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    shr-int/lit8 v1, v1, 0x18

    int-to-byte v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    shl-int/lit8 v1, v1, 0x8

    iput v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    iget-object v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readMoreData()V

    :cond_0
    iget-object v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    iget-object v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v1, v2

    iput v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private readMoreData()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-interface {v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method

.method private skipJunk()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    invoke-static {v2}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    iget-object v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-direct {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readMoreData()V

    :cond_0
    iget-object v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    iget v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    shl-int/lit8 v2, v2, 0x8

    iput v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    iget-object v3, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    iput v2, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_1
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v0

    const-string v0, "[mp3demuxer] Skipped %d bytes of junk"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    return v2
.end method

.method private static skipJunkBB(ILjava/nio/ByteBuffer;)I
    .locals 1

    :goto_0
    invoke-static {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    shl-int/lit8 p0, p0, 0x8

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr p0, v0

    goto :goto_0

    :cond_0
    return p0
.end method

.method private static validHeader(I)Z
    .locals 3

    sget v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->SYNC:I

    invoke-static {p0, v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v0

    const/16 v1, 0x7ff

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    sget v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->LAYER:I

    invoke-static {p0, v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v0

    if-nez v0, :cond_1

    return v2

    :cond_1
    sget v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->SAMPLE_RATE:I

    invoke-static {p0, v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    return v2

    :cond_2
    sget v0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->BITRATE:I

    invoke-static {p0, v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->getField(II)I

    move-result p0

    const/16 v0, 0xf

    if-ne p0, v0, :cond_3

    return v2

    :cond_3
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->tracks:Ljava/util/List;

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->meta:Lorg/jcodec/common/DemuxerTrackMeta;

    return-object v0
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->tracks:Ljava/util/List;

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->eof:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    invoke-static {v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->validHeader(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->skipJunk()Z

    move-result v0

    iput-boolean v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->eof:Z

    :cond_1
    iget v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->runningFour:I

    invoke-static {v0}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->calcFrameSize(I)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->readFrame(Ljava/nio/ByteBuffer;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->eof:Z

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance v0, Lorg/jcodec/common/model/Packet;

    iget v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->frameNo:I

    mul-int/lit16 v3, v1, 0x480

    int-to-long v3, v3

    iget v5, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->sampleRate:I

    const-wide/16 v6, 0x480

    int-to-long v8, v1

    sget-object v10, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v12}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    iget v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->frameNo:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/containers/mp3/MPEGAudioDemuxer;->frameNo:I

    return-object v0
.end method
