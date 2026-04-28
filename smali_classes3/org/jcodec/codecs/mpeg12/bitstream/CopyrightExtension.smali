.class public Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;
.super Ljava/lang/Object;
.source "CopyrightExtension.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# static fields
.field public static final Copyright_Extension:I = 0x4


# instance fields
.field public copyright_flag:I

.field public copyright_identifier:I

.field public copyright_number_1:I

.field public copyright_number_2:I

.field public copyright_number_3:I

.field public original_or_copy:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;
    .locals 3

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;-><init>()V

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_flag:I

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_identifier:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->original_or_copy:I

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_number_1:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/16 v1, 0x16

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_number_2:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_number_3:I

    return-object v0
.end method


# virtual methods
.method public write(Ljava/nio/ByteBuffer;)V
    .locals 3

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 p1, 0x4

    invoke-virtual {v0, p1, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_flag:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_identifier:I

    const/16 v1, 0x8

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->original_or_copy:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    const/4 p1, 0x0

    const/4 v1, 0x7

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_number_1:I

    const/16 v2, 0x14

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_number_2:I

    const/16 v2, 0x16

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->copyright_number_3:I

    invoke-virtual {v0, p1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
