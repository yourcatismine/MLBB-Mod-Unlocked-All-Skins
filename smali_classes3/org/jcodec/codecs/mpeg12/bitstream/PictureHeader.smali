.class public Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;
.super Ljava/lang/Object;
.source "PictureHeader.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# instance fields
.field private _hasExtensions:Z

.field public backward_f_code:I

.field public copyrightExtension:Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

.field public forward_f_code:I

.field public full_pel_backward_vector:I

.field public full_pel_forward_vector:I

.field public pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

.field public pictureDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;

.field public pictureSpatialScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

.field public pictureTemporalScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;

.field public picture_coding_type:I

.field public quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

.field public temporal_reference:I

.field public vbv_delay:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createPictureHeader(IIIIIII)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;-><init>()V

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->temporal_reference:I

    iput p1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    iput p2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->vbv_delay:I

    iput p3, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->full_pel_forward_vector:I

    iput p4, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->forward_f_code:I

    iput p5, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->full_pel_backward_vector:I

    iput p6, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->backward_f_code:I

    return-object v0
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;
    .locals 4

    invoke-static {p0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;-><init>()V

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->temporal_reference:I

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->vbv_delay:I

    iget v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    if-ne v2, v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->full_pel_forward_vector:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->forward_f_code:I

    :cond_1
    iget v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v2, v1, :cond_2

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->full_pel_backward_vector:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->backward_f_code:I

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static readExtension(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;)V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->_hasExtensions:Z

    invoke-static {p0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_5

    if-eq v1, v0, :cond_4

    const/4 v0, 0x7

    if-eq v1, v0, :cond_3

    const/16 p2, 0x8

    if-eq v1, p2, :cond_2

    const/16 p2, 0x9

    if-eq v1, p2, :cond_1

    const/16 p2, 0x10

    if-ne v1, p2, :cond_0

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureTemporalScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unsupported extension: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureSpatialScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    goto :goto_0

    :cond_3
    iget-object p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget-object v0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    invoke-static {p0, p2, v0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;->read(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;

    goto :goto_0

    :cond_4
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->copyrightExtension:Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

    goto :goto_0

    :cond_5
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    move-result-object p0

    iput-object p0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    :goto_0
    return-void
.end method

.method private writeExtensions(Ljava/nio/ByteBuffer;)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    const/16 v1, 0xb5

    if-eqz v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->copyrightExtension:Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

    if-eqz v0, :cond_1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->copyrightExtension:Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_1
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_2

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_2
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;

    if-eqz v0, :cond_3

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureDisplayExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_3
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureSpatialScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    if-eqz v0, :cond_4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureSpatialScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_4
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureTemporalScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;

    if-eqz v0, :cond_5

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureTemporalScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;->write(Ljava/nio/ByteBuffer;)V

    :cond_5
    return-void
.end method


# virtual methods
.method public hasExtensions()Z
    .locals 1

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->_hasExtensions:Z

    return v0
.end method

.method public write(Ljava/nio/ByteBuffer;)V
    .locals 4

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->temporal_reference:I

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->vbv_delay:I

    const/16 v3, 0x10

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    if-ne v1, v2, :cond_1

    :cond_0
    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->full_pel_forward_vector:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->forward_f_code:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    :cond_1
    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v1, v2, :cond_2

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->full_pel_backward_vector:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->backward_f_code:I

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->writeExtensions(Ljava/nio/ByteBuffer;)V

    return-void
.end method
