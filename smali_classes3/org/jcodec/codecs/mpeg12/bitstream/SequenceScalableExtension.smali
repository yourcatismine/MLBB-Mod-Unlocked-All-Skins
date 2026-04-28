.class public Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;
.super Ljava/lang/Object;
.source "SequenceScalableExtension.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# static fields
.field public static final DATA_PARTITIONING:I = 0x0

.field public static final SNR_SCALABILITY:I = 0x2

.field public static final SPATIAL_SCALABILITY:I = 0x1

.field public static final Sequence_Scalable_Extension:I = 0x5

.field public static final TEMPORAL_SCALABILITY:I = 0x3


# instance fields
.field public horizontal_subsampling_factor_m:I

.field public horizontal_subsampling_factor_n:I

.field public layer_id:I

.field public lower_layer_prediction_horizontal_size:I

.field public lower_layer_prediction_vertical_size:I

.field public mux_to_progressive_sequence:I

.field public picture_mux_enable:I

.field public picture_mux_factor:I

.field public picture_mux_order:I

.field public scalable_mode:I

.field public vertical_subsampling_factor_m:I

.field public vertical_subsampling_factor_n:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static mbTypeVal(ILorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;)[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;
    .locals 2

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    if-ne v1, v0, :cond_0

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValSNR:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    return-object p0

    :cond_0
    const/4 v1, 0x1

    if-eqz p1, :cond_3

    iget p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    if-ne p1, v1, :cond_3

    if-ne p0, v1, :cond_1

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValISpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    goto :goto_0

    :cond_1
    if-ne p0, v0, :cond_2

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValPSpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    goto :goto_0

    :cond_2
    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValBSpat:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    :goto_0
    return-object p0

    :cond_3
    if-ne p0, v1, :cond_4

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValI:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    goto :goto_1

    :cond_4
    if-ne p0, v0, :cond_5

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValP:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    goto :goto_1

    :cond_5
    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->mbTypeValB:[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    :goto_1
    return-object p0
.end method

.method public static read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;
    .locals 3

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->layer_id:I

    iget v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->lower_layer_prediction_horizontal_size:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->lower_layer_prediction_vertical_size:I

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->horizontal_subsampling_factor_m:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->horizontal_subsampling_factor_n:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->vertical_subsampling_factor_m:I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->vertical_subsampling_factor_n:I

    :cond_0
    iget v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_enable:I

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->mux_to_progressive_sequence:I

    :cond_1
    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_order:I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_factor:I

    :cond_2
    return-object v0
.end method

.method public static vlcMBType(ILorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;)Lorg/jcodec/common/io/VLC;
    .locals 2

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    if-ne v1, v0, :cond_0

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeSNR:Lorg/jcodec/common/io/VLC;

    return-object p0

    :cond_0
    const/4 v1, 0x1

    if-eqz p1, :cond_3

    iget p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    if-ne p1, v1, :cond_3

    if-ne p0, v1, :cond_1

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeISpat:Lorg/jcodec/common/io/VLC;

    goto :goto_0

    :cond_1
    if-ne p0, v0, :cond_2

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypePSpat:Lorg/jcodec/common/io/VLC;

    goto :goto_0

    :cond_2
    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeBSpat:Lorg/jcodec/common/io/VLC;

    :goto_0
    return-object p0

    :cond_3
    if-ne p0, v1, :cond_4

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeI:Lorg/jcodec/common/io/VLC;

    goto :goto_1

    :cond_4
    if-ne p0, v0, :cond_5

    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeP:Lorg/jcodec/common/io/VLC;

    goto :goto_1

    :cond_5
    sget-object p0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMBTypeB:Lorg/jcodec/common/io/VLC;

    :goto_1
    return-object p0
.end method


# virtual methods
.method public write(Ljava/nio/ByteBuffer;)V
    .locals 4

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 p1, 0x5

    const/4 v1, 0x4

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v2, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->layer_id:I

    invoke-virtual {v0, v2, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->lower_layer_prediction_horizontal_size:I

    const/16 v3, 0xe

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, v2}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->lower_layer_prediction_vertical_size:I

    invoke-virtual {v0, v1, v3}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->horizontal_subsampling_factor_m:I

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->horizontal_subsampling_factor_n:I

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->vertical_subsampling_factor_m:I

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->vertical_subsampling_factor_n:I

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    :cond_0
    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    const/4 v1, 0x3

    if-ne p1, v1, :cond_2

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_enable:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_enable:I

    if-eqz p1, :cond_1

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->mux_to_progressive_sequence:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    :cond_1
    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_order:I

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->picture_mux_factor:I

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    :cond_2
    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
