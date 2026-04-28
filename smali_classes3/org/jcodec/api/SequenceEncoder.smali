.class public Lorg/jcodec/api/SequenceEncoder;
.super Ljava/lang/Object;
.source "SequenceEncoder.java"


# instance fields
.field private fps:Lorg/jcodec/common/model/Rational;

.field private frameNo:I

.field private pixelStore:Lorg/jcodec/api/transcode/PixelStore;

.field private sink:Lorg/jcodec/api/transcode/Sink;

.field private timestamp:I

.field private transform:Lorg/jcodec/scale/Transform;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lorg/jcodec/api/SequenceEncoder;->fps:Lorg/jcodec/common/model/Rational;

    invoke-static {p1, p3, p4, p5}, Lorg/jcodec/api/transcode/SinkImpl;->createWithStream(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)Lorg/jcodec/api/transcode/SinkImpl;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {p1}, Lorg/jcodec/api/transcode/Sink;->init()V

    iget-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {p1}, Lorg/jcodec/api/transcode/Sink;->getInputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    iget-object p2, p0, Lorg/jcodec/api/SequenceEncoder;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {p2}, Lorg/jcodec/api/transcode/Sink;->getInputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/jcodec/scale/ColorUtil;->getTransform(Lorg/jcodec/common/model/ColorSpace;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/scale/Transform;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->transform:Lorg/jcodec/scale/Transform;

    :cond_0
    new-instance p1, Lorg/jcodec/api/transcode/PixelStoreImpl;

    invoke-direct {p1}, Lorg/jcodec/api/transcode/PixelStoreImpl;-><init>()V

    iput-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    return-void
.end method

.method public static create24Fps(Ljava/io/File;)Lorg/jcodec/api/SequenceEncoder;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lorg/jcodec/api/SequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    const/16 p0, 0x18

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v2

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-object v6
.end method

.method public static create25Fps(Ljava/io/File;)Lorg/jcodec/api/SequenceEncoder;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lorg/jcodec/api/SequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    const/16 p0, 0x19

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v2

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-object v6
.end method

.method public static create2997Fps(Ljava/io/File;)Lorg/jcodec/api/SequenceEncoder;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lorg/jcodec/api/SequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    const/16 p0, 0x7530

    const/16 v0, 0x3e9

    invoke-static {p0, v0}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v2

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-object v6
.end method

.method public static create30Fps(Ljava/io/File;)Lorg/jcodec/api/SequenceEncoder;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lorg/jcodec/api/SequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    const/16 p0, 0x1e

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v2

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-object v6
.end method

.method public static createSequenceEncoder(Ljava/io/File;I)Lorg/jcodec/api/SequenceEncoder;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lorg/jcodec/api/SequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v1

    const/4 p0, 0x1

    invoke-static {p1, p0}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v2

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-object v6
.end method

.method public static createWithFps(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)Lorg/jcodec/api/SequenceEncoder;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v6, Lorg/jcodec/api/SequenceEncoder;

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-object v6
.end method


# virtual methods
.method public encodeNativeFrame(Lorg/jcodec/common/model/Picture;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lorg/jcodec/api/SequenceEncoder;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {v0}, Lorg/jcodec/api/transcode/Sink;->getInputColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lorg/jcodec/api/SequenceEncoder;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    invoke-interface {v1, v2, v3, v0}, Lorg/jcodec/api/transcode/PixelStore;->getPicture(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/api/SequenceEncoder;->transform:Lorg/jcodec/scale/Transform;

    invoke-virtual {v1}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v3

    invoke-interface {v2, p1, v3}, Lorg/jcodec/scale/Transform;->transform(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;-><init>(Lorg/jcodec/common/model/Picture;I)V

    :goto_0
    const/4 v2, 0x0

    iget p1, p0, Lorg/jcodec/api/SequenceEncoder;->timestamp:I

    int-to-long v3, p1

    iget-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Rational;->getNum()I

    move-result v5

    iget-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result p1

    int-to-long v6, p1

    iget p1, p0, Lorg/jcodec/api/SequenceEncoder;->frameNo:I

    int-to-long v8, p1

    sget-object v10, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lorg/jcodec/common/model/Packet;->createPacket(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;)Lorg/jcodec/common/model/Packet;

    move-result-object p1

    iget-object v2, p0, Lorg/jcodec/api/SequenceEncoder;->sink:Lorg/jcodec/api/transcode/Sink;

    new-instance v3, Lorg/jcodec/api/transcode/VideoFrameWithPacket;

    invoke-direct {v3, p1, v1}, Lorg/jcodec/api/transcode/VideoFrameWithPacket;-><init>(Lorg/jcodec/common/model/Packet;Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    invoke-interface {v2, v3}, Lorg/jcodec/api/transcode/Sink;->outputVideoFrame(Lorg/jcodec/api/transcode/VideoFrameWithPacket;)V

    if-eqz v0, :cond_1

    iget-object p1, p0, Lorg/jcodec/api/SequenceEncoder;->pixelStore:Lorg/jcodec/api/transcode/PixelStore;

    invoke-interface {p1, v1}, Lorg/jcodec/api/transcode/PixelStore;->putBack(Lorg/jcodec/api/transcode/PixelStore$LoanerPicture;)V

    :cond_1
    iget p1, p0, Lorg/jcodec/api/SequenceEncoder;->timestamp:I

    iget-object v0, p0, Lorg/jcodec/api/SequenceEncoder;->fps:Lorg/jcodec/common/model/Rational;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Rational;->getDen()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/api/SequenceEncoder;->timestamp:I

    iget p1, p0, Lorg/jcodec/api/SequenceEncoder;->frameNo:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/api/SequenceEncoder;->frameNo:I

    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The input images is expected in RGB color."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public finish()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/api/SequenceEncoder;->sink:Lorg/jcodec/api/transcode/Sink;

    invoke-interface {v0}, Lorg/jcodec/api/transcode/Sink;->finish()V

    return-void
.end method
