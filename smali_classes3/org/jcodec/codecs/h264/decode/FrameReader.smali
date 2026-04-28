.class public Lorg/jcodec/codecs/h264/decode/FrameReader;
.super Ljava/lang/Object;
.source "FrameReader.java"


# instance fields
.field private pps:Lorg/jcodec/common/IntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;",
            ">;"
        }
    .end annotation
.end field

.field private sps:Lorg/jcodec/common/IntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/jcodec/common/IntObjectMap;

    invoke-direct {v0}, Lorg/jcodec/common/IntObjectMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->sps:Lorg/jcodec/common/IntObjectMap;

    new-instance v0, Lorg/jcodec/common/IntObjectMap;

    invoke-direct {v0}, Lorg/jcodec/common/IntObjectMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->pps:Lorg/jcodec/common/IntObjectMap;

    return-void
.end method

.method private createSliceReader(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/NALUnit;)Lorg/jcodec/codecs/h264/decode/SliceReader;
    .locals 9

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v5

    invoke-static {v5}, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;->readPart1(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object v7

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->pps:Lorg/jcodec/common/IntObjectMap;

    iget v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picParameterSetId:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iput-object v0, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->sps:Lorg/jcodec/common/IntObjectMap;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->seqParameterSetId:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iput-object v0, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v0, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-static {v7, p2, v0, v1, v5}, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;->readPart2(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    new-instance v0, Lorg/jcodec/codecs/h264/decode/aso/MapManager;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v2, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-direct {v0, v1, v2}, Lorg/jcodec/codecs/h264/decode/aso/MapManager;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)V

    invoke-virtual {v0, v7}, Lorg/jcodec/codecs/h264/decode/aso/MapManager;->getMapper(Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    move-result-object v6

    const/4 v0, 0x3

    new-array v3, v0, [Lorg/jcodec/codecs/h264/io/CAVLC;

    new-instance v0, Lorg/jcodec/codecs/h264/io/CAVLC;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v2, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    const/4 v4, 0x2

    invoke-direct {v0, v1, v2, v4, v4}, Lorg/jcodec/codecs/h264/io/CAVLC;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;II)V

    const/4 v1, 0x0

    aput-object v0, v3, v1

    new-instance v0, Lorg/jcodec/codecs/h264/io/CAVLC;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v2, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    const/4 v8, 0x1

    invoke-direct {v0, v1, v2, v8, v8}, Lorg/jcodec/codecs/h264/io/CAVLC;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;II)V

    aput-object v0, v3, v8

    new-instance v0, Lorg/jcodec/codecs/h264/io/CAVLC;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v2, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-direct {v0, v1, v2, v8, v8}, Lorg/jcodec/codecs/h264/io/CAVLC;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;II)V

    aput-object v0, v3, v4

    iget-object v0, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/2addr v0, v8

    new-instance v2, Lorg/jcodec/codecs/h264/io/CABAC;

    invoke-direct {v2, v0}, Lorg/jcodec/codecs/h264/io/CABAC;-><init>(I)V

    iget-object v0, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-boolean v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-eqz v0, :cond_0

    invoke-virtual {v5}, Lorg/jcodec/common/io/BitReader;->terminate()V

    new-array v0, v4, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picInitQpMinus26:I

    add-int/lit8 v1, v1, 0x1a

    iget v4, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceQpDelta:I

    add-int/2addr v1, v4

    iget-object v4, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    iget v8, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->cabacInitIdc:I

    invoke-virtual {v2, v0, v4, v8, v1}, Lorg/jcodec/codecs/h264/io/CABAC;->initModels([[ILorg/jcodec/codecs/h264/io/model/SliceType;II)V

    new-instance v1, Lorg/jcodec/codecs/common/biari/MDecoder;

    invoke-direct {v1, p1, v0}, Lorg/jcodec/codecs/common/biari/MDecoder;-><init>(Ljava/nio/ByteBuffer;[[I)V

    move-object v4, v1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    move-object v4, p1

    :goto_0
    new-instance p1, Lorg/jcodec/codecs/h264/decode/SliceReader;

    iget-object v1, v7, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-object v0, p1

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/h264/decode/SliceReader;-><init>(Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;Lorg/jcodec/codecs/h264/io/CABAC;[Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/common/biari/MDecoder;Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/NALUnit;)V

    return-object p1

    :array_0
    .array-data 4
        0x2
        0x400
    .end array-data
.end method


# virtual methods
.method public addPps(Ljava/nio/ByteBuffer;)V
    .locals 2

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->clone(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->unescapeNAL(Ljava/nio/ByteBuffer;)V

    invoke-static {p1}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->pps:Lorg/jcodec/common/IntObjectMap;

    iget v1, p1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picParameterSetId:I

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public addPpsList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/h264/decode/FrameReader;->addPps(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addSps(Ljava/nio/ByteBuffer;)V
    .locals 2

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->clone(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils;->unescapeNAL(Ljava/nio/ByteBuffer;)V

    invoke-static {p1}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->sps:Lorg/jcodec/common/IntObjectMap;

    iget v1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->seqParameterSetId:I

    invoke-virtual {v0, v1, p1}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public addSpsList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v0}, Lorg/jcodec/codecs/h264/decode/FrameReader;->addSps(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public readFrame(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/jcodec/codecs/h264/decode/SliceReader;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v2

    invoke-static {v1}, Lorg/jcodec/codecs/h264/H264Utils;->unescapeNAL(Ljava/nio/ByteBuffer;)V

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v4, v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v3, v4, :cond_1

    invoke-static {v1}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->sps:Lorg/jcodec/common/IntObjectMap;

    iget v3, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->seqParameterSetId:I

    invoke-virtual {v2, v3, v1}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v4, v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v3, v4, :cond_2

    invoke-static {v1}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->pps:Lorg/jcodec/common/IntObjectMap;

    iget v3, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picParameterSetId:I

    invoke-virtual {v2, v3, v1}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_2
    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v4, v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-eq v3, v4, :cond_3

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    iget-object v4, v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v3, v4, :cond_0

    :cond_3
    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->sps:Lorg/jcodec/common/IntObjectMap;

    invoke-virtual {v3}, Lorg/jcodec/common/IntObjectMap;->size()I

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/FrameReader;->pps:Lorg/jcodec/common/IntObjectMap;

    invoke-virtual {v3}, Lorg/jcodec/common/IntObjectMap;->size()I

    move-result v3

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    invoke-direct {p0, v1, v2}, Lorg/jcodec/codecs/h264/decode/FrameReader;->createSliceReader(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/NALUnit;)Lorg/jcodec/codecs/h264/decode/SliceReader;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    :goto_1
    const-string p1, "Skipping frame as no SPS/PPS have been seen so far..."

    invoke-static {p1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_6
    return-object v0
.end method
