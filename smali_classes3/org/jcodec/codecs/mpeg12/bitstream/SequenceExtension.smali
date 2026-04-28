.class public Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;
.super Ljava/lang/Object;
.source "SequenceExtension.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# static fields
.field public static final Chroma420:I = 0x1

.field public static final Chroma422:I = 0x2

.field public static final Chroma444:I = 0x3

.field public static final Sequence_Extension:I = 0x1


# instance fields
.field public bit_rate_extension:I

.field public chroma_format:I

.field public frame_rate_extension_d:I

.field public frame_rate_extension_n:I

.field public horizontal_size_extension:I

.field public low_delay:I

.field public profile_and_level:I

.field public progressive_sequence:I

.field public vbv_buffer_size_extension:I

.field public vertical_size_extension:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createSequenceExtension(IIIIIIIIII)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;-><init>()V

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->profile_and_level:I

    iput p1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->progressive_sequence:I

    iput p2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    iput p3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->horizontal_size_extension:I

    iput p4, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->vertical_size_extension:I

    iput p5, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->bit_rate_extension:I

    iput p6, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->vbv_buffer_size_extension:I

    iput p7, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->low_delay:I

    iput p8, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->frame_rate_extension_n:I

    iput p9, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->frame_rate_extension_d:I

    return-object v0
.end method

.method public static read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;
    .locals 4

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;-><init>()V

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->profile_and_level:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->progressive_sequence:I

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->horizontal_size_extension:I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->vertical_size_extension:I

    const/16 v3, 0xc

    invoke-virtual {p0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->bit_rate_extension:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->vbv_buffer_size_extension:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->low_delay:I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->frame_rate_extension_n:I

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->frame_rate_extension_d:I

    return-object v0
.end method


# virtual methods
.method public write(Ljava/nio/ByteBuffer;)V
    .locals 5

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 p1, 0x4

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->profile_and_level:I

    const/16 v2, 0x8

    invoke-virtual {v0, p1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->progressive_sequence:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    const/4 v3, 0x2

    invoke-virtual {v0, p1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->horizontal_size_extension:I

    invoke-virtual {v0, p1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->vertical_size_extension:I

    invoke-virtual {v0, p1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->bit_rate_extension:I

    const/16 v4, 0xc

    invoke-virtual {v0, p1, v4}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->vbv_buffer_size_extension:I

    invoke-virtual {v0, p1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->low_delay:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->frame_rate_extension_n:I

    invoke-virtual {v0, p1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->frame_rate_extension_d:I

    const/4 v1, 0x5

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
