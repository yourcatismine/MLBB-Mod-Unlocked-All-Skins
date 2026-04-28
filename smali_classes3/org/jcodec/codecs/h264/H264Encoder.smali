.class public Lorg/jcodec/codecs/h264/H264Encoder;
.super Lorg/jcodec/common/VideoEncoder;
.source "H264Encoder.java"


# static fields
.field private static final KEY_INTERVAL_DEFAULT:I = 0x19

.field private static final MOTION_SEARCH_RANGE_DEFAULT:I = 0x10


# instance fields
.field private cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

.field private frameNumber:I

.field private keyInterval:I

.field private leftRow:[[B

.field private maxFrameNumber:I

.field private maxPOC:I

.field private mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

.field private mbEncoderP16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;

.field private motionSearchRange:I

.field private outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

.field private picOut:Lorg/jcodec/common/model/Picture;

.field private pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

.field private rc:Lorg/jcodec/codecs/h264/encode/RateControl;

.field private ref:Lorg/jcodec/common/model/Picture;

.field private sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

.field private topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

.field private topLine:[[B


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/encode/RateControl;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/VideoEncoder;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->rc:Lorg/jcodec/codecs/h264/encode/RateControl;

    const/16 p1, 0x19

    iput p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->keyInterval:I

    const/16 p1, 0x10

    iput p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->motionSearchRange:I

    return-void
.end method

.method private addToReference(II)V
    .locals 3

    if-lez p2, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->picOut:Lorg/jcodec/common/model/Picture;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v1

    shl-int/lit8 v2, p1, 0x4

    add-int/lit8 p2, p2, -0x1

    shl-int/lit8 p2, p2, 0x4

    invoke-static {v0, v1, v2, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlkPic(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;II)V

    :cond_0
    iget-object p2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    aget-object v0, p2, p1

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

    aput-object v1, p2, p1

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

    return-void
.end method

.method private collectPredictors(Lorg/jcodec/common/model/Picture;I)V
    .locals 8

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topLine:[[B

    aget-object v2, v2, v0

    shl-int/lit8 v3, p2, 0x4

    const/16 v4, 0xf0

    const/16 v5, 0x10

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topLine:[[B

    aget-object v3, v3, v1

    shl-int/lit8 p2, p2, 0x3

    const/16 v4, 0x38

    const/16 v6, 0x8

    invoke-static {v2, v4, v3, p2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    iget-object v7, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topLine:[[B

    aget-object v7, v7, v2

    invoke-static {v3, v4, v7, p2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p2

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Encoder;->leftRow:[[B

    aget-object v0, v3, v0

    const/16 v3, 0xf

    invoke-direct {p0, p2, v3, v5, v0}, Lorg/jcodec/codecs/h264/H264Encoder;->copyCol([BII[B)V

    invoke-virtual {p1, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->leftRow:[[B

    aget-object v0, v0, v1

    const/4 v1, 0x7

    invoke-direct {p0, p2, v1, v6, v0}, Lorg/jcodec/codecs/h264/H264Encoder;->copyCol([BII[B)V

    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object p1

    iget-object p2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->leftRow:[[B

    aget-object p2, p2, v2

    invoke-direct {p0, p1, v1, v6, p2}, Lorg/jcodec/codecs/h264/H264Encoder;->copyCol([BII[B)V

    return-void
.end method

.method private copyCol([BII[B)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p4

    if-ge v0, v1, :cond_0

    aget-byte v1, p1, p2

    aput-byte v1, p4, v0

    add-int/2addr p2, p3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static createH264Encoder()Lorg/jcodec/codecs/h264/H264Encoder;
    .locals 2

    new-instance v0, Lorg/jcodec/codecs/h264/H264Encoder;

    new-instance v1, Lorg/jcodec/codecs/h264/encode/DumbRateControl;

    invoke-direct {v1}, Lorg/jcodec/codecs/h264/encode/DumbRateControl;-><init>()V

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/h264/H264Encoder;-><init>(Lorg/jcodec/codecs/h264/encode/RateControl;)V

    return-object v0
.end method

.method private encodeMacroblock(Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;II)V
    .locals 11

    move-object v0, p0

    move-object v1, p1

    sget-object v2, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_2

    iget-object v1, v0, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->save()V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    iget-object v6, v0, Lorg/jcodec/codecs/h264/H264Encoder;->outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

    if-lez p3, :cond_0

    iget-object v2, v0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    add-int/lit8 v4, p3, -0x1

    aget-object v2, v2, v4

    move-object v7, v2

    goto :goto_0

    :cond_0
    move-object v7, v3

    :goto_0
    if-lez p4, :cond_1

    iget-object v2, v0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    aget-object v2, v2, p3

    move-object v8, v2

    goto :goto_1

    :cond_1
    move-object v8, v3

    :goto_1
    add-int v9, p6, p7

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move/from16 v10, p7

    invoke-virtual/range {v1 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->encodeMacroblock(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;II)V

    goto :goto_4

    :cond_2
    sget-object v2, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v1, v2, :cond_5

    iget-object v1, v0, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderP16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->save()V

    iget-object v1, v0, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderP16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;

    iget-object v6, v0, Lorg/jcodec/codecs/h264/H264Encoder;->outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

    if-lez p3, :cond_3

    iget-object v2, v0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    add-int/lit8 v4, p3, -0x1

    aget-object v2, v2, v4

    move-object v7, v2

    goto :goto_2

    :cond_3
    move-object v7, v3

    :goto_2
    if-lez p4, :cond_4

    iget-object v2, v0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    aget-object v2, v2, p3

    move-object v8, v2

    goto :goto_3

    :cond_4
    move-object v8, v3

    :goto_3
    add-int v9, p6, p7

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move/from16 v10, p7

    invoke-virtual/range {v1 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->encodeMacroblock(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;II)V

    :goto_4
    return-void

    :cond_5
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Macroblock of type "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is not supported."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private encodeSlice(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;ZILorg/jcodec/codecs/h264/io/model/SliceType;I)V
    .locals 20

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v0, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v12, p7

    const/4 v13, 0x0

    if-eqz p5, :cond_0

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v12, v1, :cond_0

    const-string v1, "Illegal value of idr = true when sliceType != I"

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move/from16 v1, p5

    :goto_0
    const/4 v2, 0x3

    new-array v3, v2, [Lorg/jcodec/codecs/h264/io/CAVLC;

    new-instance v4, Lorg/jcodec/codecs/h264/io/CAVLC;

    const/4 v5, 0x2

    invoke-direct {v4, v9, v0, v5, v5}, Lorg/jcodec/codecs/h264/io/CAVLC;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;II)V

    aput-object v4, v3, v13

    new-instance v4, Lorg/jcodec/codecs/h264/io/CAVLC;

    const/4 v14, 0x1

    invoke-direct {v4, v9, v0, v14, v14}, Lorg/jcodec/codecs/h264/io/CAVLC;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;II)V

    aput-object v4, v3, v14

    new-instance v4, Lorg/jcodec/codecs/h264/io/CAVLC;

    invoke-direct {v4, v9, v0, v14, v14}, Lorg/jcodec/codecs/h264/io/CAVLC;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;II)V

    aput-object v4, v3, v5

    iput-object v3, v8, Lorg/jcodec/codecs/h264/H264Encoder;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    new-instance v3, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    iget-object v4, v8, Lorg/jcodec/codecs/h264/H264Encoder;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    iget-object v6, v8, Lorg/jcodec/codecs/h264/H264Encoder;->leftRow:[[B

    iget-object v7, v8, Lorg/jcodec/codecs/h264/H264Encoder;->topLine:[[B

    invoke-direct {v3, v4, v6, v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;-><init>([Lorg/jcodec/codecs/h264/io/CAVLC;[[B[[B)V

    iput-object v3, v8, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    new-instance v3, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;

    iget-object v4, v8, Lorg/jcodec/codecs/h264/H264Encoder;->ref:Lorg/jcodec/common/model/Picture;

    iget-object v6, v8, Lorg/jcodec/codecs/h264/H264Encoder;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    new-instance v7, Lorg/jcodec/codecs/h264/encode/MotionEstimator;

    iget v15, v8, Lorg/jcodec/codecs/h264/H264Encoder;->motionSearchRange:I

    invoke-direct {v7, v15}, Lorg/jcodec/codecs/h264/encode/MotionEstimator;-><init>(I)V

    invoke-direct {v3, v9, v4, v6, v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/common/model/Picture;[Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/encode/MotionEstimator;)V

    iput-object v3, v8, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderP16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;

    invoke-virtual {v11, v14}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance v3, Lorg/jcodec/codecs/h264/io/model/NALUnit;

    if-eqz v1, :cond_1

    sget-object v4, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    goto :goto_1

    :cond_1
    sget-object v4, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->NON_IDR_SLICE:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    :goto_1
    invoke-direct {v3, v4, v2}, Lorg/jcodec/codecs/h264/io/model/NALUnit;-><init>(Lorg/jcodec/codecs/h264/io/model/NALUnitType;I)V

    invoke-virtual {v3, v11}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->write(Ljava/nio/ByteBuffer;)V

    new-instance v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    invoke-direct {v2}, Lorg/jcodec/codecs/h264/io/model/SliceHeader;-><init>()V

    iput-object v12, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eqz v1, :cond_2

    new-instance v3, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;

    invoke-direct {v3, v13, v13}, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;-><init>(ZZ)V

    iput-object v3, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;

    :cond_2
    iput-object v0, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iput-object v9, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    shl-int/lit8 v3, p6, 0x1

    iget v4, v8, Lorg/jcodec/codecs/h264/H264Encoder;->maxPOC:I

    rem-int/2addr v3, v4

    iput v3, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picOrderCntLsb:I

    iget v3, v8, Lorg/jcodec/codecs/h264/H264Encoder;->maxFrameNumber:I

    rem-int v3, p6, v3

    iput v3, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picInitQpMinus26:I

    add-int/lit8 v0, v0, 0x1a

    sub-int v0, p8, v0

    iput v0, v2, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceQpDelta:I

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v3

    mul-int v0, v0, v3

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    new-instance v3, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v3, v0}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    new-instance v0, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;-><init>()V

    invoke-virtual {v0, v2, v1, v5, v3}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->write(Lorg/jcodec/codecs/h264/io/model/SliceHeader;ZILorg/jcodec/common/io/BitWriter;)V

    move/from16 v0, p8

    const/4 v15, 0x0

    :goto_2
    iget v1, v9, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/2addr v1, v14

    if-ge v15, v1, :cond_9

    move/from16 v16, v0

    move-object v7, v3

    const/4 v6, 0x0

    :goto_3
    iget v0, v9, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/2addr v0, v14

    if-ge v6, v0, :cond_8

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v12, v0, :cond_3

    invoke-static {v7, v13}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUE(Lorg/jcodec/common/io/BitWriter;I)V

    :cond_3
    invoke-direct {v8, v12}, Lorg/jcodec/codecs/h264/H264Encoder;->selectMBType(Lorg/jcodec/codecs/h264/io/model/SliceType;)Lorg/jcodec/codecs/h264/io/model/MBType;

    move-result-object v5

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v5, v0, :cond_5

    iget-object v0, v8, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    invoke-virtual {v0, v10, v6, v15}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->getPredMode(Lorg/jcodec/common/model/Picture;II)I

    move-result v0

    iget-object v1, v8, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    invoke-virtual {v1, v10, v6, v15}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->getCbpChroma(Lorg/jcodec/common/model/Picture;II)I

    move-result v1

    iget-object v2, v8, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    invoke-virtual {v2, v10, v6, v15}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->getCbpLuma(Lorg/jcodec/common/model/Picture;II)I

    move-result v2

    div-int/lit8 v2, v2, 0xf

    mul-int/lit8 v2, v2, 0xc

    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v2, v1

    add-int/2addr v2, v0

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v12, v0, :cond_4

    const/4 v0, 0x5

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/MBType;->code()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v0, v2

    invoke-static {v7, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUE(Lorg/jcodec/common/io/BitWriter;I)V

    goto :goto_5

    :cond_5
    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/MBType;->code()I

    move-result v0

    invoke-static {v7, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUE(Lorg/jcodec/common/io/BitWriter;I)V

    :goto_5
    iget-object v0, v8, Lorg/jcodec/codecs/h264/H264Encoder;->rc:Lorg/jcodec/codecs/h264/encode/RateControl;

    invoke-interface {v0}, Lorg/jcodec/codecs/h264/encode/RateControl;->initialQpDelta()I

    move-result v0

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {v7}, Lorg/jcodec/common/io/BitWriter;->fork()Lorg/jcodec/common/io/BitWriter;

    move-result-object v17

    add-int v18, v1, v0

    move-object/from16 v0, p0

    move-object v1, v5

    move-object/from16 v2, p3

    move v3, v6

    move v4, v15

    move-object v13, v5

    move-object/from16 v5, v17

    move v14, v6

    move/from16 v6, v16

    move-object/from16 v19, v7

    move/from16 v7, v18

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/H264Encoder;->encodeMacroblock(Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;II)V

    iget-object v0, v8, Lorg/jcodec/codecs/h264/H264Encoder;->rc:Lorg/jcodec/codecs/h264/encode/RateControl;

    invoke-virtual/range {v17 .. v17}, Lorg/jcodec/common/io/BitWriter;->position()I

    move-result v1

    invoke-virtual/range {v19 .. v19}, Lorg/jcodec/common/io/BitWriter;->position()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Lorg/jcodec/codecs/h264/encode/RateControl;->accept(I)I

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {v8, v13}, Lorg/jcodec/codecs/h264/H264Encoder;->restoreMacroblock(Lorg/jcodec/codecs/h264/io/model/MBType;)V

    :cond_6
    if-nez v0, :cond_7

    add-int v16, v16, v18

    iget-object v0, v8, Lorg/jcodec/codecs/h264/H264Encoder;->outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    invoke-direct {v8, v0, v14}, Lorg/jcodec/codecs/h264/H264Encoder;->collectPredictors(Lorg/jcodec/common/model/Picture;I)V

    invoke-direct {v8, v14, v15}, Lorg/jcodec/codecs/h264/H264Encoder;->addToReference(II)V

    add-int/lit8 v6, v14, 0x1

    move-object/from16 v7, v17

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto/16 :goto_3

    :cond_7
    move-object v5, v13

    move v6, v14

    move/from16 v1, v18

    move-object/from16 v7, v19

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto :goto_6

    :cond_8
    move-object/from16 v19, v7

    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v16

    move-object/from16 v3, v19

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto/16 :goto_2

    :cond_9
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Lorg/jcodec/common/io/BitWriter;->write1Bit(I)V

    invoke-virtual {v3}, Lorg/jcodec/common/io/BitWriter;->flush()V

    invoke-virtual {v3}, Lorg/jcodec/common/io/BitWriter;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {v0, v11}, Lorg/jcodec/codecs/h264/H264Utils;->escapeNAL(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private putLastMBLine()V
    .locals 7

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Encoder;->picOut:Lorg/jcodec/common/model/Picture;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v4

    shl-int/lit8 v5, v2, 0x4

    add-int/lit8 v6, v1, -0x1

    shl-int/lit8 v6, v6, 0x4

    invoke-static {v3, v4, v5, v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlkPic(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private restoreMacroblock(Lorg/jcodec/codecs/h264/io/model/MBType;)V
    .locals 3

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderI16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->restore()V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->mbEncoderP16x16:Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/encode/MBEncoderP16x16;->restore()V

    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Macroblock of type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not supported."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private selectMBType(Lorg/jcodec/codecs/h264/io/model/SliceType;)Lorg/jcodec/codecs/h264/io/model/MBType;
    .locals 1

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p1, v0, :cond_0

    sget-object p1, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    return-object p1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p1, v0, :cond_1

    sget-object p1, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    return-object p1

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Unsupported slice type"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writePPS(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)V
    .locals 1

    const/16 v0, 0x400

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->write(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {v0, p1}, Lorg/jcodec/codecs/h264/H264Utils;->escapeNAL(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private writeSPS(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)V
    .locals 1

    const/16 v0, 0x400

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->write(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {v0, p1}, Lorg/jcodec/codecs/h264/H264Utils;->escapeNAL(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)V

    return-void
.end method


# virtual methods
.method public doEncodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;ZILorg/jcodec/codecs/h264/io/model/SliceType;)Ljava/nio/ByteBuffer;
    .locals 10

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result v2

    mul-int v1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    ushr-int/lit8 v1, v0, 0x6

    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->rc:Lorg/jcodec/codecs/h264/encode/RateControl;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getSize()Lorg/jcodec/common/model/Size;

    move-result-object v2

    invoke-interface {v1, v2, v0, p5}, Lorg/jcodec/codecs/h264/encode/RateControl;->startPicture(Lorg/jcodec/common/model/Size;ILorg/jcodec/codecs/h264/io/model/SliceType;)I

    move-result v8

    const/4 v0, 0x1

    if-eqz p3, :cond_0

    new-instance v1, Lorg/jcodec/common/model/Size;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lorg/jcodec/common/model/Size;-><init>(II)V

    invoke-virtual {p0, v1}, Lorg/jcodec/codecs/h264/H264Encoder;->initSPS(Lorg/jcodec/common/model/Size;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/H264Encoder;->initPPS()Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxPicOrderCntLsbMinus4:I

    add-int/lit8 v1, v1, 0x4

    shl-int v1, v0, v1

    iput v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->maxPOC:I

    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v1, v1, 0x4

    shl-int v1, v0, v1

    iput v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->maxFrameNumber:I

    :cond_0
    const/4 v1, 0x3

    if-eqz p3, :cond_1

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->SPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    invoke-direct {v2, v3, v1}, Lorg/jcodec/codecs/h264/io/model/NALUnit;-><init>(Lorg/jcodec/codecs/h264/io/model/NALUnitType;I)V

    invoke-virtual {v2, p2}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->write(Ljava/nio/ByteBuffer;)V

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    invoke-direct {p0, p2, v2}, Lorg/jcodec/codecs/h264/H264Encoder;->writeSPS(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;)V

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance v2, Lorg/jcodec/codecs/h264/io/model/NALUnit;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/NALUnitType;->PPS:Lorg/jcodec/codecs/h264/io/model/NALUnitType;

    invoke-direct {v2, v3, v1}, Lorg/jcodec/codecs/h264/io/model/NALUnit;-><init>(Lorg/jcodec/codecs/h264/io/model/NALUnitType;I)V

    invoke-virtual {v2, p2}, Lorg/jcodec/codecs/h264/io/model/NALUnit;->write(Ljava/nio/ByteBuffer;)V

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-direct {p0, p2, v2}, Lorg/jcodec/codecs/h264/H264Encoder;->writePPS(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)V

    :cond_1
    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v2, v2, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/2addr v2, v0

    iget-object v3, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/2addr v3, v0

    new-array v4, v1, [[B

    const/16 v5, 0x10

    new-array v5, v5, [B

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/16 v5, 0x8

    new-array v7, v5, [B

    aput-object v7, v4, v0

    new-array v5, v5, [B

    const/4 v7, 0x2

    aput-object v5, v4, v7

    iput-object v4, p0, Lorg/jcodec/codecs/h264/H264Encoder;->leftRow:[[B

    new-array v1, v1, [[B

    shl-int/lit8 v4, v2, 0x4

    new-array v5, v4, [B

    aput-object v5, v1, v6

    shl-int/lit8 v5, v2, 0x3

    new-array v9, v5, [B

    aput-object v9, v1, v0

    new-array v0, v5, [B

    aput-object v0, v1, v7

    iput-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topLine:[[B

    shl-int/lit8 v0, v3, 0x4

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v4, v0, v1}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->picOut:Lorg/jcodec/common/model/Picture;

    new-instance v0, Lorg/jcodec/codecs/h264/encode/EncodedMB;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->outMB:Lorg/jcodec/codecs/h264/encode/EncodedMB;

    new-array v0, v2, [Lorg/jcodec/codecs/h264/encode/EncodedMB;

    iput-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    :goto_0
    if-ge v6, v2, :cond_2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->topEncoded:[Lorg/jcodec/codecs/h264/encode/EncodedMB;

    new-instance v1, Lorg/jcodec/codecs/h264/encode/EncodedMB;

    invoke-direct {v1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;-><init>()V

    aput-object v1, v0, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/h264/H264Encoder;->encodeSlice(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;ZILorg/jcodec/codecs/h264/io/model/SliceType;I)V

    invoke-direct {p0}, Lorg/jcodec/codecs/h264/H264Encoder;->putLastMBLine()V

    iget-object p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->picOut:Lorg/jcodec/common/model/Picture;

    iput-object p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->ref:Lorg/jcodec/common/model/Picture;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object p2
.end method

.method public encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    .locals 9

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    if-ne v0, v1, :cond_3

    iget v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->keyInterval:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    iput v2, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    if-nez v0, :cond_1

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    :goto_0
    move-object v8, v0

    iget v7, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    if-nez v7, :cond_2

    const/4 v2, 0x1

    :cond_2
    add-int/lit8 v0, v7, 0x1

    iput v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, v2

    invoke-virtual/range {v3 .. v8}, Lorg/jcodec/codecs/h264/H264Encoder;->doEncodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;ZILorg/jcodec/codecs/h264/io/model/SliceType;)Ljava/nio/ByteBuffer;

    move-result-object p1

    new-instance p2, Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    invoke-direct {p2, p1, v2}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;-><init>(Ljava/nio/ByteBuffer;Z)V

    return-object p2

    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Input picture color is not supported: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public encodeIDRFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 6

    const/4 v4, 0x0

    iput v4, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    const/4 v3, 0x1

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/H264Encoder;->doEncodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;ZILorg/jcodec/codecs/h264/io/model/SliceType;)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public encodePFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 7

    iget v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    add-int/lit8 v5, v0, 0x1

    iput v5, p0, Lorg/jcodec/codecs/h264/H264Encoder;->frameNumber:I

    const/4 v4, 0x1

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v6}, Lorg/jcodec/codecs/h264/H264Encoder;->doEncodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;ZILorg/jcodec/codecs/h264/io/model/SliceType;)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public estimateBufferSize(Lorg/jcodec/common/model/Picture;)I
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result p1

    mul-int v0, v0, p1

    div-int/lit8 v0, v0, 0x2

    const/high16 p1, 0x10000

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method public getKeyInterval()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->keyInterval:I

    return v0
.end method

.method public getMotionSearchRange()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/H264Encoder;->motionSearchRange:I

    return v0
.end method

.method public getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jcodec/common/model/ColorSpace;

    const/4 v1, 0x0

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public initPPS()Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;
    .locals 2

    new-instance v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picInitQpMinus26:I

    return-object v0
.end method

.method public initSPS(Lorg/jcodec/common/model/Size;)Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;
    .locals 6

    new-instance v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;-><init>()V

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v1

    add-int/lit8 v1, v1, 0xf

    shr-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, 0xf

    shr-int/lit8 v1, v1, 0x4

    sub-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    iput-object v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    const/16 v1, 0x42

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->profileIdc:I

    const/16 v1, 0x28

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->levelIdc:I

    iput v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->numRefFrames:I

    iput-boolean v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameMbsOnlyFlag:Z

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->keyInterval:I

    invoke-static {v1}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    iget v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x4

    iget v4, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/2addr v4, v2

    shl-int/lit8 v4, v4, 0x4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v5

    if-ne v1, v5, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v5

    if-eq v4, v5, :cond_1

    :cond_0
    const/4 v3, 0x1

    :cond_1
    iput-boolean v3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCroppingFlag:Z

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v3

    sub-int/2addr v1, v3

    add-int/2addr v1, v2

    shr-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCropRightOffset:I

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    sub-int/2addr v4, p1

    add-int/2addr v4, v2

    shr-int/lit8 p1, v4, 0x1

    iput p1, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameCropBottomOffset:I

    return-object v0
.end method

.method public setKeyInterval(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->keyInterval:I

    return-void
.end method

.method public setMotionSearchRange(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/h264/H264Encoder;->motionSearchRange:I

    return-void
.end method
