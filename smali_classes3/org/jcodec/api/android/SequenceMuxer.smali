.class public Lorg/jcodec/api/android/SequenceMuxer;
.super Ljava/lang/Object;
.source "SequenceMuxer.java"


# instance fields
.field private ch:Lorg/jcodec/common/io/SeekableByteChannel;

.field private frameNo:I

.field private muxer:Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

.field private outTrack:Lorg/jcodec/common/MuxerTrack;

.field private size:Lorg/jcodec/common/model/Size;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/api/android/SequenceMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    sget-object v0, Lorg/jcodec/containers/mp4/Brand;->MP4:Lorg/jcodec/containers/mp4/Brand;

    invoke-static {p1, v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->createMP4Muxer(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/containers/mp4/Brand;)Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/api/android/SequenceMuxer;->muxer:Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    return-void
.end method


# virtual methods
.method public encodeImage(Ljava/io/File;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->size:Lorg/jcodec/common/model/Size;

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Lorg/jcodec/common/model/Size;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {v2, v3, v1}, Lorg/jcodec/common/model/Size;-><init>(II)V

    iput-object v2, v0, Lorg/jcodec/api/android/SequenceMuxer;->size:Lorg/jcodec/common/model/Size;

    :cond_0
    iget-object v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->outTrack:Lorg/jcodec/common/MuxerTrack;

    if-nez v1, :cond_1

    iget-object v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->muxer:Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    sget-object v2, Lorg/jcodec/common/Codec;->PNG:Lorg/jcodec/common/Codec;

    iget-object v3, v0, Lorg/jcodec/api/android/SequenceMuxer;->size:Lorg/jcodec/common/model/Size;

    sget-object v4, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v3, v4}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->addVideoTrack(Lorg/jcodec/common/Codec;Lorg/jcodec/common/VideoCodecMeta;)Lorg/jcodec/common/MuxerTrack;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->outTrack:Lorg/jcodec/common/MuxerTrack;

    :cond_1
    iget-object v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->outTrack:Lorg/jcodec/common/MuxerTrack;

    invoke-static/range {p1 .. p1}, Lorg/jcodec/common/io/NIOUtils;->fetchFromFile(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget v3, v0, Lorg/jcodec/api/android/SequenceMuxer;->frameNo:I

    int-to-long v4, v3

    const/16 v6, 0x19

    const-wide/16 v7, 0x1

    int-to-long v9, v3

    sget-object v11, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget v3, v0, Lorg/jcodec/api/android/SequenceMuxer;->frameNo:I

    int-to-long v14, v3

    const/16 v16, 0x0

    move-wide v3, v4

    move v5, v6

    move-wide v6, v7

    move-wide v8, v9

    move-object v10, v11

    move-object v11, v12

    move v12, v13

    move-wide v13, v14

    move/from16 v15, v16

    invoke-static/range {v2 .. v15}, Lorg/jcodec/containers/mp4/MP4Packet;->createMP4Packet(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;IJI)Lorg/jcodec/containers/mp4/MP4Packet;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/jcodec/common/MuxerTrack;->addFrame(Lorg/jcodec/common/model/Packet;)V

    iget v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->frameNo:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lorg/jcodec/api/android/SequenceMuxer;->frameNo:I

    return-void
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/android/SequenceMuxer;->muxer:Lorg/jcodec/containers/mp4/muxer/MP4Muxer;

    invoke-virtual {v0}, Lorg/jcodec/containers/mp4/muxer/MP4Muxer;->finish()V

    iget-object v0, p0, Lorg/jcodec/api/android/SequenceMuxer;->ch:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void
.end method
