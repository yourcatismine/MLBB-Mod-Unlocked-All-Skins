.class public Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;
.super Lorg/jcodec/codecs/mpeg12/MPEGDecoder;
.source "Mpeg2Thumb2x2.java"


# static fields
.field public static BLOCK_POS_X:[I

.field public static BLOCK_POS_Y:[I

.field public static scan2x2:[[I


# instance fields
.field private localPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;

.field private oldPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x1c

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->BLOCK_POS_X:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->BLOCK_POS_Y:[I

    const/4 v0, 0x2

    new-array v0, v0, [[I

    const/16 v1, 0x40

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v1, v1, [I

    fill-array-data v1, :array_3

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->scan2x2:[[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x2
        0x0
        0x2
        0x0
        0x0
        0x0
        0x0
        0x2
        0x2
        0x2
        0x2
        0x0
        0x0
        0x0
        0x0
        0x0
        0x2
        0x0
        0x2
        0x0
        0x0
        0x0
        0x0
        0x2
        0x2
        0x2
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x2
        0x2
        0x0
        0x0
        0x2
        0x2
        0x0
        0x0
        0x2
        0x2
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x1
        0x2
        0x4
        0x3
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x2
        0x4
        0x4
        0x1
        0x3
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;-><init>()V

    return-void
.end method

.method private finishOff(Lorg/jcodec/common/io/BitReader;ILorg/jcodec/common/io/VLC;I)V
    .locals 2

    :goto_0
    const/16 v0, 0x40

    if-ge p2, v0, :cond_2

    invoke-virtual {p3, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    const/16 v1, 0x800

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v1, 0x801

    if-ne v0, v1, :cond_1

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    add-int/2addr p2, v0

    invoke-virtual {p1, p4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method protected blockInter(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;[I[III[I)V
    .locals 6

    const/4 v0, 0x3

    const/4 v1, 0x0

    aput v1, p3, v0

    const/4 v0, 0x2

    aput v1, p3, v0

    const/4 v0, 0x1

    aput v1, p3, v0

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCoeff0:Lorg/jcodec/common/io/VLC;

    if-ne p2, v2, :cond_0

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v2

    if-ne v2, v0, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    aget v2, p7, v1

    mul-int v2, v2, p6

    invoke-static {v0, v2}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->quantInter(II)I

    move-result v2

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    invoke-static {v2, v3}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->toSigned(II)I

    move-result v2

    aput v2, p3, v1

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    aput v1, p3, v1

    const/4 v2, -0x1

    :goto_0
    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x800

    const/4 v5, 0x6

    if-ge v2, v5, :cond_3

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v3

    if-ne v3, v4, :cond_1

    goto :goto_3

    :cond_1
    const/16 v4, 0x801

    if-ne v3, v4, :cond_2

    invoke-virtual {p1, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    add-int/2addr v4, v0

    add-int/2addr v2, v4

    invoke-static {p1, p5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->twosSigned(Lorg/jcodec/common/io/BitReader;I)I

    move-result v4

    aget v5, p7, v2

    mul-int v5, v5, p6

    invoke-static {v4, v5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->quantInterSigned(II)I

    move-result v4

    goto :goto_2

    :cond_2
    shr-int/lit8 v4, v3, 0x6

    add-int/2addr v4, v0

    add-int/2addr v2, v4

    and-int/lit8 v4, v3, 0x3f

    aget v5, p7, v2

    mul-int v5, v5, p6

    invoke-static {v4, v5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->quantInter(II)I

    move-result v4

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v5

    invoke-static {v4, v5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->toSigned(II)I

    move-result v4

    :goto_2
    aget v5, p4, v2

    aput v4, p3, v5

    goto :goto_1

    :cond_3
    :goto_3
    if-eq v3, v4, :cond_4

    invoke-direct {p0, p1, v2, p2, p5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->finishOff(Lorg/jcodec/common/io/BitReader;ILorg/jcodec/common/io/VLC;I)V

    :cond_4
    invoke-static {p3, v1}, Lorg/jcodec/common/dct/IDCT2x2;->idct([II)V

    return-void
.end method

.method protected blockIntra(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;[I[II[IIII[I)V
    .locals 3

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_TO_CC:[I

    aget p5, v0, p5

    if-nez p5, :cond_0

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDCSizeLuma:Lorg/jcodec/common/io/VLC;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDCSizeChroma:Lorg/jcodec/common/io/VLC;

    :goto_0
    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1, v0}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->mpegSigned(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    aget v2, p4, p5

    add-int/2addr v2, v0

    aput v2, p4, p5

    mul-int v2, v2, p8

    aput v2, p3, v1

    const/4 p4, 0x3

    aput v1, p3, p4

    const/4 p4, 0x2

    aput v1, p3, p4

    const/4 p4, 0x1

    aput v1, p3, p4

    const/4 p5, 0x0

    const/4 p8, 0x0

    :goto_2
    const/16 v0, 0x800

    const/4 v2, 0x6

    if-ge p5, v2, :cond_5

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result p8

    if-ne p8, v0, :cond_2

    goto :goto_4

    :cond_2
    const/16 v0, 0x801

    if-ne p8, v0, :cond_4

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    add-int/2addr v0, p4

    add-int/2addr p5, v0

    invoke-static {p1, p7}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->twosSigned(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    mul-int v0, v0, p9

    aget v2, p10, p5

    mul-int v0, v0, v2

    if-ltz v0, :cond_3

    shr-int/lit8 v0, v0, 0x4

    goto :goto_3

    :cond_3
    neg-int v0, v0

    shr-int/lit8 v0, v0, 0x4

    neg-int v0, v0

    goto :goto_3

    :cond_4
    shr-int/lit8 v0, p8, 0x6

    add-int/2addr v0, p4

    add-int/2addr p5, v0

    and-int/lit8 v0, p8, 0x3f

    mul-int v0, v0, p9

    aget v2, p10, p5

    mul-int v0, v0, v2

    shr-int/lit8 v0, v0, 0x4

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    invoke-static {v0, v2}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->toSigned(II)I

    move-result v0

    :goto_3
    aget v2, p6, p5

    aput v0, p3, v2

    goto :goto_2

    :cond_5
    :goto_4
    if-eq p8, v0, :cond_6

    invoke-direct {p0, p1, p5, p2, p7}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->finishOff(Lorg/jcodec/common/io/BitReader;ILorg/jcodec/common/io/VLC;I)V

    :cond_6
    invoke-static {p3, v1}, Lorg/jcodec/common/dct/IDCT2x2;->idct([II)V

    return-void
.end method

.method public decodeMacroblock(Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;I[I[[BILorg/jcodec/common/io/BitReader;IILorg/jcodec/codecs/mpeg12/MPEGPred;)I
    .locals 12

    move-object v11, p0

    move-object/from16 v0, p10

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->localPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;

    if-eqz v1, :cond_0

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->oldPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;

    if-eq v1, v0, :cond_1

    :cond_0
    new-instance v1, Lorg/jcodec/codecs/mpeg12/MPEGPredQuad;

    invoke-direct {v1, v0}, Lorg/jcodec/codecs/mpeg12/MPEGPredQuad;-><init>(Lorg/jcodec/codecs/mpeg12/MPEGPred;)V

    iput-object v1, v11, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->localPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;

    iput-object v0, v11, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->oldPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;

    :cond_1
    iget-object v10, v11, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->localPred:Lorg/jcodec/codecs/mpeg12/MPEGPred;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-super/range {v0 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->decodeMacroblock(Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;I[I[[BILorg/jcodec/common/io/BitReader;IILorg/jcodec/codecs/mpeg12/MPEGPred;)I

    move-result v0

    return v0
.end method

.method protected initContext(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;
    .locals 2

    invoke-super {p0, p1, p2}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->initContext(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;

    move-result-object p1

    iget v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    shr-int/lit8 v0, v0, 0x2

    iput v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    iget v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    shr-int/lit8 v0, v0, 0x2

    iput v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    iget v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picWidth:I

    shr-int/lit8 v0, v0, 0x2

    iput v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picWidth:I

    iget v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picHeight:I

    shr-int/lit8 v0, v0, 0x2

    iput v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picHeight:I

    sget-object v0, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->scan2x2:[[I

    iget-object v1, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-nez v1, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->alternate_scan:I

    :goto_0
    aget-object p2, v0, p2

    iput-object p2, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->scan:[I

    return-object p1
.end method

.method protected mapBlock([I[IIII)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne p5, v2, :cond_1

    if-eq p3, v1, :cond_0

    const/4 v3, 0x5

    if-ne p3, v3, :cond_1

    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    move v3, p4

    :goto_0
    const/4 v4, 0x2

    if-ge p3, v1, :cond_2

    const/4 p5, 0x2

    goto :goto_1

    :cond_2
    sget-object v5, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget p5, v5, p5

    rsub-int/lit8 p5, p5, 0x2

    :goto_1
    shl-int/2addr p4, v1

    add-int/2addr p3, p4

    sget-object p4, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->BLOCK_POS_X:[I

    aget p4, p4, p3

    sget-object v1, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->BLOCK_POS_Y:[I

    aget p3, v1, p3

    shl-int/2addr p3, p5

    add-int/2addr p3, p4

    add-int/2addr p5, v3

    shl-int p4, v2, p5

    aget p5, p2, p3

    aget v0, p1, v0

    add-int/2addr p5, v0

    aput p5, p2, p3

    add-int/lit8 p5, p3, 0x1

    aget v0, p2, p5

    aget v1, p1, v2

    add-int/2addr v0, v1

    aput v0, p2, p5

    add-int/2addr p3, p4

    aget p4, p2, p3

    aget p5, p1, v4

    add-int/2addr p4, p5

    aput p4, p2, p3

    add-int/2addr p3, v2

    aget p4, p2, p3

    const/4 p5, 0x3

    aget p1, p1, p5

    add-int/2addr p4, p1

    aput p4, p2, p3

    return-void
.end method

.method protected put([[I[[BIIIIIIII)V
    .locals 13

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget v0, v0, p4

    const/4 v1, 0x1

    shl-int v0, v1, v0

    add-int v0, p3, v0

    sub-int/2addr v0, v1

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget v2, v2, p4

    shr-int/2addr v0, v2

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget v2, v2, p4

    const/4 v3, 0x2

    rsub-int/lit8 v2, v2, 0x2

    sget-object v4, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_Y:[I

    aget v4, v4, p4

    rsub-int/lit8 v4, v4, 0x2

    const/4 v5, 0x0

    aget-object v7, p2, v5

    shl-int/lit8 v6, p6, 0x2

    shl-int v9, p3, p10

    mul-int v6, v6, v9

    mul-int v8, p9, p3

    add-int/2addr v6, v8

    shl-int/lit8 v8, p5, 0x2

    add-int/2addr v8, v6

    aget-object v10, p1, v5

    const/4 v11, 0x2

    const/4 v12, 0x2

    move-object v6, p0

    invoke-virtual/range {v6 .. v12}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->putSub([BII[III)V

    aget-object v5, p2, v1

    shl-int v6, p6, v4

    shl-int v7, v0, p10

    mul-int v6, v6, v7

    mul-int v0, v0, p9

    add-int/2addr v6, v0

    shl-int v0, p5, v2

    add-int/2addr v0, v6

    aget-object v1, p1, v1

    move-object/from16 p3, p0

    move-object/from16 p4, v5

    move/from16 p5, v0

    move/from16 p6, v7

    move-object/from16 p7, v1

    move/from16 p8, v2

    move/from16 p9, v4

    invoke-virtual/range {p3 .. p9}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->putSub([BII[III)V

    aget-object v1, p2, v3

    aget-object v3, p1, v3

    move-object p1, p0

    move-object p2, v1

    move/from16 p3, v0

    move/from16 p4, v7

    move-object/from16 p5, v3

    move/from16 p6, v2

    move/from16 p7, v4

    invoke-virtual/range {p1 .. p7}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->putSub([BII[III)V

    return-void
.end method

.method protected putSub([BII[III)V
    .locals 4

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p5, v2, :cond_0

    aget p5, p4, v1

    invoke-static {p5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result p5

    aput-byte p5, p1, p2

    add-int/lit8 p5, p2, 0x1

    aget v1, p4, v2

    invoke-static {v1}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result v1

    aput-byte v1, p1, p5

    add-int p5, p2, p3

    const/4 v1, 0x2

    aget v3, p4, v1

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, p5

    add-int/2addr p5, v2

    const/4 v3, 0x3

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, p5

    if-ne p6, v1, :cond_1

    shl-int/lit8 p5, p3, 0x1

    add-int/2addr p2, p5

    aget p5, p4, v0

    invoke-static {p5}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result p5

    aput-byte p5, p1, p2

    add-int/lit8 p5, p2, 0x1

    const/4 p6, 0x5

    aget p6, p4, p6

    invoke-static {p6}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result p6

    aput-byte p6, p1, p5

    add-int/2addr p2, p3

    const/4 p3, 0x6

    aget p3, p4, p3

    invoke-static {p3}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result p3

    aput-byte p3, p1, p2

    add-int/2addr p2, v2

    const/4 p3, 0x7

    aget p3, p4, p3

    invoke-static {p3}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result p3

    aput-byte p3, p1, p2

    goto :goto_1

    :cond_0
    const/4 p5, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget p6, p4, p5

    invoke-static {p6}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result p6

    aput-byte p6, p1, p2

    add-int/lit8 p6, p2, 0x1

    add-int/lit8 v2, p5, 0x1

    aget v2, p4, v2

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result v2

    aput-byte v2, p1, p6

    add-int/lit8 p6, p2, 0x2

    add-int/lit8 v2, p5, 0x2

    aget v2, p4, v2

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result v2

    aput-byte v2, p1, p6

    add-int/lit8 p6, p2, 0x3

    add-int/lit8 v2, p5, 0x3

    aget v2, p4, v2

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;->clipTo8Bit(I)B

    move-result v2

    aput-byte v2, p1, p6

    add-int/2addr p2, p3

    add-int/2addr p5, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
