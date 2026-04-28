.class public Lorg/jcodec/codecs/h264/BufferH264ES;
.super Ljava/lang/Object;
.source "BufferH264ES.java"

# interfaces
.implements Lorg/jcodec/common/DemuxerTrack;
.implements Lorg/jcodec/common/Demuxer;


# instance fields
.field private bb:Ljava/nio/ByteBuffer;

.field private frameNo:I

.field private pps:Lorg/jcodec/common/IntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;",
            ">;"
        }
    .end annotation
.end field

.field private prevFrameNum:I

.field private prevFrameNumOffset:I

.field private prevPicOrderCntLsb:I

.field private prevPicOrderCntMsb:I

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
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/jcodec/common/IntObjectMap;

    invoke-direct {v0}, Lorg/jcodec/common/IntObjectMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->pps:Lorg/jcodec/common/IntObjectMap;

    new-instance v0, Lorg/jcodec/common/IntObjectMap;

    invoke-direct {v0}, Lorg/jcodec/common/IntObjectMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->sps:Lorg/jcodec/common/IntObjectMap;

    iput-object p1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->bb:Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->frameNo:I

    return-void
.end method

.method private calcPOC0(Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I
    .locals 4

    iget v0, p2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picOrderCntLsb:I

    iget-object p2, p2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p2, p2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxPicOrderCntLsbMinus4:I

    add-int/lit8 p2, p2, 0x4

    const/4 v1, 0x1

    shl-int p2, v1, p2

    iget v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevPicOrderCntLsb:I

    if-ge v0, v1, :cond_0

    sub-int v2, v1, v0

    div-int/lit8 v3, p2, 0x2

    if-lt v2, v3, :cond_0

    iget v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevPicOrderCntMsb:I

    add-int/2addr v1, p2

    goto :goto_0

    :cond_0
    if-le v0, v1, :cond_1

    sub-int v1, v0, v1

    div-int/lit8 v2, p2, 0x2

    if-le v1, v2, :cond_1

    iget v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevPicOrderCntMsb:I

    sub-int/2addr v1, p2

    goto :goto_0

    :cond_1
    iget v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevPicOrderCntMsb:I

    :goto_0
    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-eqz p1, :cond_2

    iput v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevPicOrderCntMsb:I

    iput v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevPicOrderCntLsb:I

    :cond_2
    add-int/2addr v1, v0

    return v1
.end method

.method private calcPOC1(ILorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I
    .locals 4

    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFramesInPicOrderCntCycle:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    iget v0, p2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-nez v0, :cond_1

    if-lez p1, :cond_1

    add-int/lit8 p1, p1, -0x1

    :cond_1
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFramesInPicOrderCntCycle:I

    if-ge v0, v3, :cond_2

    iget-object v3, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->offsetForRefFrame:[I

    aget v3, v3, v0

    add-int/2addr v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-lez p1, :cond_3

    add-int/lit8 p1, p1, -0x1

    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFramesInPicOrderCntCycle:I

    div-int v0, p1, v0

    iget-object v3, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFramesInPicOrderCntCycle:I

    rem-int/2addr p1, v3

    mul-int v0, v0, v2

    const/4 v2, 0x0

    :goto_1
    if-gt v2, p1, :cond_4

    iget-object v3, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->offsetForRefFrame:[I

    aget v3, v3, v2

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :cond_4
    iget p1, p2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-nez p1, :cond_5

    iget-object p1, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->offsetForNonRefPic:I

    add-int/2addr v0, p1

    :cond_5
    iget-object p1, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget p1, p1, v1

    add-int/2addr v0, p1

    return v0
.end method

.method private calcPOC2(ILorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I
    .locals 0

    iget p2, p2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-nez p2, :cond_0

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_0
    mul-int/lit8 p1, p1, 0x2

    return p1
.end method

.method private calcPoc(ILorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I
    .locals 2

    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    if-nez v0, :cond_0

    invoke-direct {p0, p2, p3}, Lorg/jcodec/codecs/h264/BufferH264ES;->calcPOC0(Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I

    move-result p1

    return p1

    :cond_0
    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/codecs/h264/BufferH264ES;->calcPOC1(ILorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I

    move-result p1

    return p1

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lorg/jcodec/codecs/h264/BufferH264ES;->calcPOC2(ILorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I

    move-result p1

    return p1
.end method

.method private detectGap(Lorg/jcodec/codecs/h264/io/model/SliceHeader;I)Z
    .locals 2

    iget v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNum:I

    if-eq v0, v1, :cond_0

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNum:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    rem-int/2addr v0, p2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private detectMMCO5(Lorg/jcodec/codecs/h264/io/model/RefPicMarking;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking;->getInstructions()[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;

    move-result-object p1

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    aget-object v2, p1, v1

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getType()Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;

    move-result-object v2

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;->CLEAR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;

    if-ne v2, v3, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private detectPoc(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Lorg/jcodec/common/model/Packet;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    iget-object v3, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v3, v3, 0x4

    const/4 v4, 0x1

    shl-int v3, v4, v3

    invoke-direct {v0, v2, v3}, Lorg/jcodec/codecs/h264/BufferH264ES;->detectGap(Lorg/jcodec/codecs/h264/io/model/SliceHeader;I)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-direct {v0, v2, v3}, Lorg/jcodec/codecs/h264/BufferH264ES;->issueNonExistingPic(Lorg/jcodec/codecs/h264/io/model/SliceHeader;I)V

    :cond_0
    iget v4, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget-object v5, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingNonIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking;

    invoke-direct {v0, v5}, Lorg/jcodec/codecs/h264/BufferH264ES;->detectMMCO5(Lorg/jcodec/codecs/h264/io/model/RefPicMarking;)Z

    move-result v5

    invoke-direct {v0, v4, v3, v5}, Lorg/jcodec/codecs/h264/BufferH264ES;->updateFrameNumber(IIZ)I

    move-result v3

    iget-object v4, v1, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v4, v5, :cond_1

    invoke-direct {v0, v3, v1, v2}, Lorg/jcodec/codecs/h264/BufferH264ES;->calcPoc(ILorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)I

    move-result v2

    move v15, v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    const/4 v15, 0x0

    :goto_0
    new-instance v2, Lorg/jcodec/common/model/Packet;

    int-to-long v6, v3

    const/4 v8, 0x1

    const-wide/16 v9, 0x1

    iget v3, v0, Lorg/jcodec/codecs/h264/BufferH264ES;->frameNo:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v0, Lorg/jcodec/codecs/h264/BufferH264ES;->frameNo:I

    int-to-long v11, v3

    iget-object v1, v1, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v1, v3, :cond_2

    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->KEY:Lorg/jcodec/common/model/Packet$FrameType;

    goto :goto_1

    :cond_2
    sget-object v1, Lorg/jcodec/common/model/Packet$FrameType;->INTER:Lorg/jcodec/common/model/Packet$FrameType;

    :goto_1
    move-object v13, v1

    const/4 v14, 0x0

    move-object v4, v2

    move-object/from16 v5, p1

    invoke-direct/range {v4 .. v15}, Lorg/jcodec/common/model/Packet;-><init>(Ljava/nio/ByteBuffer;JIJJLorg/jcodec/common/model/Packet$FrameType;Lorg/jcodec/common/model/TapeTimecode;I)V

    return-object v2
.end method

.method private issueNonExistingPic(Lorg/jcodec/codecs/h264/io/model/SliceHeader;I)V
    .locals 0

    iget p1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNum:I

    add-int/lit8 p1, p1, 0x1

    rem-int/2addr p1, p2

    iput p1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNum:I

    return-void
.end method

.method private readSliceHeader(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/NALUnit;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;
    .locals 4

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;->readPart1(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->pps:Lorg/jcodec/common/IntObjectMap;

    iget v2, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picParameterSetId:I

    invoke-virtual {v1, v2}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->sps:Lorg/jcodec/common/IntObjectMap;

    iget v3, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->seqParameterSetId:I

    invoke-virtual {v2, v3}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    invoke-static {v0, p2, v2, v1, p1}, Lorg/jcodec/codecs/h264/decode/SliceHeaderReader;->readPart2(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    return-object v0
.end method

.method private sameFrame(Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Z
    .locals 4

    iget v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picParameterSetId:I

    iget v1, p4, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picParameterSetId:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    iget v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget v1, p4, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    if-eq v0, v1, :cond_1

    return v2

    :cond_1
    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    if-nez v1, :cond_2

    iget v1, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picOrderCntLsb:I

    iget v3, p4, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picOrderCntLsb:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget v0, v0, v2

    iget-object v3, p4, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget v3, v3, v2

    if-ne v0, v3, :cond_3

    iget-object v0, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget v0, v0, v1

    iget-object v3, p4, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget v3, v3, v1

    if-eq v0, v3, :cond_4

    :cond_3
    return v2

    :cond_4
    iget v0, p1, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-eqz v0, :cond_5

    iget v0, p2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-nez v0, :cond_6

    :cond_5
    iget v0, p1, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    iget v3, p2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->nal_ref_idc:I

    if-eq v0, v3, :cond_6

    return v2

    :cond_6
    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne p1, v0, :cond_7

    const/4 p1, 0x1

    goto :goto_0

    :cond_7
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p2, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne p2, v0, :cond_8

    const/4 p2, 0x1

    goto :goto_1

    :cond_8
    const/4 p2, 0x0

    :goto_1
    if-eq p1, p2, :cond_9

    return v2

    :cond_9
    iget p1, p3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->idrPicId:I

    iget p2, p4, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->idrPicId:I

    if-eq p1, p2, :cond_a

    return v2

    :cond_a
    return v1
.end method

.method private updateFrameNumber(IIZ)I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNum:I

    if-le v0, p1, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNumOffset:I

    add-int/2addr v0, p2

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNumOffset:I

    :goto_0
    add-int p2, v0, p1

    if-eqz p3, :cond_1

    const/4 p1, 0x0

    :cond_1
    iput p1, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNum:I

    iput v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->prevFrameNumOffset:I

    return p2
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getAudioTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getMeta()Lorg/jcodec/common/DemuxerTrackMeta;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPps()[Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->pps:Lorg/jcodec/common/IntObjectMap;

    const/4 v1, 0x0

    new-array v1, v1, [Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntObjectMap;->values([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    return-object v0
.end method

.method public getSps()[Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->sps:Lorg/jcodec/common/IntObjectMap;

    const/4 v1, 0x0

    new-array v1, v1, [Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntObjectMap;->values([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    return-object v0
.end method

.method public getTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/BufferH264ES;->getVideoTracks()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getVideoTracks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lorg/jcodec/common/DemuxerTrack;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public nextFrame()Lorg/jcodec/common/model/Packet;
    .locals 8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :cond_0
    :goto_0
    iget-object v4, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->bb:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lorg/jcodec/codecs/h264/H264Utils;->nextNALUnit(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {v4}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/NALUnit;

    move-result-object v5

    iget-object v6, v5, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v7, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-eq v6, v7, :cond_4

    iget-object v6, v5, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v7, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v6, v7, :cond_2

    goto :goto_1

    :cond_2
    iget-object v6, v5, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v7, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v6, v7, :cond_3

    invoke-static {v4}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-result-object v4

    iget-object v5, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->pps:Lorg/jcodec/common/IntObjectMap;

    iget v6, v4, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picParameterSetId:I

    invoke-virtual {v5, v6, v4}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_3
    iget-object v5, v5, Lorg/jcodec/codecs/h264/io/model/NALUnit;->type:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    if-ne v5, v6, :cond_0

    invoke-static {v4}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v4

    iget-object v5, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->sps:Lorg/jcodec/common/IntObjectMap;

    iget v6, v4, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->seqParameterSetId:I

    invoke-virtual {v5, v6, v4}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    goto :goto_0

    :cond_4
    :goto_1
    invoke-direct {p0, v4, v5}, Lorg/jcodec/codecs/h264/BufferH264ES;->readSliceHeader(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/NALUnit;)Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object v4

    if-eqz v2, :cond_6

    if-eqz v3, :cond_6

    invoke-direct {p0, v2, v5, v3, v4}, Lorg/jcodec/codecs/h264/BufferH264ES;->sameFrame(Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v4, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    :goto_2
    iget-object v4, p0, Lorg/jcodec/codecs/h264/BufferH264ES;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    invoke-direct {p0, v0, v2, v3}, Lorg/jcodec/codecs/h264/BufferH264ES;->detectPoc(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/NALUnit;Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Lorg/jcodec/common/model/Packet;

    move-result-object v1

    :goto_3
    return-object v1

    :cond_6
    move-object v3, v4

    move-object v2, v5

    goto :goto_0
.end method
