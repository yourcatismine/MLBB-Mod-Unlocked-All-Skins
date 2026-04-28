.class public Lorg/jcodec/codecs/mpa/Mp3Decoder;
.super Ljava/lang/Object;
.source "Mp3Decoder.java"

# interfaces
.implements Lorg/jcodec/common/AudioDecoder;


# static fields
.field private static ALL_TRUE:[Z = null

.field private static final NUM_BANDS:I = 0x20

.field private static final SAMPLES_PER_BAND:I = 0x12


# instance fields
.field private channels:I

.field private dequant:[[F

.field private filter:[Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

.field final fourByThree:D

.field private frameData:Ljava/nio/ByteBuffer;

.field private initialized:Z

.field private mdctIn:[F

.field private mdctOut:[F

.field private prevBlk:[[F

.field private samples:[F

.field private sfreq:I

.field private tmpOut:[[S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->ALL_TRUE:[Z

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v3, v1, v2

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->filter:[Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    const-wide v1, 0x3ff5555555555555L    # 1.3333333333333333

    iput-wide v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->fourByThree:D

    const/16 v1, 0x1000

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    const/16 v1, 0x20

    new-array v1, v1, [F

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->samples:[F

    const/16 v1, 0x12

    new-array v1, v1, [F

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctIn:[F

    const/16 v1, 0x24

    new-array v1, v1, [F

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctOut:[F

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequant:[[F

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[S

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->tmpOut:[[S

    return-void

    nop

    :array_0
    .array-data 4
        0x2
        0x240
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x240
    .end array-data
.end method

.method private antialias(Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[F)V
    .locals 10

    iget-boolean v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    iget v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-ne v0, v1, :cond_0

    iget-boolean v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-eqz v0, :cond_1

    iget p1, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-ne p1, v1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/16 p1, 0x1f

    :goto_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    if-ge v1, p1, :cond_3

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2

    add-int/lit8 v4, v2, 0x11

    sub-int/2addr v4, v3

    add-int/lit8 v5, v2, 0x12

    add-int/2addr v5, v3

    aget v6, p2, v4

    aget v7, p2, v5

    sget-object v8, Lorg/jcodec/codecs/mpa/MpaConst;->cs:[F

    aget v8, v8, v3

    mul-float v8, v8, v6

    sget-object v9, Lorg/jcodec/codecs/mpa/MpaConst;->ca:[F

    aget v9, v9, v3

    mul-float v9, v9, v7

    sub-float/2addr v8, v9

    aput v8, p2, v4

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->cs:[F

    aget v4, v4, v3

    mul-float v7, v7, v4

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->ca:[F

    aget v4, v4, v3

    mul-float v6, v6, v4

    add-float/2addr v7, v6

    aput v7, p2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x12

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static appendSamples(Ljava/nio/ByteBuffer;[SI)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-short v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static appendSamplesInterleave(Ljava/nio/ByteBuffer;[S[SI)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    aget-short v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    aget-short v1, p2, v0

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private decodeGranule(Lorg/jcodec/codecs/mpa/MpaHeader;Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;Lorg/jcodec/common/io/BitReader;[Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;I)V
    .locals 17

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    iget-object v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequant:[[F

    const/4 v12, 0x0

    aget-object v0, v0, v12

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequant:[[F

    const/4 v13, 0x1

    aget-object v0, v0, v13

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    const/4 v14, 0x0

    :goto_0
    iget v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->channels:I

    if-ge v14, v0, :cond_2

    invoke-virtual/range {p4 .. p4}, Lorg/jcodec/common/io/BitReader;->position()I

    move-result v3

    iget-object v0, v9, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    aget-object v0, v0, v14

    aget-object v15, v0, p6

    iget v0, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    if-ne v0, v13, :cond_1

    aget-object v0, v11, v14

    if-nez p6, :cond_0

    sget-object v1, Lorg/jcodec/codecs/mpa/Mp3Decoder;->ALL_TRUE:[Z

    goto :goto_1

    :cond_0
    iget-object v1, v9, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->scfsi:[[Z

    aget-object v1, v1, v14

    :goto_1
    iget-object v2, v9, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    aget-object v2, v2, v14

    aget-object v2, v2, p6

    invoke-static {v10, v2, v1}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readScaleFactors(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[Z)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    move-result-object v2

    aput-object v2, v11, v14

    invoke-direct {v6, v2, v0, v1}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mergeScaleFac(Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;[Z)V

    goto :goto_2

    :cond_1
    invoke-static {v10, v7, v15, v14}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readLSFScaleFactors(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/MpaHeader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;I)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    move-result-object v0

    aput-object v0, v11, v14

    :goto_2
    const/16 v0, 0x244

    new-array v5, v0, [I

    iget v4, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    move-object/from16 v0, p4

    move-object v1, v15

    move v2, v14

    move-object/from16 v16, v5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;III[I)I

    move-result v2

    aget-object v4, v11, v14

    iget-object v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequant:[[F

    aget-object v5, v0, v14

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object v3, v15

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequantizeCoeffs([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;[F)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_2
    iget v0, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    const/4 v1, 0x2

    if-ne v0, v13, :cond_3

    iget v0, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->modeExtension:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    if-eqz v0, :cond_4

    iget v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->channels:I

    if-ne v0, v1, :cond_4

    iget-object v0, v9, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    aget-object v0, v0, v12

    aget-object v0, v0, p6

    iget-object v2, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequant:[[F

    invoke-direct {v6, v7, v0, v11, v2}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->decodeMsStereo(Lorg/jcodec/codecs/mpa/MpaHeader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;[[F)V

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iget v2, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->channels:I

    const/16 v3, 0x240

    if-ge v0, v2, :cond_9

    iget-object v2, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequant:[[F

    aget-object v2, v2, v0

    iget-object v4, v9, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    aget-object v4, v4, v0

    aget-object v4, v4, p6

    invoke-direct {v6, v4, v2}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->antialias(Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[F)V

    invoke-direct {v6, v0, v4, v2}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctDecode(ILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[F)V

    const/16 v4, 0x12

    const/16 v5, 0x12

    :goto_5
    if-ge v5, v3, :cond_6

    const/4 v7, 0x1

    :goto_6
    if-ge v7, v4, :cond_5

    add-int v10, v5, v7

    aget v11, v2, v10

    neg-float v11, v11

    aput v11, v2, v10

    add-int/lit8 v7, v7, 0x2

    goto :goto_6

    :cond_5
    add-int/lit8 v5, v5, 0x24

    goto :goto_5

    :cond_6
    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_7
    if-ge v5, v4, :cond_8

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_8
    if-ge v10, v3, :cond_7

    iget-object v14, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->samples:[F

    add-int v15, v10, v5

    aget v15, v2, v15

    aput v15, v14, v11

    add-int/lit8 v10, v10, 0x12

    add-int/2addr v11, v13

    goto :goto_8

    :cond_7
    iget-object v10, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->filter:[Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    aget-object v10, v10, v0

    iget-object v11, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->samples:[F

    iget-object v14, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->tmpOut:[[S

    aget-object v14, v14, v0

    invoke-virtual {v10, v11, v14, v7}, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;->synthesize([F[SI)V

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v7, v7, 0x20

    goto :goto_7

    :cond_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_9
    if-ne v2, v1, :cond_a

    iget-object v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->tmpOut:[[S

    aget-object v1, v0, v12

    aget-object v0, v0, v13

    invoke-static {v8, v1, v0, v3}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->appendSamplesInterleave(Ljava/nio/ByteBuffer;[S[SI)V

    goto :goto_9

    :cond_a
    iget-object v0, v6, Lorg/jcodec/codecs/mpa/Mp3Decoder;->tmpOut:[[S

    aget-object v0, v0, v12

    invoke-static {v8, v0, v3}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->appendSamples(Ljava/nio/ByteBuffer;[SI)V

    :goto_9
    return-void
.end method

.method private decodeMsStereo(Lorg/jcodec/codecs/mpa/MpaHeader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;[[F)V
    .locals 5

    const/4 p1, 0x0

    const/4 p2, 0x0

    :goto_0
    const/16 p3, 0x240

    if-ge p2, p3, :cond_0

    aget-object p3, p4, p1

    aget v0, p3, p2

    const/4 v1, 0x1

    aget-object v1, p4, v1

    aget v2, v1, p2

    add-float v3, v0, v2

    const v4, 0x3f3504f3

    mul-float v3, v3, v4

    aput v3, p3, p2

    sub-float/2addr v0, v2

    mul-float v0, v0, v4

    aput v0, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private dequantLong([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;F[F)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, p2, :cond_2

    sget-object v3, Lorg/jcodec/codecs/mpa/MpaConst;->sfbLong:[[I

    iget v4, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    aget-object v3, v3, v4

    add-int/lit8 v4, v2, 0x1

    aget v3, v3, v4

    if-ne v1, v3, :cond_0

    move v2, v4

    :cond_0
    iget-object v3, p4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v3, v3, v2

    iget-boolean v4, p3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    if-eqz v4, :cond_1

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->pretab:[I

    aget v4, v4, v2

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    add-int/2addr v3, v4

    iget v4, p3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacScale:I

    shl-int/2addr v3, v4

    aget v4, p1, v1

    invoke-direct {p0, v4}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->pow43(I)F

    move-result v4

    mul-float v4, v4, p5

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->quantizerTab:[F

    aget v3, v5, v3

    mul-float v4, v4, v3

    aput v4, p6, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private dequantMixed([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;F[F)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x8

    if-ge v5, v7, :cond_2

    if-ge v6, v1, :cond_2

    :goto_1
    sget-object v7, Lorg/jcodec/codecs/mpa/MpaConst;->sfbLong:[[I

    iget v8, v0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    aget-object v7, v7, v8

    add-int/lit8 v8, v5, 0x1

    aget v7, v7, v8

    if-ge v6, v7, :cond_1

    if-ge v6, v1, :cond_1

    iget-object v7, v3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v7, v7, v5

    iget-boolean v8, v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    if-eqz v8, :cond_0

    sget-object v8, Lorg/jcodec/codecs/mpa/MpaConst;->pretab:[I

    aget v8, v8, v5

    goto :goto_2

    :cond_0
    const/4 v8, 0x0

    :goto_2
    add-int/2addr v7, v8

    iget v8, v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacScale:I

    shl-int/2addr v7, v8

    aget v8, p1, v6

    invoke-direct {v0, v8}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->pow43(I)F

    move-result v8

    mul-float v8, v8, p5

    sget-object v9, Lorg/jcodec/codecs/mpa/MpaConst;->quantizerTab:[F

    aget v7, v9, v7

    mul-float v8, v8, v7

    aput v8, p6, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    move v5, v8

    goto :goto_0

    :cond_2
    const/4 v5, 0x3

    const/4 v7, 0x3

    :goto_3
    const/16 v8, 0xc

    if-ge v7, v8, :cond_5

    if-ge v6, v1, :cond_5

    sget-object v8, Lorg/jcodec/codecs/mpa/MpaConst;->sfbShort:[[I

    iget v9, v0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    aget-object v8, v8, v9

    add-int/lit8 v9, v7, 0x1

    aget v8, v8, v9

    sget-object v10, Lorg/jcodec/codecs/mpa/MpaConst;->sfbShort:[[I

    iget v11, v0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    aget-object v10, v10, v11

    aget v10, v10, v7

    sub-int/2addr v8, v10

    move v10, v6

    const/4 v11, 0x0

    :goto_4
    if-ge v11, v5, :cond_4

    const/4 v12, 0x0

    :goto_5
    if-ge v12, v8, :cond_3

    if-ge v10, v1, :cond_3

    iget-object v13, v3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v13, v13, v11

    aget v13, v13, v7

    iget v14, v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacScale:I

    shl-int/2addr v13, v14

    iget-object v14, v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    aget v14, v14, v11

    shl-int/lit8 v14, v14, 0x2

    add-int/2addr v13, v14

    mul-int/lit8 v14, v12, 0x3

    add-int/2addr v14, v6

    add-int/2addr v14, v11

    aget v15, p1, v10

    invoke-direct {v0, v15}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->pow43(I)F

    move-result v15

    mul-float v15, v15, p5

    sget-object v16, Lorg/jcodec/codecs/mpa/MpaConst;->quantizerTab:[F

    aget v13, v16, v13

    mul-float v15, v15, v13

    aput v15, p6, v14

    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_4
    move v7, v9

    move v6, v10

    goto :goto_3

    :cond_5
    return-void
.end method

.method private dequantShort([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;F[F)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v1, :cond_2

    sget-object v6, Lorg/jcodec/codecs/mpa/MpaConst;->sfbShort:[[I

    iget v7, v0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    aget-object v6, v6, v7

    add-int/lit8 v7, v5, 0x1

    aget v6, v6, v7

    sget-object v8, Lorg/jcodec/codecs/mpa/MpaConst;->sfbShort:[[I

    iget v9, v0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    aget-object v8, v8, v9

    aget v8, v8, v5

    sub-int/2addr v6, v8

    move v9, v4

    const/4 v8, 0x0

    :goto_1
    const/4 v10, 0x3

    if-ge v8, v10, :cond_1

    const/4 v10, 0x0

    :goto_2
    if-ge v10, v6, :cond_0

    if-ge v9, v1, :cond_0

    move-object/from16 v11, p4

    iget-object v12, v11, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v12, v12, v8

    aget v12, v12, v5

    iget v13, v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacScale:I

    shl-int/2addr v12, v13

    iget-object v13, v2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    aget v13, v13, v8

    shl-int/lit8 v13, v13, 0x2

    add-int/2addr v12, v13

    mul-int/lit8 v13, v10, 0x3

    add-int/2addr v13, v4

    add-int/2addr v13, v8

    aget v14, p1, v9

    invoke-direct {v0, v14}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->pow43(I)F

    move-result v14

    mul-float v14, v14, p5

    sget-object v15, Lorg/jcodec/codecs/mpa/MpaConst;->quantizerTab:[F

    aget v12, v15, v12

    mul-float v14, v14, v12

    aput v14, p6, v13

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_0
    move-object/from16 v11, p4

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_1
    move-object/from16 v11, p4

    move v5, v7

    move v4, v9

    goto :goto_0

    :cond_2
    return-void
.end method

.method private dequantizeCoeffs([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;[F)V
    .locals 9

    iget v0, p3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->globalGain:I

    int-to-double v0, v0

    const-wide v2, 0x406a400000000000L    # 210.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x3fd0000000000000L    # 0.25

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v7, v0

    iget-boolean v0, p3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    if-eqz v0, :cond_1

    iget v0, p3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-boolean v0, p3, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-eqz v0, :cond_0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v8, p5

    invoke-direct/range {v2 .. v8}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequantMixed([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;F[F)V

    goto :goto_0

    :cond_0
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v8, p5

    invoke-direct/range {v2 .. v8}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequantShort([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;F[F)V

    goto :goto_0

    :cond_1
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v8, p5

    invoke-direct/range {v2 .. v8}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->dequantLong([IILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;F[F)V

    :goto_0
    return-void
.end method

.method private init(Lorg/jcodec/codecs/mpa/MpaHeader;)V
    .locals 7

    iget v0, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    iput v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->channels:I

    iget-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->filter:[Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    new-instance v4, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    const/4 v5, 0x0

    const v6, 0x46ff7800    # 32700.0f

    invoke-direct {v4, v5, v6}, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;-><init>(IF)V

    aput-object v4, v0, v5

    iget v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->channels:I

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->filter:[Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    new-instance v4, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;

    invoke-direct {v4, v2, v6}, Lorg/jcodec/codecs/mpa/ChannelSynthesizer;-><init>(IF)V

    aput-object v4, v0, v2

    :cond_1
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->prevBlk:[[F

    iget v0, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->sampleFreq:I

    iget v4, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    if-ne v4, v2, :cond_2

    goto :goto_1

    :cond_2
    iget p1, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    if-ne p1, v1, :cond_3

    const/4 v3, 0x6

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    add-int/2addr v0, v3

    iput v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->sfreq:I

    :goto_2
    if-ge v5, v1, :cond_4

    iget-object p1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->prevBlk:[[F

    aget-object p1, p1, v5

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([FF)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    iput-boolean v2, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->initialized:Z

    return-void

    :array_0
    .array-data 4
        0x2
        0x240
    .end array-data
.end method

.method private mdctDecode(ILorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[F)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x240

    if-ge v1, v2, :cond_5

    iget-boolean v2, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    const/16 v3, 0x24

    if-eqz v2, :cond_0

    iget-boolean v2, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-eqz v2, :cond_0

    if-ge v1, v3, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    :cond_0
    iget v2, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    :goto_1
    const/4 v4, 0x0

    :goto_2
    const/16 v5, 0x12

    if-ge v4, v5, :cond_1

    iget-object v5, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctIn:[F

    add-int v6, v4, v1

    aget v6, p3, v6

    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    iget-object v2, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctIn:[F

    iget-object v3, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctOut:[F

    invoke-static {v2, v3}, Lorg/jcodec/codecs/mpa/Mp3Mdct;->threeShort([F[F)V

    goto :goto_4

    :cond_2
    iget-object v4, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctIn:[F

    iget-object v6, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctOut:[F

    invoke-static {v4, v6}, Lorg/jcodec/codecs/mpa/Mp3Mdct;->oneLong([F[F)V

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_3

    iget-object v6, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctOut:[F

    aget v7, v6, v4

    sget-object v8, Lorg/jcodec/codecs/mpa/MpaConst;->win:[[F

    aget-object v8, v8, v2

    aget v8, v8, v4

    mul-float v7, v7, v8

    aput v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    :goto_4
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v5, :cond_4

    add-int v3, v2, v1

    iget-object v4, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->mdctOut:[F

    aget v6, v4, v2

    iget-object v7, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->prevBlk:[[F

    aget-object v7, v7, p1

    aget v8, v7, v3

    add-float/2addr v6, v8

    aput v6, p3, v3

    add-int/lit8 v6, v2, 0x12

    aget v4, v4, v6

    aput v4, v7, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x12

    goto :goto_0

    :cond_5
    return-void
.end method

.method private mergeScaleFac(Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;[Z)V
    .locals 4

    const/4 v0, 0x0

    aget-boolean v1, p3, v0

    const/4 v2, 0x6

    if-nez v1, :cond_0

    :goto_0
    if-ge v0, v2, :cond_0

    iget-object v1, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    iget-object v3, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v3, v3, v0

    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    aget-boolean v0, p3, v0

    const/16 v1, 0xb

    if-nez v0, :cond_1

    :goto_1
    if-ge v2, v1, :cond_1

    iget-object v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    iget-object v3, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v3, v3, v2

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    aget-boolean v0, p3, v0

    const/16 v2, 0x10

    if-nez v0, :cond_2

    :goto_2
    if-ge v1, v2, :cond_2

    iget-object v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    iget-object v3, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v3, v3, v1

    aput v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x3

    aget-boolean p3, p3, v0

    if-nez p3, :cond_3

    :goto_3
    const/16 p3, 0x15

    if-ge v2, p3, :cond_3

    iget-object p3, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    iget-object v0, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v0, v0, v2

    aput v0, p3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_3
    return-void
.end method

.method private pow43(I)F
    .locals 5

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    ushr-int/lit8 v0, p1, 0x1f

    shl-int/lit8 v0, v0, 0x1

    rsub-int/lit8 v0, v0, 0x1

    invoke-static {p1}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result p1

    sget-object v1, Lorg/jcodec/codecs/mpa/MpaConst;->power43Tab:[F

    array-length v1, v1

    if-ge p1, v1, :cond_1

    int-to-float v0, v0

    sget-object v1, Lorg/jcodec/codecs/mpa/MpaConst;->power43Tab:[F

    aget p1, v1, p1

    :goto_0
    mul-float v0, v0, p1

    return v0

    :cond_1
    int-to-float v0, v0

    int-to-double v1, p1

    const-wide v3, 0x3ff5555555555555L    # 1.3333333333333333

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float p1, v1

    goto :goto_0
.end method


# virtual methods
.method public decodeFrame(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/model/AudioBuffer;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lorg/jcodec/codecs/mpa/MpaHeader;->read_header(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpa/MpaHeader;

    move-result-object v7

    iget-boolean v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->initialized:Z

    if-nez v0, :cond_0

    invoke-direct {p0, v7}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->init(Lorg/jcodec/codecs/mpa/MpaHeader;)V

    :cond_0
    iget v0, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    const/4 v8, 0x1

    if-ne v0, v8, :cond_1

    iget v0, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->modeExtension:I

    and-int/2addr v0, v8

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_4

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    iget v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->channels:I

    invoke-static {v7, p1, v0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readSideInfo(Lorg/jcodec/codecs/mpa/MpaHeader;Ljava/nio/ByteBuffer;I)Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;

    move-result-object v9

    iget-object v0, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    iget v2, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->frameBytes:I

    invoke-static {p1, v2}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget v1, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->protectionBit:I

    if-nez v1, :cond_2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    :cond_2
    iget-object p1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    iget v1, v9, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->mainDataBegin:I

    sub-int/2addr v0, v1

    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    iget-object p1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p1

    const/4 v0, 0x2

    new-array v10, v0, [Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, v7

    move-object v2, p2

    move-object v3, v9

    move-object v4, p1

    move-object v5, v10

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->decodeGranule(Lorg/jcodec/codecs/mpa/MpaHeader;Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;Lorg/jcodec/common/io/BitReader;[Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;I)V

    iget v0, v7, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    if-ne v0, v8, :cond_3

    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, v7

    move-object v2, p2

    move-object v3, v9

    move-object v4, p1

    move-object v5, v10

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/mpa/Mp3Decoder;->decodeGranule(Lorg/jcodec/codecs/mpa/MpaHeader;Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;Lorg/jcodec/common/io/BitReader;[Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;I)V

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->terminate()V

    iget-object p1, p0, Lorg/jcodec/codecs/mpa/Mp3Decoder;->frameData:Ljava/nio/ByteBuffer;

    invoke-static {p1}, Lorg/jcodec/common/io/NIOUtils;->relocateLeftover(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance p1, Lorg/jcodec/common/model/AudioBuffer;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0, v8}, Lorg/jcodec/common/model/AudioBuffer;-><init>(Ljava/nio/ByteBuffer;Lorg/jcodec/common/AudioFormat;I)V

    return-object p1

    :cond_4
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Intensity stereo is not supported."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/AudioCodecMeta;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/mpa/MpaHeader;->read_header(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpa/MpaHeader;

    move-result-object p1

    new-instance v6, Lorg/jcodec/common/AudioFormat;

    sget-object v0, Lorg/jcodec/codecs/mpa/MpaConst;->frequencies:[[I

    iget v1, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    aget-object v0, v0, v1

    iget v1, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->sampleFreq:I

    aget v1, v0, v1

    const/16 v2, 0x10

    iget p1, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    const/4 v3, 0x2

    :goto_0
    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/jcodec/common/AudioFormat;-><init>(IIIZZ)V

    invoke-static {v6}, Lorg/jcodec/common/AudioCodecMeta;->fromAudioFormat(Lorg/jcodec/common/AudioFormat;)Lorg/jcodec/common/AudioCodecMeta;

    move-result-object p1

    return-object p1
.end method
