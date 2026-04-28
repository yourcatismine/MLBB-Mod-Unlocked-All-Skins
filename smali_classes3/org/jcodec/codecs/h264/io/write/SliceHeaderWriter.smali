.class public Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;
.super Ljava/lang/Object;
.source "SliceHeaderWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static CeilLog2(I)I
    .locals 1

    add-int/lit8 p0, p0, -0x1

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_0

    shr-int/lit8 p0, p0, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private writeDecRefPicMarking(Lorg/jcodec/codecs/h264/io/model/SliceHeader;ZLorg/jcodec/common/io/BitWriter;)V
    .locals 7

    if-eqz p2, :cond_0

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->isDiscardDecodedPics()Z

    move-result p2

    const-string v0, "SH: no_output_of_prior_pics_flag"

    invoke-static {p3, p2, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/RefPicMarkingIDR;->isUseForlongTerm()Z

    move-result p1

    const-string p2, "SH: long_term_reference_flag"

    invoke-static {p3, p1, p2}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    iget-object p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingNonIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    const-string v2, "SH: adaptive_ref_pic_marking_mode_flag"

    invoke-static {p3, p2, v2}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    iget-object p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingNonIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking;

    if-eqz p2, :cond_3

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicMarkingNonIDR:Lorg/jcodec/codecs/h264/io/model/RefPicMarking;

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking;->getInstructions()[Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;

    move-result-object p1

    const/4 p2, 0x0

    :goto_1
    array-length v2, p1

    const-string v3, "SH: memory_management_control_operation"

    if-ge p2, v2, :cond_2

    aget-object v2, p1, p2

    sget-object v4, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter$1;->$SwitchMap$org$jcodec$codecs$h264$io$model$RefPicMarking$InstrType:[I

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getType()Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$InstrType;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const-string v5, "SH: long_term_frame_idx"

    const-string v6, "SH: difference_of_pic_nums_minus1"

    packed-switch v4, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    const/4 v4, 0x6

    invoke-static {p3, v4, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v2

    invoke-static {p3, v2, v5}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    goto :goto_2

    :pswitch_1
    const/4 v2, 0x5

    invoke-static {p3, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    goto :goto_2

    :pswitch_2
    const/4 v4, 0x4

    invoke-static {p3, v4, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v2

    add-int/2addr v2, v1

    const-string v3, "SH: max_long_term_frame_idx_plus1"

    invoke-static {p3, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    goto :goto_2

    :pswitch_3
    const/4 v4, 0x3

    invoke-static {p3, v4, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-static {p3, v3, v6}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg2()I

    move-result v2

    invoke-static {p3, v2, v5}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    goto :goto_2

    :pswitch_4
    const/4 v4, 0x2

    invoke-static {p3, v4, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v2

    const-string v3, "SH: long_term_pic_num"

    invoke-static {p3, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    goto :goto_2

    :pswitch_5
    invoke-static {p3, v1, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/RefPicMarking$Instruction;->getArg1()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-static {p3, v2, v6}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :goto_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_2
    invoke-static {p3, v0, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_3
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private writeOffsetWeight(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;I)V
    .locals 10

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaLog2WeightDenom:I

    const/4 v2, 0x1

    shl-int v1, v2, v1

    iget-object v3, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget v3, v3, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaLog2WeightDenom:I

    shl-int v3, v2, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaWeight:[[I

    aget-object v6, v6, p3

    array-length v6, v6

    if-ge v5, v6, :cond_6

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaWeight:[[I

    aget-object v6, v6, p3

    aget v6, v6, v5

    if-ne v6, v1, :cond_1

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaOffset:[[I

    aget-object v6, v6, p3

    aget v6, v6, v5

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v6, 0x1

    :goto_2
    const-string v7, "SH: luma_weight_l0_flag"

    invoke-static {p2, v6, v7}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    if-eqz v6, :cond_2

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaWeight:[[I

    aget-object v6, v6, p3

    aget v6, v6, v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "SH: luma_weight_l"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p2, v6, v7}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaOffset:[[I

    aget-object v6, v6, p3

    aget v6, v6, v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "SH: luma_offset_l"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p2, v6, v7}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_2
    iget-object v6, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    sget-object v7, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    if-eq v6, v7, :cond_5

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaWeight:[[[I

    aget-object v6, v6, p3

    aget-object v6, v6, v4

    aget v6, v6, v5

    if-ne v6, v3, :cond_4

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaOffset:[[[I

    aget-object v6, v6, p3

    aget-object v6, v6, v4

    aget v6, v6, v5

    if-nez v6, :cond_4

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaWeight:[[[I

    aget-object v6, v6, p3

    aget-object v6, v6, v2

    aget v6, v6, v5

    if-ne v6, v3, :cond_4

    iget-object v6, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v6, v6, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaOffset:[[[I

    aget-object v6, v6, p3

    aget-object v6, v6, v2

    aget v6, v6, v5

    if-eqz v6, :cond_3

    goto :goto_3

    :cond_3
    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v6, 0x1

    :goto_4
    const-string v7, "SH: chroma_weight_l0_flag"

    invoke-static {p2, v6, v7}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    if-eqz v6, :cond_5

    const/4 v6, 0x0

    :goto_5
    const/4 v7, 0x2

    if-ge v6, v7, :cond_5

    iget-object v7, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaWeight:[[[I

    aget-object v7, v7, p3

    aget-object v7, v7, v6

    aget v7, v7, v5

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "SH: chroma_weight_l"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p2, v7, v8}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-object v7, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget-object v7, v7, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaOffset:[[[I

    aget-object v7, v7, p3

    aget-object v7, v7, v6

    aget v7, v7, v5

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "SH: chroma_offset_l"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p2, v7, v8}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private writePredWeightTable(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;)V
    .locals 3

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget v1, v1, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->lumaLog2WeightDenom:I

    const-string v2, "SH: luma_log2_weight_denom"

    invoke-static {p2, v1, v2}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-object v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->chromaFormatIdc:Lorg/jcodec/common/model/ColorSpace;

    sget-object v1, Lorg/jcodec/common/model/ColorSpace;->MONO:Lorg/jcodec/common/model/ColorSpace;

    if-eq v0, v1, :cond_0

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->predWeightTable:Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/PredictionWeightTable;->chromaLog2WeightDenom:I

    const-string v1, "SH: chroma_log2_weight_denom"

    invoke-static {p2, v0, v1}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writeOffsetWeight(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;I)V

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writeOffsetWeight(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;I)V

    :cond_1
    return-void
.end method

.method private writeRefPicListReordering(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;)V
    .locals 4

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {v0}, Lorg/jcodec/codecs/h264/io/model/SliceType;->isInter()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    if-eqz v0, :cond_0

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v3, "SH: ref_pic_list_reordering_flag_l0"

    invoke-static {p2, v0, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    if-eqz v0, :cond_1

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v0, v0, v2

    invoke-direct {p0, v0, p2}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writeReorderingList([[ILorg/jcodec/common/io/BitWriter;)V

    :cond_1
    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v0, v3, :cond_3

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    if-eqz v0, :cond_2

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    const-string v0, "SH: ref_pic_list_reordering_flag_l1"

    invoke-static {p2, v2, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    if-eqz v2, :cond_3

    iget-object p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->refPicReordering:[[[I

    aget-object p1, p1, v1

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writeReorderingList([[ILorg/jcodec/common/io/BitWriter;)V

    :cond_3
    return-void
.end method

.method private writeReorderingList([[ILorg/jcodec/common/io/BitWriter;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    aget-object v2, p1, v0

    array-length v3, v2

    const-string v4, "SH: reordering_of_pic_nums_idc"

    if-ge v1, v3, :cond_1

    aget v2, v2, v1

    invoke-static {p2, v2, v4}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    const/4 v2, 0x1

    aget-object v2, p1, v2

    aget v2, v2, v1

    const-string v3, "SH: abs_diff_pic_num_minus1"

    invoke-static {p2, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x3

    invoke-static {p2, p1, v4}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public write(Lorg/jcodec/codecs/h264/io/model/SliceHeader;ZILorg/jcodec/common/io/BitWriter;)V
    .locals 8

    iget-object v0, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sps:Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;

    iget-object v1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->pps:Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->firstMbInSlice:I

    const-string v3, "SH: first_mb_in_slice"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {v2}, Lorg/jcodec/codecs/h264/io/model/SliceType;->ordinal()I

    move-result v2

    iget-boolean v3, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceTypeRestr:Z

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    const/4 v3, 0x5

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    add-int/2addr v2, v3

    const-string v3, "SH: slice_type"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picParameterSetId:I

    const-string v3, "SH: pic_parameter_set_id"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget v3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v3, v3, 0x4

    const/4 v6, 0x1

    shl-int v3, v6, v3

    if-gt v2, v3, :cond_15

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->frameNum:I

    iget v3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 v3, v3, 0x4

    const-string v7, "SH: frame_num"

    invoke-static {p4, v2, v3, v7}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUtrace(Lorg/jcodec/common/io/BitWriter;IILjava/lang/String;)V

    iget-boolean v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->frameMbsOnlyFlag:Z

    if-nez v2, :cond_1

    iget-boolean v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->fieldPicFlag:Z

    const-string v3, "SH: field_pic_flag"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    iget-boolean v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->fieldPicFlag:Z

    if-eqz v2, :cond_1

    iget-boolean v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->bottomFieldFlag:Z

    const-string v3, "SH: bottom_field_flag"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_2

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->idrPicId:I

    const-string v3, "SH: idr_pic_id"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_2
    iget v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    if-nez v2, :cond_4

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picOrderCntLsb:I

    iget v3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxPicOrderCntLsbMinus4:I

    add-int/lit8 v3, v3, 0x4

    shl-int v3, v6, v3

    if-gt v2, v3, :cond_3

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->picOrderCntLsb:I

    iget v3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxPicOrderCntLsbMinus4:I

    add-int/lit8 v3, v3, 0x4

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeU(Lorg/jcodec/common/io/BitWriter;II)V

    iget-boolean v2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picOrderPresentFlag:Z

    if-eqz v2, :cond_4

    iget-boolean v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->fieldPicFlag:Z

    if-nez v2, :cond_4

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCntBottom:I

    const-string v3, "SH: delta_pic_order_cnt_bottom"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "pic_order_cnt_lsb > "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxPicOrderCntLsbMinus4:I

    add-int/lit8 p3, p3, 0x4

    shl-int p3, v6, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_1
    iget v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picOrderCntType:I

    if-ne v2, v6, :cond_5

    iget-boolean v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->deltaPicOrderAlwaysZeroFlag:Z

    if-nez v2, :cond_5

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget v2, v2, v5

    const-string v3, "SH: delta_pic_order_cnt"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-boolean v2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->picOrderPresentFlag:Z

    if-eqz v2, :cond_5

    iget-boolean v2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->fieldPicFlag:Z

    if-nez v2, :cond_5

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->deltaPicOrderCnt:[I

    aget v2, v2, v6

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_5
    iget-boolean v2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->redundantPicCntPresentFlag:Z

    if-eqz v2, :cond_6

    iget v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->redundantPicCnt:I

    const-string v3, "SH: redundant_pic_cnt"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_6
    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v2, v3, :cond_7

    iget-boolean v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->directSpatialMvPredFlag:Z

    const-string v3, "SH: direct_spatial_mv_pred_flag"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    :cond_7
    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v2, v3, :cond_8

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->SP:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v2, v3, :cond_8

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v2, v3, :cond_9

    :cond_8
    iget-boolean v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveOverrideFlag:Z

    const-string v3, "SH: num_ref_idx_active_override_flag"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    iget-boolean v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveOverrideFlag:Z

    if-eqz v2, :cond_9

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    aget v2, v2, v5

    const-string v3, "SH: num_ref_idx_l0_active_minus1"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v2, v3, :cond_9

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->numRefIdxActiveMinus1:[I

    aget v2, v2, v6

    const-string v3, "SH: num_ref_idx_l1_active_minus1"

    invoke-static {p4, v2, v3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_9
    invoke-direct {p0, p1, p4}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writeRefPicListReordering(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;)V

    iget-boolean v2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->weightedPredFlag:Z

    if-eqz v2, :cond_a

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v2, v3, :cond_b

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->SP:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq v2, v3, :cond_b

    :cond_a
    iget v2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->weightedBipredIdc:I

    if-ne v2, v6, :cond_c

    iget-object v2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object v3, Lorg/jcodec/codecs/h264/io/model/SliceType;->B:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne v2, v3, :cond_c

    :cond_b
    invoke-direct {p0, p1, p4}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writePredWeightTable(Lorg/jcodec/codecs/h264/io/model/SliceHeader;Lorg/jcodec/common/io/BitWriter;)V

    :cond_c
    if-eqz p3, :cond_d

    invoke-direct {p0, p1, p2, p4}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->writeDecRefPicMarking(Lorg/jcodec/codecs/h264/io/model/SliceHeader;ZLorg/jcodec/common/io/BitWriter;)V

    :cond_d
    iget-boolean p2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->entropyCodingModeFlag:Z

    if-eqz p2, :cond_e

    iget-object p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    invoke-virtual {p2}, Lorg/jcodec/codecs/h264/io/model/SliceType;->isInter()Z

    move-result p2

    if-eqz p2, :cond_e

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->cabacInitIdc:I

    const-string p3, "SH: cabac_init_idc"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_e
    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceQpDelta:I

    const-string p3, "SH: slice_qp_delta"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget-object p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object p3, Lorg/jcodec/codecs/h264/io/model/SliceType;->SP:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-eq p2, p3, :cond_f

    iget-object p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object p3, Lorg/jcodec/codecs/h264/io/model/SliceType;->SI:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p2, p3, :cond_11

    :cond_f
    iget-object p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceType:Lorg/jcodec/codecs/h264/io/model/SliceType;

    sget-object p3, Lorg/jcodec/codecs/h264/io/model/SliceType;->SP:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p2, p3, :cond_10

    iget-boolean p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->spForSwitchFlag:Z

    const-string p3, "SH: sp_for_switch_flag"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeBool(Lorg/jcodec/common/io/BitWriter;ZLjava/lang/String;)V

    :cond_10
    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceQsDelta:I

    const-string p3, "SH: slice_qs_delta"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_11
    iget-boolean p2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->deblockingFilterControlPresentFlag:Z

    if-eqz p2, :cond_12

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->disableDeblockingFilterIdc:I

    const-string p3, "SH: disable_deblocking_filter_idc"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->disableDeblockingFilterIdc:I

    if-eq p2, v6, :cond_12

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceAlphaC0OffsetDiv2:I

    const-string p3, "SH: slice_alpha_c0_offset_div2"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    iget p2, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceBetaOffsetDiv2:I

    const-string p3, "SH: slice_beta_offset_div2"

    invoke-static {p4, p2, p3}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSEtrace(Lorg/jcodec/common/io/BitWriter;ILjava/lang/String;)V

    :cond_12
    iget p2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->numSliceGroupsMinus1:I

    if-lez p2, :cond_14

    iget p2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->sliceGroupMapType:I

    const/4 p3, 0x3

    if-lt p2, p3, :cond_14

    iget p2, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->sliceGroupMapType:I

    if-gt p2, v4, :cond_14

    iget p2, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/2addr p2, v6

    iget p3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/2addr p3, v6

    mul-int p2, p2, p3

    iget p3, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->sliceGroupChangeRateMinus1:I

    add-int/2addr p3, v6

    div-int/2addr p2, p3

    iget p3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picHeightInMapUnitsMinus1:I

    add-int/2addr p3, v6

    iget v0, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->picWidthInMbsMinus1:I

    add-int/2addr v0, v6

    mul-int p3, p3, v0

    iget v0, v1, Lorg/jcodec/codecs/h264/io/model/PictureParameterSet;->sliceGroupChangeRateMinus1:I

    add-int/2addr v0, v6

    rem-int/2addr p3, v0

    if-lez p3, :cond_13

    add-int/lit8 p2, p2, 0x1

    :cond_13
    add-int/2addr p2, v6

    invoke-static {p2}, Lorg/jcodec/codecs/h264/io/write/SliceHeaderWriter;->CeilLog2(I)I

    move-result p2

    iget p1, p1, Lorg/jcodec/codecs/h264/io/model/SliceHeader;->sliceGroupChangeCycle:I

    invoke-static {p4, p1, p2}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeU(Lorg/jcodec/common/io/BitWriter;II)V

    :cond_14
    return-void

    :cond_15
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "frame_num > "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, v0, Lorg/jcodec/codecs/h264/io/model/SeqParameterSet;->log2MaxFrameNumMinus4:I

    add-int/lit8 p3, p3, 0x4

    shl-int p3, v6, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
