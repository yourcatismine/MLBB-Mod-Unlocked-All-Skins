.class public Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;
.super Ljava/lang/Object;
.source "GOPHeader.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# instance fields
.field private brokenLink:Z

.field private closedGop:Z

.field private timeCode:Lorg/jcodec/common/model/TapeTimecode;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/TapeTimecode;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    iput-boolean p2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->closedGop:Z

    iput-boolean p3, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->brokenLink:Z

    return-void
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;
    .locals 10

    invoke-static {p0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    int-to-short v4, v0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    int-to-byte v5, v3

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    int-to-byte v6, v3

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    int-to-byte v7, v0

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    if-ne v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p0

    if-ne p0, v2, :cond_2

    const/4 v1, 0x1

    :cond_2
    new-instance p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;

    new-instance v2, Lorg/jcodec/common/model/TapeTimecode;

    const/4 v9, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Lorg/jcodec/common/model/TapeTimecode;-><init>(SBBBZI)V

    invoke-direct {p0, v2, v0, v1}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;-><init>(Lorg/jcodec/common/model/TapeTimecode;ZZ)V

    return-object p0
.end method


# virtual methods
.method public getTimeCode()Lorg/jcodec/common/model/TapeTimecode;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    return-object v0
.end method

.method public isBrokenLink()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->brokenLink:Z

    return v0
.end method

.method public isClosedGop()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->closedGop:Z

    return v0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 2

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    const/16 v1, 0x19

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->isDropFrame()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getHour()S

    move-result p1

    const/4 v1, 0x5

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getMinute()B

    move-result p1

    const/4 v1, 0x6

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getSecond()B

    move-result p1

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->timeCode:Lorg/jcodec/common/model/TapeTimecode;

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->getFrame()B

    move-result p1

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    :goto_0
    iget-boolean p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->closedGop:Z

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget-boolean p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->brokenLink:Z

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
