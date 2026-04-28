.class public Lorg/jcodec/api/android/AndroidFrameGrab;
.super Lorg/jcodec/api/FrameGrab;
.source "AndroidFrameGrab.java"


# direct methods
.method public constructor <init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/api/FrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    return-void
.end method

.method public static createAndroidFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/android/AndroidFrameGrab;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->createFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    new-instance v0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getVideoTrack()Lorg/jcodec/common/SeekableDemuxerTrack;

    move-result-object v1

    invoke-virtual {p0}, Lorg/jcodec/api/FrameGrab;->getDecoder()Lorg/jcodec/api/specific/ContainerAdaptor;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/jcodec/api/android/AndroidFrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    return-object v0
.end method

.method public static getFrame(Ljava/io/File;D)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    :try_start_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->createAndroidFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/android/AndroidFrameGrab;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p1

    check-cast p1, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p1}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p1
.end method

.method public static getFrame(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    :try_start_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->createAndroidFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/android/AndroidFrameGrab;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p1

    check-cast p1, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p1}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p1
.end method

.method public static getFrame(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;D)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/android/AndroidFrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2, p3}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    check-cast p0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getFrame(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;I)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/android/AndroidFrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    check-cast p0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getFrame(Lorg/jcodec/common/io/SeekableByteChannel;D)Landroid/graphics/Bitmap;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jcodec/api/JCodecException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->createAndroidFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/android/AndroidFrameGrab;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToSecondPrecise(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    check-cast p0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getFrame(Lorg/jcodec/common/io/SeekableByteChannel;I)Landroid/graphics/Bitmap;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/jcodec/api/JCodecException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->createAndroidFrameGrab(Lorg/jcodec/common/io/SeekableByteChannel;)Lorg/jcodec/api/android/AndroidFrameGrab;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToFramePrecise(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    check-cast p0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getFrameSloppy(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;D)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/android/AndroidFrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2, p3}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToSecondSloppy(D)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    check-cast p0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getFrameSloppy(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;I)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/jcodec/api/JCodecException;
        }
    .end annotation

    new-instance v0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-direct {v0, p0, p1}, Lorg/jcodec/api/android/AndroidFrameGrab;-><init>(Lorg/jcodec/common/SeekableDemuxerTrack;Lorg/jcodec/api/specific/ContainerAdaptor;)V

    invoke-virtual {v0, p2}, Lorg/jcodec/api/android/AndroidFrameGrab;->seekToFrameSloppy(I)Lorg/jcodec/api/FrameGrab;

    move-result-object p0

    check-cast p0, Lorg/jcodec/api/android/AndroidFrameGrab;

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getFrame()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getFrame()Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/AndroidUtil;->toBitmap(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getFrame(Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getNativeFrame()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/jcodec/common/AndroidUtil;->toBitmap(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public getFrameWithMetadata()Lorg/jcodec/api/android/BitmapWithMetadata;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getNativeFrameWithMetadata()Lorg/jcodec/api/PictureWithMetadata;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/api/PictureWithMetadata;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/AndroidUtil;->toBitmap(Lorg/jcodec/common/model/Picture;)Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v1, Lorg/jcodec/api/android/BitmapWithMetadata;

    invoke-virtual {v0}, Lorg/jcodec/api/PictureWithMetadata;->getTimestamp()D

    move-result-wide v4

    invoke-virtual {v0}, Lorg/jcodec/api/PictureWithMetadata;->getDuration()D

    move-result-wide v6

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lorg/jcodec/api/android/BitmapWithMetadata;-><init>(Landroid/graphics/Bitmap;DD)V

    return-object v1
.end method

.method public getFrameWithMetadata(Landroid/graphics/Bitmap;)Lorg/jcodec/api/android/BitmapWithMetadata;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/api/android/AndroidFrameGrab;->getNativeFrameWithMetadata()Lorg/jcodec/api/PictureWithMetadata;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {v0}, Lorg/jcodec/api/PictureWithMetadata;->getPicture()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    invoke-static {v1, p1}, Lorg/jcodec/common/AndroidUtil;->toBitmap(Lorg/jcodec/common/model/Picture;Landroid/graphics/Bitmap;)V

    new-instance v1, Lorg/jcodec/api/android/BitmapWithMetadata;

    invoke-virtual {v0}, Lorg/jcodec/api/PictureWithMetadata;->getTimestamp()D

    move-result-wide v4

    invoke-virtual {v0}, Lorg/jcodec/api/PictureWithMetadata;->getDuration()D

    move-result-wide v6

    move-object v2, v1

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lorg/jcodec/api/android/BitmapWithMetadata;-><init>(Landroid/graphics/Bitmap;DD)V

    return-object v1
.end method
