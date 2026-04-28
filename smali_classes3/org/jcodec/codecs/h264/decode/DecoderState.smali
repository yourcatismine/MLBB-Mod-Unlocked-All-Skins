.class public Lorg/jcodec/codecs/h264/decode/DecoderState;
.super Ljava/lang/Object;
.source "DecoderState.java"


# instance fields
.field chromaFormat:Lorg/jcodec/common/model/ColorSpace;

.field chromaQpOffset:[I

.field leftRow:[[B

.field mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

.field mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

.field mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

.field qp:I

.field topLeft:[[B

.field topLine:[[B


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    const/4 v2, 0x2

    new-array v3, v2, [I

    iget-object v4, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget v4, v4, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->chromaQpIndexOffset:I

    const/4 v5, 0x0

    aput v4, v3, v5

    iget-object v4, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->extended:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;

    if-eqz v4, :cond_0

    iget-object v4, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object v4, v4, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->extended:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;

    iget v4, v4, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet$PPSExt;->secondChromaQpIndexOffset:I

    goto :goto_0

    :cond_0
    iget-object v4, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget v4, v4, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->chromaQpIndexOffset:I

    :goto_0
    aput v4, v3, v1

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaQpOffset:[I

    iget-object v3, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->chromaFormat:Lorg/jcodec/common/model/ColorSpace;

    new-instance v3, Lorg/jcodec/codecs/h264/H264Utils$MvList;

    shl-int/lit8 v4, v0, 0x2

    add-int/2addr v4, v1

    invoke-direct {v3, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;-><init>(I)V

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTop:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    new-instance v3, Lorg/jcodec/codecs/h264/H264Utils$MvList;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Lorg/jcodec/codecs/h264/H264Utils$MvList;-><init>(I)V

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    new-instance v3, Lorg/jcodec/codecs/h264/H264Utils$MvList;

    invoke-direct {v3, v1}, Lorg/jcodec/codecs/h264/H264Utils$MvList;-><init>(I)V

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->mvTopLeft:Lorg/jcodec/codecs/h264/H264Utils$MvList;

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->leftRow:[[B

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    iput-object v3, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->topLeft:[[B

    shl-int/2addr v0, v4

    new-array v2, v2, [I

    aput v0, v2, v1

    const/4 v0, 0x3

    aput v0, v2, v5

    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[B

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->topLine:[[B

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picInitQpMinus26:I

    add-int/lit8 v0, v0, 0x1a

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceQpDelta:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/h264/decode/DecoderState;->qp:I

    return-void

    nop

    :array_0
    .array-data 4
        0x3
        0x10
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x4
    .end array-data
.end method
