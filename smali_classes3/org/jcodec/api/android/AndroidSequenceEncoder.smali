.class public Lorg/jcodec/api/android/AndroidSequenceEncoder;
.super Lorg/jcodec/api/SequenceEncoder;
.source "AndroidSequenceEncoder.java"


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v3, Lorg/jcodec/common/Format;->MOV:Lorg/jcodec/common/Format;

    sget-object v4, Lorg/jcodec/common/Codec;->H264:Lorg/jcodec/common/Codec;

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/api/SequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;Lorg/jcodec/common/Format;Lorg/jcodec/common/Codec;Lorg/jcodec/common/Codec;)V

    return-void
.end method

.method public static create24Fps(Ljava/io/File;)Lorg/jcodec/api/android/AndroidSequenceEncoder;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    const/16 v1, 0x18

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)V

    return-object v0
.end method

.method public static create25Fps(Ljava/io/File;)Lorg/jcodec/api/android/AndroidSequenceEncoder;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    const/16 v1, 0x19

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)V

    return-object v0
.end method

.method public static create2997Fps(Ljava/io/File;)Lorg/jcodec/api/android/AndroidSequenceEncoder;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    const/16 v1, 0x7530

    const/16 v2, 0x3e9

    invoke-static {v1, v2}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)V

    return-object v0
.end method

.method public static create30Fps(Ljava/io/File;)Lorg/jcodec/api/android/AndroidSequenceEncoder;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    const/16 v1, 0x1e

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)V

    return-object v0
.end method

.method public static createSequenceEncoder(Ljava/io/File;I)Lorg/jcodec/api/android/AndroidSequenceEncoder;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidSequenceEncoder;

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lorg/jcodec/common/model/Rational;->R(II)Lorg/jcodec/common/model/Rational;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;Lorg/jcodec/common/model/Rational;)V

    return-object v0
.end method


# virtual methods
.method public encodeImage(Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/scale/BitmapUtil;->fromBitmap(Landroid/graphics/Bitmap;)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/jcodec/api/android/AndroidSequenceEncoder;->encodeNativeFrame(Lorg/jcodec/common/model/Picture;)V

    return-void
.end method
