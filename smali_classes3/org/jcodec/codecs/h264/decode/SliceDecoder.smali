.class public Lorg/jcodec/codecs/h264/decode/SliceDecoder;
.super Ljava/lang/Object;
.source "SliceDecoder.java"


# instance fields
.field private activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

.field private decoderBDirect:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

.field private decoderIPCM:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIPCM;

.field private decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

.field private decoderInter8x8:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;

.field private decoderIntra16x16:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;

.field private decoderIntraNxN:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntraNxN;

.field private decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

.field private di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

.field private frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

.field private lRefs:Lorg/jcodec/common/IntObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;"
        }
    .end annotation
.end field

.field private mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

.field private parser:Lorg/jcodec/codecs/h264/decode/SliceReader;

.field private refListManager:Lorg/jcodec/codecs/h264/decode/RefListManager;

.field private sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

.field private skipDecoder:Lorg/jcodec/codecs/h264/decode/MBlockSkipDecoder;


# direct methods
.method public constructor <init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/IntObjectMap;Lorg/jcodec/codecs/h264/decode/DeblockerInput;Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;",
            "[",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            "Lorg/jcodec/common/IntObjectMap<",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ">;",
            "Lorg/jcodec/codecs/h264/decode/DeblockerInput;",
            "Lorg/jcodec/codecs/h264/io/model/Frame;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iput-object p5, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    iput-object p3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->lRefs:Lorg/jcodec/common/IntObjectMap;

    return-void
.end method

