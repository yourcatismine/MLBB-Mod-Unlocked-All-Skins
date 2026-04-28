.class public Lorg/jcodec/common/tools/WavMerge;
.super Ljava/lang/Object;
.source "WavMerge.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    array-length v0, p0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string/jumbo v1, "wavmerge <output wav> <input wav> .... <input wav>"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    :cond_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    new-array v1, v1, [Ljava/io/File;

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    add-int/lit8 v3, v2, -0x1

    new-instance v4, Ljava/io/File;

    aget-object v5, p0, v2

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    aput-object v4, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v0, v1}, Lorg/jcodec/common/tools/WavMerge;->merge(Ljava/io/File;[Ljava/io/File;)V

    return-void
.end method

.method public static merge(Ljava/io/File;[Ljava/io/File;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p1

    new-array v1, v0, [Ljava/nio/channels/ReadableByteChannel;

    array-length v2, p1

    new-array v2, v2, [Lorg/jcodec/codecs/wav/WavHeader;

    array-length v3, p1

    new-array v4, v3, [Ljava/nio/ByteBuffer;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    :goto_0
    const/4 v9, 0x0

    :try_start_0
    array-length v10, p1

    const/16 v11, 0x1000

    if-ge v7, v10, :cond_2

    aget-object v10, p1, v7

    invoke-static {v10}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v10

    aput-object v10, v1, v7

    invoke-static {v10}, Lorg/jcodec/codecs/wav/WavHeader;->readChannel(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v10

    if-eq v8, v5, :cond_1

    iget-object v12, v10, Lorg/jcodec/codecs/wav/WavHeader;->fmt:Lorg/jcodec/codecs/wav/WavHeader$FmtChunk;

    iget-short v12, v12, Lorg/jcodec/codecs/wav/WavHeader$FmtChunk;->bitsPerSample:S

    if-ne v8, v12, :cond_0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Input files have different sample sizes"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_1
    iget-object v8, v10, Lorg/jcodec/codecs/wav/WavHeader;->fmt:Lorg/jcodec/codecs/wav/WavHeader$FmtChunk;

    iget-short v8, v8, Lorg/jcodec/codecs/wav/WavHeader$FmtChunk;->bitsPerSample:S

    aput-object v10, v2, v7

    invoke-virtual {v10}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v10

    invoke-virtual {v10, v11}, Lorg/jcodec/common/AudioFormat;->framesToBytes(I)I

    move-result v10

    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    aput-object v10, v4, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    aget-object v7, v2, v6

    invoke-virtual {v7}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v7

    invoke-virtual {v7, v11}, Lorg/jcodec/common/AudioFormat;->framesToBytes(I)I

    move-result v7

    array-length p1, p1

    mul-int v7, v7, p1

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {v2}, Lorg/jcodec/codecs/wav/WavHeader;->multiChannelWav([Lorg/jcodec/codecs/wav/WavHeader;)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v7

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v7, p0}, Lorg/jcodec/codecs/wav/WavHeader;->write(Ljava/nio/channels/WritableByteChannel;)V

    :goto_2
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_3
    if-ge v7, v3, :cond_5

    aget-object v10, v1, v7

    if-eqz v10, :cond_4

    aget-object v10, v4, v7

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    aget-object v10, v1, v7

    aget-object v11, v4, v7

    invoke-interface {v10, v11}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v10

    if-ne v10, v5, :cond_3

    aget-object v10, v1, v7

    invoke-static {v10}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    aput-object v9, v1, v7

    goto :goto_4

    :cond_3
    const/4 v8, 0x1

    :goto_4
    aget-object v10, v4, v7

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_5
    if-nez v8, :cond_7

    invoke-static {p0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    :goto_5
    if-ge v6, v0, :cond_6

    aget-object p0, v1, v6

    invoke-static {p0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_6
    return-void

    :cond_7
    :try_start_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    aget-object v7, v2, v6

    invoke-virtual {v7}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v7

    invoke-static {v7, v4, p1}, Lorg/jcodec/common/AudioUtil;->interleave(Lorg/jcodec/common/AudioFormat;[Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-interface {p0, p1}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v9, p0

    move-object p0, p1

    goto :goto_6

    :catchall_1
    move-exception p0

    :goto_6
    invoke-static {v9}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    :goto_7
    if-ge v6, v0, :cond_8

    aget-object p1, v1, v6

    invoke-static {p1}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_8
    goto :goto_9

    :goto_8
    throw p0

    :goto_9
    goto :goto_8
.end method
