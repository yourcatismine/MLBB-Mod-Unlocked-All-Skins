.class public Lorg/jcodec/common/tools/WavSplit;
.super Ljava/lang/Object;
.source "WavSplit.java"


# static fields
.field private static final ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

.field public static final FLAG_PATTERN:Lorg/jcodec/common/tools/MainUtils$Flag;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "p"

    const-string v2, "Output file name pattern, i.e. out%02d.wav"

    const-string v3, "pattern"

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/common/tools/WavSplit;->FLAG_PATTERN:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v1, 0x1

    new-array v1, v1, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sput-object v1, Lorg/jcodec/common/tools/WavSplit;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Lorg/jcodec/common/AudioFormat;Ljava/nio/channels/ReadableByteChannel;[Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p2

    new-array v0, v0, [Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p2

    const/16 v4, 0x1000

    if-ge v2, v3, :cond_0

    invoke-virtual {p0, v4}, Lorg/jcodec/common/AudioFormat;->framesToBytes(I)I

    move-result v3

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v4}, Lorg/jcodec/common/AudioFormat;->framesToBytes(I)I

    move-result v2

    array-length v3, p2

    mul-int v2, v2, v3

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    :cond_1
    invoke-interface {p1, v2}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {p0, v2, v0}, Lorg/jcodec/common/AudioUtil;->deinterleave(Lorg/jcodec/common/AudioFormat;Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 v3, 0x0

    :goto_1
    array-length v4, p2

    if-ge v3, v4, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    aget-object v4, p2, v3

    aget-object v5, v0, v3

    invoke-interface {v4, v5}, Lorg/jcodec/common/io/SeekableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/common/tools/WavSplit;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v0}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->argsLength()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    const-string v2, "filename.wav"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v2}, Lorg/jcodec/common/tools/MainUtils;->printHelp([Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/util/List;)V

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    :cond_0
    new-instance v0, Ljava/io/File;

    const/4 v2, 0x0

    aget-object p0, p0, v2

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object p0, Lorg/jcodec/common/tools/WavSplit;->FLAG_PATTERN:Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v4, "c%02d.wav"

    invoke-virtual {v1, p0, v4}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getStringFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0}, Lorg/jcodec/codecs/wav/WavHeader;->read(Ljava/io/File;)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v1

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "WAV: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object v4, v1, Lorg/jcodec/codecs/wav/WavHeader;->fmt:Lorg/jcodec/codecs/wav/WavHeader$FmtChunk;

    iget-short v4, v4, Lorg/jcodec/codecs/wav/WavHeader$FmtChunk;->numChannels:S

    const/4 v5, 0x2

    invoke-static {v5, v4}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    iget v4, v1, Lorg/jcodec/codecs/wav/WavHeader;->dataOffset:I

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v5

    int-to-long v6, v4

    invoke-virtual {v5, v6, v7}, Lorg/jcodec/common/io/FileChannelWrapper;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v1}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/common/AudioFormat;->getChannels()I

    move-result v4

    new-array v6, v4, [Lorg/jcodec/common/io/SeekableByteChannel;

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v4, :cond_1

    new-instance v8, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    new-array v10, v3, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v2

    invoke-static {p0, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8}, Lorg/jcodec/common/io/NIOUtils;->writableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v1, v3}, Lorg/jcodec/codecs/wav/WavHeader;->copyWithChannels(Lorg/jcodec/codecs/wav/WavHeader;I)Lorg/jcodec/codecs/wav/WavHeader;

    move-result-object v8

    aget-object v9, v6, v7

    invoke-virtual {v8, v9}, Lorg/jcodec/codecs/wav/WavHeader;->write(Ljava/nio/channels/WritableByteChannel;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lorg/jcodec/codecs/wav/WavHeader;->getFormat()Lorg/jcodec/common/AudioFormat;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lorg/jcodec/common/tools/WavSplit;->copy(Lorg/jcodec/common/AudioFormat;Ljava/nio/channels/ReadableByteChannel;[Lorg/jcodec/common/io/SeekableByteChannel;)V

    :goto_1
    if-ge v2, v4, :cond_2

    aget-object p0, v6, v2

    invoke-interface {p0}, Lorg/jcodec/common/io/SeekableByteChannel;->close()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method
