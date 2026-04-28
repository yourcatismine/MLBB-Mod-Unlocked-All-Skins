.class public Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;
.super Ljava/lang/Object;
.source "PictureSpatialScalableExtension.java"

# interfaces
.implements Lorg/jcodec/codecs/mpeg12/bitstream/MPEGHeader;


# static fields
.field public static final Picture_Spatial_Scalable_Extension:I = 0x9


# instance fields
.field public lower_layer_deinterlaced_field_select:I

.field public lower_layer_horizontal_offset:I

.field public lower_layer_progressive_frame:I

.field public lower_layer_temporal_reference:I

.field public lower_layer_vertical_offset:I

.field public spatial_temporal_weight_code_table_index:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;
    .locals 3

    new-instance v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;-><init>()V

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_temporal_reference:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_horizontal_offset:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_vertical_offset:I

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->spatial_temporal_weight_code_table_index:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_progressive_frame:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p0

    iput p0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_deinterlaced_field_select:I

    return-object v0
.end method


# virtual methods
.method public write(Ljava/nio/ByteBuffer;)V
    .locals 3

    new-instance v0, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v0, p1}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/16 p1, 0x9

    const/4 v1, 0x4

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_temporal_reference:I

    const/16 v1, 0xa

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget v1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_horizontal_offset:I

    const/16 v2, 0xf

    invoke-virtual {v0, v1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_vertical_offset:I

    invoke-virtual {v0, p1, v2}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->spatial_temporal_weight_code_table_index:I

    const/4 v1, 0x2

    invoke-virtual {v0, p1, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_progressive_frame:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    iget p1, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->lower_layer_deinterlaced_field_select:I

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
