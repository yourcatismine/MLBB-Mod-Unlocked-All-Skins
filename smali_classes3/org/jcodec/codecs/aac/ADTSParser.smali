.class public Lorg/jcodec/codecs/aac/ADTSParser;
.super Ljava/lang/Object;
.source "ADTSParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/aac/ADTSParser$Header;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/aac/ADTSParser$Header;
    .locals 12

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v1

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    const/16 v3, 0xfff

    const/4 v4, 0x0

    if-eq v2, v3, :cond_0

    return-object v4

    :cond_0
    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v8

    invoke-virtual {v1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    const/4 v5, 0x4

    invoke-virtual {v1, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v10

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/4 v5, 0x3

    invoke-virtual {v1, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v7

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/16 v5, 0xd

    invoke-virtual {v1, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v11

    const/4 v5, 0x7

    if-ge v11, v5, :cond_1

    return-object v4

    :cond_1
    const/16 v4, 0xb

    invoke-virtual {v1, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {v1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    invoke-virtual {v1}, Lorg/jcodec/common/io/BitReader;->stop()V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance p0, Lorg/jcodec/codecs/aac/ADTSParser$Header;

    add-int/lit8 v6, v3, 0x1

    add-int/lit8 v9, v2, 0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v11}, Lorg/jcodec/codecs/aac/ADTSParser$Header;-><init>(IIIIII)V

    return-object p0
.end method

.method public static write(Lorg/jcodec/codecs/aac/ADTSParser$Header;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 6

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/16 v1, 0xfff

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {p0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getCrcAbsent()I

    move-result v4

    invoke-virtual {v0, v4}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {p0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getObjectType()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {v0, v4, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {p0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getSamplingIndex()I

    move-result v4

    const/4 v5, 0x4

    invoke-virtual {v0, v4, v5}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {p0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getChanConfig()I

    move-result v4

    const/4 v5, 0x3

    invoke-virtual {v0, v4, v5}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {p0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getSize()I

    move-result v4

    const/16 v5, 0xd

    invoke-virtual {v0, v4, v5}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    const/16 v4, 0xb

    invoke-virtual {v0, v2, v4}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {p0}, Lorg/jcodec/codecs/aac/ADTSParser$Header;->getNumAACFrames()I

    move-result p0

    sub-int/2addr p0, v1

    invoke-virtual {v0, p0, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object p1
.end method