.method private decodeMBlockB(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 8

    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/io/model/MBType;->isIntra()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    goto/16 :goto_0

    :cond_0
    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v2, Lorg/jcodec/codecs/h264/io/model/MBType;->B_Direct_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderBDirect:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

    invoke-virtual {v0, p1, p2, p3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V

    goto/16 :goto_0

    :cond_1
    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/4 v2, 0x3

    const/4 v5, 0x0

    if-gt v0, v2, :cond_2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v6, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v2, v2, v6

    aget-object v2, v2, v5

    invoke-virtual {v0, p1, p2, p3, v2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decode16x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    goto :goto_0

    :cond_2
    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/16 v2, 0x16

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter8x8:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;

    sget-object v5, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p3

    move-object v3, p2

    move-object v4, v5

    move v5, v6

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/model/SliceType;Z)V

    goto :goto_0

    :cond_3
    iget v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    const/4 v2, 0x1

    and-int/2addr v0, v2

    if-nez v0, :cond_4

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v7, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v6, v6, v7

    aget-object v5, v6, v5

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v7, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v6, v6, v7

    aget-object v6, v6, v2

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, v5

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decode16x8(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v7, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v6, v6, v7

    aget-object v5, v6, v5

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const;->bPredModes:[[Lorg/jcodec/codecs/h264/H264Const$PartPred;

    iget v7, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->mbType:I

    aget-object v6, v6, v7

    aget-object v6, v6, v2

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, v5

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decode8x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    :goto_0
    return-void
.end method

.method private decodeMBlockI(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    return-void
.end method

.method private decodeMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V
    .locals 2

    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->I_NxN:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderIntraNxN:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntraNxN;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntraNxN;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderIntra16x16:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    goto :goto_0

    :cond_1
    const-string v0, "IPCM macroblock found. Not tested, may cause unpredictable behavior."

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderIPCM:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIPCM;

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIPCM;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    :goto_0
    return-void
.end method

.method private decodeMBlockP(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 8

    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    invoke-virtual {v0, p1, p2, p3, v1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decode16x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_16x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decode16x8(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_2

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const$PartPred;->L0:Lorg/jcodec/codecs/h264/H264Const$PartPred;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;->decode8x16(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/codecs/h264/H264Const$PartPred;Lorg/jcodec/codecs/h264/H264Const$PartPred;)V

    goto :goto_0

    :cond_2
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_3

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter8x8:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    const/4 v7, 0x0

    move-object v3, p1

    move-object v4, p3

    move-object v5, p2

    invoke-virtual/range {v2 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/model/SliceType;Z)V

    goto :goto_0

    :cond_3
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/MBType;->P_8x8ref0:Lorg/jcodec/codecs/h264/io/model/MBType;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->curMbType:Lorg/jcodec/codecs/h264/io/model/MBType;

    if-ne v0, v1, :cond_4

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter8x8:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;

    sget-object v6, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    const/4 v7, 0x1

    move-object v3, p1

    move-object v4, p3

    move-object v5, p2

    invoke-virtual/range {v2 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/model/SliceType;Z)V

    goto :goto_0

    :cond_4
    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMBlockIInt(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    :goto_0
    return-void
.end method

.method private decodeMacroblocks([[Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 8

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    const/16 v1, 0x10

    invoke-static {v1, v1, v0}, Lorg/jcodec/common/model/Picture;->create(IILorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/lit8 v1, v1, 0x1

    new-instance v2, Lorg/jcodec/codecs/h264/decode/MBlock;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->activeSps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v3, v3, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    invoke-direct {v2, v3}, Lorg/jcodec/codecs/h264/decode/MBlock;-><init>(Lorg/jcodec/common/model/ColorSpace;)V

    :goto_0
    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->parser:Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-virtual {v3, v2}, Lorg/jcodec/codecs/h264/decode/SliceReader;->readMacroblock(Lorg/jcodec/codecs/h264/decode/MBlock;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->parser:Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-virtual {v3}, Lorg/jcodec/codecs/h264/decode/SliceReader;->getSliceHeader()Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object v3

    iget-object v3, v3, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {p0, v2, v3, v0, p1}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget v4, v2, Lorg/jcodec/codecs/h264/decode/MBlock;->mbIdx:I

    invoke-interface {v3, v4}, Lorg/jcodec/codecs/h264/decode/aso/Mapper;->getAddress(I)I

    move-result v3

    rem-int v4, v3, v1

    div-int v5, v3, v1

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {p0, v6, v0, v4, v5}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->putMacroblock(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;II)V

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->shs:[Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    iget-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->parser:Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-virtual {v7}, Lorg/jcodec/codecs/h264/decode/SliceReader;->getSliceHeader()Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object v7

    aput-object v7, v6, v3

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->refsUsed:[[[Lorg/jcodec/codecs/h264/io/model/Frame;

    aput-object p1, v6, v3

    invoke-direct {p0, v2, v4, v5}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->fillCoeff(Lorg/jcodec/codecs/h264/decode/MBlock;II)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->fill(I)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/decode/MBlock;->clear()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private fillCoeff(Lorg/jcodec/codecs/h264/decode/MBlock;II)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    sget-object v1, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v1, v1, v0

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v2, v2, v0

    shl-int/lit8 v3, p2, 0x2

    add-int/2addr v3, v1

    shl-int/lit8 v1, p3, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v2, v2, Lorg/jcodec/codecs/h264/decode/DeblockerInput;->nCoeff:[[I

    aget-object v1, v2, v1

    iget-object v2, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->nCoeff:[I

    aget v2, v2, v0

    aput v2, v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initContext()V
    .locals 10

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->parser:Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/decode/SliceReader;->getSliceHeader()Lorg/jcodec/codecs/h264/io/model/SliceHeader;

    move-result-object v0

    new-instance v1, Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-direct {v1, v0}, Lorg/jcodec/codecs/h264/decode/DecoderState;-><init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;)V

    iput-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    new-instance v1, Lorg/jcodec/codecs/h264/decode/aso/MapManager;

    iget-object v2, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v3, v0, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    invoke-direct {v1, v2, v3}, Lorg/jcodec/codecs/h264/decode/aso/MapManager;-><init>(Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;)V

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/h264/decode/aso/MapManager;->getMapper(Lorg/jcodec/codecs/h264/io/model/SliceHeader;)Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    move-result-object v2

    iput-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    new-instance v7, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v5

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move-object v1, v7

    move-object v3, v0

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderIntra16x16:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntra16x16;

    new-instance v7, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntraNxN;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v5

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntraNxN;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderIntraNxN:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIntraNxN;

    new-instance v7, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v5

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter;

    new-instance v7, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v5

    iget-object v6, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderBDirect:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

    new-instance v8, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v6

    iget-object v9, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move-object v1, v8

    move-object v3, v7

    move-object v4, v0

    move-object v7, v9

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v8, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderInter8x8:Lorg/jcodec/codecs/h264/decode/MBlockDecoderInter8x8;

    new-instance v8, Lorg/jcodec/codecs/h264/decode/MBlockSkipDecoder;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderBDirect:Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;

    iget-object v5, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->di:Lorg/jcodec/codecs/h264/decode/DeblockerInput;

    iget-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v6

    iget-object v7, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/codecs/h264/decode/MBlockSkipDecoder;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/decode/MBlockDecoderBDirect;Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/codecs/h264/decode/DeblockerInput;ILorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v8, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->skipDecoder:Lorg/jcodec/codecs/h264/decode/MBlockSkipDecoder;

    new-instance v1, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIPCM;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->mapper:Lorg/jcodec/codecs/h264/decode/aso/Mapper;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderState:Lorg/jcodec/codecs/h264/decode/DecoderState;

    invoke-direct {v1, v2, v3}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderIPCM;-><init>(Lorg/jcodec/codecs/h264/decode/aso/Mapper;Lorg/jcodec/codecs/h264/decode/DecoderState;)V

    iput-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decoderIPCM:Lorg/jcodec/codecs/h264/decode/MBlockDecoderIPCM;

    new-instance v1, Lorg/jcodec/codecs/h264/decode/RefListManager;

    iget-object v2, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->sRefs:[Lorg/jcodec/codecs/h264/io/model/Frame;

    iget-object v3, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->lRefs:Lorg/jcodec/common/IntObjectMap;

    iget-object v4, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-direct {v1, v0, v2, v3, v4}, Lorg/jcodec/codecs/h264/decode/RefListManager;-><init>(Lorg/jcodec/codecs/h264/io/model/SliceHeader;[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/IntObjectMap;Lorg/jcodec/codecs/h264/io/model/Frame;)V

    iput-object v1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->refListManager:Lorg/jcodec/codecs/h264/decode/RefListManager;

    return-void
.end method


# virtual methods
.method public decode(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/codecs/h264/io/model/SliceType;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V
    .locals 1

    iget-boolean v0, p1, Lorg/jcodec/codecs/h264/decode/MBlock;->skipped:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->skipDecoder:Lorg/jcodec/codecs/h264/decode/MBlockSkipDecoder;

    invoke-virtual {v0, p1, p4, p3, p2}, Lorg/jcodec/codecs/h264/decode/MBlockSkipDecoder;->decodeSkip(Lorg/jcodec/codecs/h264/decode/MBlock;[[Lorg/jcodec/codecs/h264/io/model/Frame;Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/model/SliceType;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->I:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p2, v0, :cond_1

    invoke-direct {p0, p1, p3}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMBlockI(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;)V

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p2, v0, :cond_2

    invoke-direct {p0, p1, p3, p4}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMBlockP(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1, p3, p4}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMBlockB(Lorg/jcodec/codecs/h264/decode/MBlock;Lorg/jcodec/common/model/Picture;[[Lorg/jcodec/codecs/h264/io/model/Frame;)V

    :goto_0
    return-void
.end method

.method public decodeFromReader(Lorg/jcodec/codecs/h264/decode/SliceReader;)V
    .locals 2

    iput-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->parser:Lorg/jcodec/codecs/h264/decode/SliceReader;

    invoke-direct {p0}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->initContext()V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "============%d============= "

    aput-object v1, p1, v0

    iget-object v0, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->frameOut:Lorg/jcodec/codecs/h264/io/model/Frame;

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/io/model/Frame;->getPOC()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/decode/MBlockDecoderUtils;->debugPrint([Ljava/lang/Object;)V

    iget-object p1, p0, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->refListManager:Lorg/jcodec/codecs/h264/decode/RefListManager;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/decode/RefListManager;->getRefList()[[Lorg/jcodec/codecs/h264/io/model/Frame;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/h264/decode/SliceDecoder;->decodeMacroblocks([[Lorg/jcodec/codecs/h264/io/model/Frame;)V

    return-void
.end method

.method public putMacroblock(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;II)V
    .locals 15

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v8

    invoke-virtual {v0, v5}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    const/16 v11, 0x10

    if-ge v9, v11, :cond_0

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v12

    mul-int/lit8 v13, p4, 0x10

    add-int/2addr v13, v9

    mul-int v13, v13, v4

    mul-int/lit8 v14, p3, 0x10

    add-int/2addr v13, v14

    invoke-static {v12, v10, v3, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v10, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_1

    invoke-virtual {v1, v5}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v9

    mul-int/lit8 v10, v3, 0x8

    mul-int/lit8 v11, p4, 0x8

    add-int/2addr v11, v3

    mul-int v11, v11, v0

    mul-int/lit8 v12, p3, 0x8

    add-int/2addr v11, v12

    invoke-static {v9, v10, v6, v11, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-ge v2, v4, :cond_2

    invoke-virtual {v1, v7}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    mul-int/lit8 v5, v2, 0x8

    mul-int/lit8 v6, p4, 0x8

    add-int/2addr v6, v2

    mul-int v6, v6, v0

    mul-int/lit8 v9, p3, 0x8

    add-int/2addr v6, v9

    invoke-static {v3, v5, v8, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method
