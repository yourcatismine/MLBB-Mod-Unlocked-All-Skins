.class public Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;
.super Ljava/lang/Object;
.source "SequenceHeader.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# static fields
.field private static _hasExtensions:Z


# instance fields
.field public aspect_ratio_information:I

.field public bit_rate:I

.field public constrained_parameters_flag:I

.field public frame_rate_code:I

.field public horizontal_size:I

.field public intra_quantiser_matrix:[I

.field public non_intra_quantiser_matrix:[I

.field public sequenceDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

.field public sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

.field public sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

.field public vbv_buffer_size_value:I

.field public vertical_size:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createSequenceHeader(IIIIIII[I[I)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;-><init>()V

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    iput p1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    iput p2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->aspect_ratio_information:I

    iput p3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->frame_rate_code:I

    iput p4, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->bit_rate:I

    iput p5, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vbv_buffer_size_value:I

    iput p6, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->constrained_parameters_flag:I

    iput-object p7, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    iput-object p8, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    return-object v0
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;
    .locals 7

    invoke-static {p0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;-><init>()V

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->aspect_ratio_information:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->frame_rate_code:I

    const/16 v1, 0x12

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->bit_rate:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vbv_buffer_size_value:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->constrained_parameters_flag:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/16 v4, 0x40

    if-eqz v1, :cond_0

    new-array v1, v4, [I

    iput-object v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v4, :cond_0

    iget-object v5, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    aput v6, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    if-eqz v1, :cond_1

    new-array v1, v4, [I

    iput-object v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    :goto_1
    if-ge v3, v4, :cond_1

    iget-object v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    aput v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method public static readExtension(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;)V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->_hasExtensions:Z

    invoke-static {p0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    if-eq v1, v0, :cond_2

    const/4 v0, 0x2

    if-eq v1, v0, :cond_1

    const/4 v0, 0x5

    if-ne v1, v0, :cond_0

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported extension: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    :goto_0
    return-void
.end method

.method private writeExtensions(Ljava/nio/ByteBuffer;)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    const/16 v1, 0xb5

    if-eqz v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    if-eqz v0, :cond_1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_1
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    if-eqz v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public copyExtensions(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;)V
    .locals 1

    iget-object v0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget-object v0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    return-void
.end method

.method public hasExtensions()Z
    .locals 1

    sget-boolean v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->_hasExtensions:Z

    return v0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 7

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->aspect_ratio_information:I

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->frame_rate_code:I

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->bit_rate:I

    const/16 v2, 0x12

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vbv_buffer_size_value:I

    const/16 v3, 0xa

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->constrained_parameters_flag:I

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget-object v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget-object v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    const/16 v4, 0x8

    const/16 v5, 0x40

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v5, :cond_1

    iget-object v6, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    aget v6, v6, v2

    invoke-virtual {v0, v6, v4}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    if-eqz v1, :cond_3

    :goto_3
    if-ge v3, v5, :cond_3

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    aget v1, v1, v3

    invoke-virtual {v0, v1, v4}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->writeExtensions(Ljava/nio/ByteBuffer;)V

    return-void
.end method
