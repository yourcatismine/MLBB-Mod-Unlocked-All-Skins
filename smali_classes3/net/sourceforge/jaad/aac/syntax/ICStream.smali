.class public Lnet/sourceforge/jaad/aac/syntax/ICStream;
.super Ljava/lang/Object;
.source "ICStream.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/huffman/HCB;
.implements Lnet/sourceforge/jaad/aac/syntax/ScaleFactorTable;
.implements Lnet/sourceforge/jaad/aac/syntax/IQTable;


# static fields
.field private static final SF_DELTA:I = 0x3c

.field private static final SF_OFFSET:I = 0xc8

.field private static randomState:I = 0x1f2e3d4c


# instance fields
.field private final data:[F

.field private final frameLength:I

.field private gainControl:Lnet/sourceforge/jaad/aac/gain/GainControl;

.field private gainControlPresent:Z

.field private globalGain:I

.field private final info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

.field private longestCodewordLen:I

.field private noiseUsed:Z

.field private pulseAmp:[I

.field private pulseCount:I

.field private pulseDataPresent:Z

.field private pulseOffset:[I

.field private pulseStartSWB:I

.field private reorderedSpectralDataLen:I

.field private rvlc:Lnet/sourceforge/jaad/aac/error/RVLC;

.field private final scaleFactors:[F

.field private final sectEnd:[I

.field private final sfbCB:[I

.field private tns:Lnet/sourceforge/jaad/aac/tools/TNS;

.field private tnsDataPresent:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->frameLength:I

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;-><init>(I)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    const/16 v0, 0x78

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sfbCB:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sectEnd:[I

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    new-array p1, v0, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    return-void
.end method

.method private decodePulseData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseCount:I

    const/4 v0, 0x6

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseStartSWB:I

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBCount()I

    move-result v2

    if-ge v0, v2, :cond_4

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    if-eqz v0, :cond_0

    iget v2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseCount:I

    array-length v0, v0

    if-eq v2, v0, :cond_1

    :cond_0
    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseCount:I

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseAmp:[I

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object v2

    iget v3, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseStartSWB:I

    aget v2, v2, v3

    const/4 v3, 0x0

    aput v2, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    aget v2, v0, v3

    const/4 v4, 0x5

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    add-int/2addr v2, v5

    aput v2, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseAmp:[I

    const/4 v2, 0x4

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    aput v5, v0, v3

    :goto_0
    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseCount:I

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    add-int/lit8 v7, v1, -0x1

    aget v7, v6, v7

    add-int/2addr v5, v7

    aput v5, v0, v1

    aget v0, v6, v1

    const/16 v5, 0x3ff

    if-gt v0, v5, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseAmp:[I

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    aput v5, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pulse offset out of range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseOffset:[I

    aget v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-void

    :cond_4
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pulse SWB out of range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseStartSWB:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " > "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method private decodeSpectralData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v1

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v3

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object v4

    const/4 v5, 0x4

    new-array v6, v5, [I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v8, v3, :cond_d

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v11, v8}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v11

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v1, :cond_c

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sfbCB:[I

    aget v13, v13, v10

    aget v14, v4, v12

    add-int v15, v9, v14

    add-int/lit8 v12, v12, 0x1

    aget v16, v4, v12

    sub-int v14, v16, v14

    if-eqz v13, :cond_a

    const/16 v5, 0xf

    if-eq v13, v5, :cond_a

    const/16 v5, 0xe

    if-ne v13, v5, :cond_0

    goto/16 :goto_a

    :cond_0
    const/16 v5, 0xd

    if-ne v13, v5, :cond_4

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v11, :cond_3

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v14, :cond_1

    sget v17, Lnet/sourceforge/jaad/aac/syntax/ICStream;->randomState:I

    const v18, 0x3c88596c

    mul-int v7, v17, v18

    sput v7, Lnet/sourceforge/jaad/aac/syntax/ICStream;->randomState:I

    move/from16 v17, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    add-int v18, v15, v13

    int-to-float v7, v7

    aput v7, v1, v18

    mul-float v7, v7, v7

    add-float/2addr v2, v7

    add-int/lit8 v13, v13, 0x1

    move/from16 v1, v17

    goto :goto_3

    :cond_1
    move/from16 v17, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    aget v1, v1, v10

    move v7, v3

    move-object/from16 v18, v4

    float-to-double v3, v1

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v3, v1

    double-to-float v1, v3

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v14, :cond_2

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    add-int v4, v15, v2

    aget v13, v3, v4

    mul-float v13, v13, v1

    aput v13, v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v5, v5, 0x1

    add-int/lit16 v15, v15, 0x80

    move v3, v7

    move/from16 v1, v17

    move-object/from16 v4, v18

    const/4 v2, 0x0

    goto :goto_2

    :cond_3
    move/from16 v17, v1

    move-object/from16 v18, v4

    move/from16 v21, v3

    move-object/from16 v20, v6

    goto/16 :goto_c

    :cond_4
    move/from16 v17, v1

    move v7, v3

    move-object/from16 v18, v4

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v11, :cond_9

    const/4 v2, 0x5

    if-lt v13, v2, :cond_5

    const/4 v2, 0x2

    goto :goto_6

    :cond_5
    const/4 v2, 0x4

    :goto_6
    const/4 v3, 0x0

    :goto_7
    if-ge v3, v14, :cond_8

    move-object/from16 v4, p1

    const/4 v5, 0x0

    invoke-static {v4, v13, v6, v5}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->decodeSpectralData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I[II)V

    :goto_8
    if-ge v5, v2, :cond_7

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    add-int v19, v15, v3

    add-int v19, v19, v5

    aget v20, v6, v5

    if-lez v20, :cond_6

    sget-object v20, Lnet/sourceforge/jaad/aac/syntax/ICStream;->IQ_TABLE:[F

    aget v21, v6, v5

    aget v20, v20, v21

    move/from16 v21, v7

    goto :goto_9

    :cond_6
    sget-object v20, Lnet/sourceforge/jaad/aac/syntax/ICStream;->IQ_TABLE:[F

    move/from16 v21, v7

    aget v7, v6, v5

    neg-int v7, v7

    aget v7, v20, v7

    neg-float v7, v7

    move/from16 v20, v7

    :goto_9
    aput v20, v4, v19

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    aget v7, v4, v19

    move-object/from16 v20, v6

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    aget v6, v6, v10

    mul-float v7, v7, v6

    aput v7, v4, v19

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v4, p1

    move-object/from16 v6, v20

    move/from16 v7, v21

    goto :goto_8

    :cond_7
    move-object/from16 v20, v6

    move/from16 v21, v7

    add-int/2addr v3, v2

    goto :goto_7

    :cond_8
    move-object/from16 v20, v6

    move/from16 v21, v7

    add-int/lit8 v1, v1, 0x1

    add-int/lit16 v15, v15, 0x80

    goto :goto_5

    :cond_9
    move-object/from16 v20, v6

    move/from16 v21, v7

    goto :goto_c

    :cond_a
    :goto_a
    move/from16 v17, v1

    move/from16 v21, v3

    move-object/from16 v18, v4

    move-object/from16 v20, v6

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v11, :cond_b

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    add-int v3, v15, v14

    const/4 v4, 0x0

    invoke-static {v2, v15, v3, v4}, Ljava/util/Arrays;->fill([FIIF)V

    add-int/lit8 v1, v1, 0x1

    add-int/lit16 v15, v15, 0x80

    goto :goto_b

    :cond_b
    :goto_c
    const/4 v4, 0x0

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v17

    move-object/from16 v4, v18

    move-object/from16 v6, v20

    move/from16 v3, v21

    const/4 v2, 0x0

    const/4 v5, 0x4

    goto/16 :goto_1

    :cond_c
    move/from16 v17, v1

    move/from16 v21, v3

    move-object/from16 v18, v4

    move-object/from16 v20, v6

    const/4 v4, 0x0

    shl-int/lit8 v1, v11, 0x7

    add-int/2addr v9, v1

    add-int/lit8 v8, v8, 0x1

    move/from16 v1, v17

    move-object/from16 v4, v18

    const/4 v2, 0x0

    const/4 v5, 0x4

    goto/16 :goto_0

    :cond_d
    return-void
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZLnet/sourceforge/jaad/aac/DecoderConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isScalefactorResilienceUsed()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->rvlc:Lnet/sourceforge/jaad/aac/error/RVLC;

    if-nez v0, :cond_0

    new-instance v0, Lnet/sourceforge/jaad/aac/error/RVLC;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/error/RVLC;-><init>()V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->rvlc:Lnet/sourceforge/jaad/aac/error/RVLC;

    :cond_0
    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getProfile()Lnet/sourceforge/jaad/aac/Profile;

    move-result-object v0

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/Profile;->isErrorResilientProfile()Z

    move-result v0

    const/16 v1, 0x8

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->globalGain:I

    if-nez p2, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v1, p1, p3, p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;Z)V

    :cond_1
    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSectionDataResilienceUsed()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decodeSectionData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Z)V

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decodeScaleFactors(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p2

    iput-boolean p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->pulseDataPresent:Z

    if-eqz p2, :cond_3

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "PULSE"

    invoke-static {p2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decodePulseData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    goto :goto_0

    :cond_2
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string p2, "pulse data not allowed for short frames"

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p2

    iput-boolean p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->tnsDataPresent:Z

    if-eqz p2, :cond_5

    if-nez v0, :cond_5

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->tns:Lnet/sourceforge/jaad/aac/tools/TNS;

    if-nez p2, :cond_4

    new-instance p2, Lnet/sourceforge/jaad/aac/tools/TNS;

    invoke-direct {p2}, Lnet/sourceforge/jaad/aac/tools/TNS;-><init>()V

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->tns:Lnet/sourceforge/jaad/aac/tools/TNS;

    :cond_4
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->tns:Lnet/sourceforge/jaad/aac/tools/TNS;

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {p2, p1, v0}, Lnet/sourceforge/jaad/aac/tools/TNS;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo;)V

    :cond_5
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p2

    iput-boolean p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->gainControlPresent:Z

    if-eqz p2, :cond_7

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->gainControl:Lnet/sourceforge/jaad/aac/gain/GainControl;

    if-nez p2, :cond_6

    new-instance p2, Lnet/sourceforge/jaad/aac/gain/GainControl;

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->frameLength:I

    invoke-direct {p2, v0}, Lnet/sourceforge/jaad/aac/gain/GainControl;-><init>(I)V

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->gainControl:Lnet/sourceforge/jaad/aac/gain/GainControl;

    :cond_6
    const-string p2, "GAIN"

    invoke-static {p2}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->gainControl:Lnet/sourceforge/jaad/aac/gain/GainControl;

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowSequence()Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lnet/sourceforge/jaad/aac/gain/GainControl;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V

    :cond_7
    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->isSpectralDataResilienceUsed()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/DecoderConfig;->getChannelConfiguration()Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    move-result-object p2

    sget-object p3, Lnet/sourceforge/jaad/aac/ChannelConfiguration;->CHANNEL_CONFIG_STEREO:Lnet/sourceforge/jaad/aac/ChannelConfiguration;

    if-ne p2, p3, :cond_8

    const/16 p2, 0x1800

    goto :goto_1

    :cond_8
    const/16 p2, 0x3000

    :goto_1
    const/16 p3, 0xe

    invoke-interface {p1, p3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p3

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->reorderedSpectralDataLen:I

    const/4 p2, 0x6

    invoke-interface {p1, p2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p1

    const/16 p2, 0x31

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->longestCodewordLen:I

    goto :goto_2

    :cond_9
    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decodeSpectralData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    :goto_2
    return-void
.end method

.method public decodeScaleFactors(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v1

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v2

    const/4 v3, 0x3

    new-array v3, v3, [I

    iget v4, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->globalGain:I

    const/4 v5, 0x0

    aput v4, v3, v5

    add-int/lit8 v4, v4, -0x5a

    const/4 v6, 0x1

    aput v4, v3, v6

    const/4 v4, 0x2

    aput v5, v3, v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_0
    if-ge v7, v1, :cond_6

    const/4 v10, 0x0

    :cond_0
    :goto_1
    if-ge v10, v2, :cond_5

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sectEnd:[I

    aget v11, v11, v8

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sfbCB:[I

    aget v12, v12, v8

    if-eqz v12, :cond_4

    const/16 v13, 0x64

    packed-switch v12, :pswitch_data_0

    :goto_2
    if-ge v10, v11, :cond_2

    aget v12, v3, v5

    invoke-static/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->decodeScaleFactor(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v14

    add-int/lit8 v14, v14, -0x3c

    add-int/2addr v12, v14

    aput v12, v3, v5

    const/16 v14, 0xff

    if-gt v12, v14, :cond_1

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    sget-object v14, Lnet/sourceforge/jaad/aac/syntax/ICStream;->SCALEFACTOR_TABLE:[F

    aget v15, v3, v5

    sub-int/2addr v15, v13

    add-int/lit16 v15, v15, 0xc8

    aget v14, v14, v15

    aput v14, v12, v8

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_1
    new-instance v1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "scalefactor out of range: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v3, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    move-object/from16 v13, p1

    goto :goto_1

    :goto_3
    :pswitch_0
    if-ge v10, v11, :cond_2

    aget v12, v3, v4

    invoke-static/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->decodeScaleFactor(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v14

    add-int/lit8 v14, v14, -0x3c

    add-int/2addr v12, v14

    aput v12, v3, v4

    const/16 v14, -0x9b

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    sget-object v15, Lnet/sourceforge/jaad/aac/syntax/ICStream;->SCALEFACTOR_TABLE:[F

    neg-int v12, v12

    add-int/lit16 v12, v12, 0xc8

    aget v12, v15, v12

    aput v12, v14, v8

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :goto_4
    :pswitch_1
    if-ge v10, v11, :cond_2

    if-eqz v9, :cond_3

    aget v9, v3, v6

    const/16 v12, 0x9

    move-object/from16 v13, p1

    invoke-interface {v13, v12}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v12

    add-int/lit16 v12, v12, -0x100

    add-int/2addr v9, v12

    aput v9, v3, v6

    const/4 v9, 0x0

    goto :goto_5

    :cond_3
    move-object/from16 v13, p1

    aget v12, v3, v6

    invoke-static/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->decodeScaleFactor(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v14

    add-int/lit8 v14, v14, -0x3c

    add-int/2addr v12, v14

    aput v12, v3, v6

    :goto_5
    aget v12, v3, v6

    const/16 v14, -0x64

    invoke-static {v12, v14}, Ljava/lang/Math;->max(II)I

    move-result v12

    const/16 v14, 0x9b

    invoke-static {v12, v14}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    sget-object v15, Lnet/sourceforge/jaad/aac/syntax/ICStream;->SCALEFACTOR_TABLE:[F

    add-int/lit16 v12, v12, 0xc8

    aget v12, v15, v12

    neg-float v12, v12

    aput v12, v14, v8

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_4
    move-object/from16 v13, p1

    :goto_6
    if-ge v10, v11, :cond_0

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    const/4 v14, 0x0

    aput v14, v12, v8

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_5
    move-object/from16 v13, p1

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_6
    return-void

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public decodeSectionData(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Z)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sfbCB:[I

    const/4 v0, 0x0

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([II)V

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sectEnd:[I

    invoke-static {p2, v0}, Ljava/util/Arrays;->fill([II)V

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    goto :goto_0

    :cond_0
    const/4 p2, 0x5

    :goto_0
    const/4 v1, 0x1

    shl-int v2, v1, p2

    sub-int/2addr v2, v1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v4, v1, :cond_6

    const/4 v6, 0x0

    :cond_1
    if-ge v6, v3, :cond_5

    const/4 v7, 0x4

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    const/16 v8, 0xc

    if-eq v7, v8, :cond_4

    move v8, v6

    :goto_2
    invoke-interface {p1, p2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v9

    if-ne v9, v2, :cond_2

    add-int/2addr v8, v9

    goto :goto_2

    :cond_2
    add-int/2addr v8, v9

    if-gt v8, v3, :cond_3

    :goto_3
    if-ge v6, v8, :cond_1

    iget-object v9, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sfbCB:[I

    aput v7, v9, v5

    iget-object v9, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sectEnd:[I

    add-int/lit8 v10, v5, 0x1

    aput v8, v9, v5

    add-int/lit8 v6, v6, 0x1

    move v5, v10

    goto :goto_3

    :cond_3
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "too many bands: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", allowed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    new-instance p1, Lnet/sourceforge/jaad/aac/AACException;

    const-string p2, "invalid huffman codebook: 12"

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    return-void
.end method

.method public getGainControl()Lnet/sourceforge/jaad/aac/gain/GainControl;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->gainControl:Lnet/sourceforge/jaad/aac/gain/GainControl;

    return-object v0
.end method

.method public getGlobalGain()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->globalGain:I

    return v0
.end method

.method public getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->info:Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    return-object v0
.end method

.method public getInvQuantData()[F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->data:[F

    return-object v0
.end method

.method public getLongestCodewordLength()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->longestCodewordLen:I

    return v0
.end method

.method public getReorderedSpectralDataLength()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->reorderedSpectralDataLen:I

    return v0
.end method

.method public getScaleFactors()[F
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->scaleFactors:[F

    return-object v0
.end method

.method public getSectEnd()[I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sectEnd:[I

    return-object v0
.end method

.method public getSfbCB()[I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->sfbCB:[I

    return-object v0
.end method

.method public getTNS()Lnet/sourceforge/jaad/aac/tools/TNS;
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->tns:Lnet/sourceforge/jaad/aac/tools/TNS;

    return-object v0
.end method

.method public isGainControlPresent()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->gainControlPresent:Z

    return v0
.end method

.method public isNoiseUsed()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->noiseUsed:Z

    return v0
.end method

.method public isTNSDataPresent()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/syntax/ICStream;->tnsDataPresent:Z

    return v0
.end method
