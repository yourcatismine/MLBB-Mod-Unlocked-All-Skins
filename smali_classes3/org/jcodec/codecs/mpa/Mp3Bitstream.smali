.class public Lorg/jcodec/codecs/mpa/Mp3Bitstream;
.super Ljava/lang/Object;
.source "Mp3Bitstream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;,
        Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;,
        Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static readBigVal(ILorg/jcodec/common/io/BitReader;)I
    .locals 3

    sget-object v0, Lorg/jcodec/codecs/mpa/MpaConst;->bigValVlc:[Lorg/jcodec/common/io/VLC;

    aget-object v0, v0, p0

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    ushr-int/lit8 v1, v0, 0x4

    and-int/lit8 v0, v0, 0xf

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaConst;->bigValEscBits:[I

    aget v2, v2, p0

    if-eqz v2, :cond_0

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaConst;->bigValMaxval:[I

    aget v2, v2, p0

    add-int/lit8 v2, v2, -0x1

    if-ne v2, v1, :cond_0

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaConst;->bigValEscBits:[I

    aget v2, v2, p0

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    add-int/2addr v1, v2

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    if-eqz v2, :cond_1

    neg-int v1, v1

    :cond_1
    sget-object v2, Lorg/jcodec/codecs/mpa/MpaConst;->bigValEscBits:[I

    aget v2, v2, p0

    if-eqz v2, :cond_2

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaConst;->bigValMaxval:[I

    aget v2, v2, p0

    add-int/lit8 v2, v2, -0x1

    if-ne v2, v0, :cond_2

    sget-object v2, Lorg/jcodec/codecs/mpa/MpaConst;->bigValEscBits:[I

    aget p0, v2, p0

    invoke-virtual {p1, p0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    add-int/2addr v0, p0

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p0

    if-eqz p0, :cond_3

    neg-int v0, v0

    :cond_3
    invoke-static {v1, v0}, Lorg/jcodec/common/Vector2Int;->pack16(II)I

    move-result p0

    return p0
.end method

.method static readCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;III[I)I
    .locals 9

    iget p2, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->part23Length:I

    add-int/2addr p3, p2

    const/16 p2, 0x8

    if-ne p4, p2, :cond_0

    const/16 p2, 0x48

    goto :goto_0

    :cond_0
    const/16 p2, 0x24

    :goto_0
    iget-boolean v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    const/16 v1, 0x240

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_2

    iget v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-eq v0, v2, :cond_1

    goto :goto_1

    :cond_1
    const/16 p4, 0x240

    goto :goto_2

    :cond_2
    :goto_1
    iget p2, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    iget v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region1Count:I

    add-int/2addr p2, v0

    add-int/2addr p2, v2

    sget-object v0, Lorg/jcodec/codecs/mpa/MpaConst;->sfbLong:[[I

    aget-object v0, v0, p4

    array-length v0, v0

    sub-int/2addr v0, v4

    invoke-static {p2, v3, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p2

    sget-object v0, Lorg/jcodec/codecs/mpa/MpaConst;->sfbLong:[[I

    aget-object v0, v0, p4

    iget v5, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    add-int/2addr v5, v4

    aget v0, v0, v5

    sget-object v5, Lorg/jcodec/codecs/mpa/MpaConst;->sfbLong:[[I

    aget-object p4, v5, p4

    aget p2, p4, p2

    move p4, p2

    move p2, v0

    :goto_2
    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_3
    iget v6, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->bigValues:I

    shl-int/2addr v6, v4

    if-ge v0, v6, :cond_7

    if-ge v0, p2, :cond_3

    iget-object v6, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    aget v6, v6, v3

    goto :goto_4

    :cond_3
    if-ge v0, p4, :cond_4

    iget-object v6, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    aget v6, v6, v4

    goto :goto_4

    :cond_4
    iget-object v6, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    aget v6, v6, v2

    :goto_4
    if-eqz v6, :cond_6

    const/4 v7, 0x4

    if-eq v6, v7, :cond_6

    const/16 v7, 0xe

    if-ne v6, v7, :cond_5

    goto :goto_5

    :cond_5
    invoke-static {v6, p0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readBigVal(ILorg/jcodec/common/io/BitReader;)I

    move-result v6

    add-int/lit8 v7, v5, 0x1

    invoke-static {v6}, Lorg/jcodec/common/Vector2Int;->el16_0(I)I

    move-result v8

    aput v8, p5, v5

    add-int/lit8 v5, v7, 0x1

    invoke-static {v6}, Lorg/jcodec/common/Vector2Int;->el16_1(I)I

    move-result v6

    aput v6, p5, v7

    goto :goto_6

    :cond_6
    :goto_5
    add-int/lit8 v6, v5, 0x1

    aput v3, p5, v5

    add-int/lit8 v5, v6, 0x1

    aput v3, p5, v6

    :goto_6
    add-int/lit8 v0, v0, 0x2

    goto :goto_3

    :cond_7
    :goto_7
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->position()I

    move-result p2

    if-ge p2, p3, :cond_8

    if-ge v5, v1, :cond_8

    iget p2, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->count1tableSelect:I

    invoke-static {p2, p0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readCount1(ILorg/jcodec/common/io/BitReader;)I

    move-result p2

    add-int/lit8 p4, v5, 0x1

    invoke-static {p2}, Lorg/jcodec/common/Vector4Int;->el8_0(I)I

    move-result v0

    aput v0, p5, v5

    add-int/lit8 v0, p4, 0x1

    invoke-static {p2}, Lorg/jcodec/common/Vector4Int;->el8_1(I)I

    move-result v2

    aput v2, p5, p4

    add-int/lit8 p4, v0, 0x1

    invoke-static {p2}, Lorg/jcodec/common/Vector4Int;->el8_2(I)I

    move-result v2

    aput v2, p5, v0

    add-int/lit8 v5, p4, 0x1

    invoke-static {p2}, Lorg/jcodec/common/Vector4Int;->el8_3(I)I

    move-result p2

    aput p2, p5, p4

    goto :goto_7

    :cond_8
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->position()I

    move-result p1

    if-ge p1, p3, :cond_9

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->position()I

    move-result p1

    sub-int/2addr p3, p1

    invoke-virtual {p0, p3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_9
    invoke-static {v5, v3, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p0

    return p0
.end method

.method static readCount1(ILorg/jcodec/common/io/BitReader;)I
    .locals 4

    if-nez p0, :cond_0

    sget-object p0, Lorg/jcodec/codecs/mpa/MpaConst;->cnt1A:Lorg/jcodec/common/io/VLC;

    goto :goto_0

    :cond_0
    sget-object p0, Lorg/jcodec/codecs/mpa/MpaConst;->cnt1B:Lorg/jcodec/common/io/VLC;

    :goto_0
    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result p0

    shr-int/lit8 v0, p0, 0x3

    and-int/lit8 v0, v0, 0x1

    shr-int/lit8 v1, p0, 0x2

    and-int/lit8 v1, v1, 0x1

    shr-int/lit8 v2, p0, 0x1

    and-int/lit8 v2, v2, 0x1

    and-int/lit8 p0, p0, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    if-eqz v3, :cond_1

    neg-int v0, v0

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    if-eqz v3, :cond_2

    neg-int v1, v1

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    if-eqz v3, :cond_3

    neg-int v2, v2

    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p1

    if-eqz p1, :cond_4

    neg-int p0, p0

    :cond_4
    invoke-static {v0, v1, v2, p0}, Lorg/jcodec/common/Vector4Int;->pack8(IIII)I

    move-result p0

    return p0
.end method

.method private static readLSFScaleData(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/MpaHeader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;I)[I
    .locals 10

    const/16 v0, 0x36

    new-array v0, v0, [I

    const/4 v1, 0x4

    new-array v2, v1, [I

    iget v3, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    iget v4, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x2

    if-ne v4, v7, :cond_1

    iget-boolean v4, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-eqz v4, :cond_0

    const/4 v4, 0x2

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    iget v8, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->modeExtension:I

    const/4 v9, 0x3

    if-eq v8, v5, :cond_2

    iget p1, p1, Lorg/jcodec/codecs/mpa/MpaHeader;->modeExtension:I

    if-ne p1, v9, :cond_3

    :cond_2
    if-ne p3, v5, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    const/4 p3, 0x5

    if-nez p1, :cond_7

    const/16 p1, 0x190

    if-ge v3, p1, :cond_5

    ushr-int/lit8 p1, v3, 0x4

    div-int/lit8 v8, p1, 0x5

    aput v8, v2, v6

    rem-int/2addr p1, p3

    aput p1, v2, v5

    and-int/lit8 p1, v3, 0xf

    ushr-int/2addr p1, v7

    aput p1, v2, v7

    and-int/lit8 p1, v3, 0x3

    aput p1, v2, v9

    iput-boolean v6, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    :cond_4
    const/4 v5, 0x0

    goto/16 :goto_2

    :cond_5
    const/16 v8, 0x1f4

    if-ge v3, v8, :cond_6

    sub-int/2addr v3, p1

    ushr-int/lit8 p1, v3, 0x2

    div-int/lit8 v8, p1, 0x5

    aput v8, v2, v6

    rem-int/2addr p1, p3

    aput p1, v2, v5

    and-int/lit8 p1, v3, 0x3

    aput p1, v2, v7

    aput v6, v2, v9

    iput-boolean v6, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    goto :goto_2

    :cond_6
    const/16 p1, 0x200

    if-ge v3, p1, :cond_4

    sub-int/2addr v3, v8

    div-int/lit8 p1, v3, 0x3

    aput p1, v2, v6

    rem-int/2addr v3, v9

    aput v3, v2, v5

    aput v6, v2, v7

    aput v6, v2, v9

    iput-boolean v5, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    const/4 v5, 0x2

    goto :goto_2

    :cond_7
    ushr-int/lit8 p1, v3, 0x1

    const/16 v3, 0xb4

    if-ge p1, v3, :cond_8

    div-int/lit8 p3, p1, 0x24

    aput p3, v2, v6

    rem-int/lit8 p1, p1, 0x24

    div-int/lit8 p3, p1, 0x6

    aput p3, v2, v5

    rem-int/lit8 p1, p1, 0x6

    aput p1, v2, v7

    aput v6, v2, v9

    iput-boolean v6, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    const/4 v5, 0x3

    goto :goto_2

    :cond_8
    const/16 v8, 0xf4

    if-ge p1, v8, :cond_9

    sub-int/2addr p1, v3

    and-int/lit8 p3, p1, 0x3f

    ushr-int/2addr p3, v1

    aput p3, v2, v6

    and-int/lit8 p3, p1, 0xf

    ushr-int/2addr p3, v7

    aput p3, v2, v5

    and-int/2addr p1, v9

    aput p1, v2, v7

    aput v6, v2, v9

    iput-boolean v6, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    const/4 v5, 0x4

    goto :goto_2

    :cond_9
    const/16 v3, 0xff

    if-ge p1, v3, :cond_4

    sub-int/2addr p1, v8

    div-int/lit8 v3, p1, 0x3

    aput v3, v2, v6

    rem-int/2addr p1, v9

    aput p1, v2, v5

    aput v6, v2, v7

    aput v6, v2, v9

    iput-boolean v6, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    const/4 v5, 0x5

    :goto_2
    const/4 p1, 0x0

    const/4 p2, 0x0

    :goto_3
    if-ge p1, v1, :cond_c

    const/4 p3, 0x0

    :goto_4
    sget-object v3, Lorg/jcodec/codecs/mpa/MpaConst;->numberOfScaleFactors:[[[I

    aget-object v3, v3, v5

    aget-object v3, v3, v4

    aget v3, v3, p1

    if-ge p3, v3, :cond_b

    aget v3, v2, p1

    if-nez v3, :cond_a

    const/4 v3, 0x0

    goto :goto_5

    :cond_a
    invoke-virtual {p0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    :goto_5
    aput v3, v0, p2

    add-int/lit8 p3, p3, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_c
    return-object v0
.end method

.method static readLSFScaleFactors(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/MpaHeader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;I)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;
    .locals 6

    new-instance v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;-><init>()V

    invoke-static {p0, p1, p2, p3}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readLSFScaleData(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/MpaHeader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;I)[I

    move-result-object p0

    iget-boolean p1, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    const/4 p3, 0x0

    if-eqz p1, :cond_6

    iget p1, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_6

    iget-boolean p1, p2, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    const/16 p2, 0xc

    const/4 v1, 0x3

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge p1, v3, :cond_0

    iget-object v3, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v4, p0, v2

    aput v4, v3, p1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x3

    :goto_1
    if-ge p1, p2, :cond_2

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v1, :cond_1

    iget-object v4, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v4, v4, v3

    aget v5, p0, v2

    aput v5, v4, p1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_3
    if-ge p0, v1, :cond_8

    iget-object p1, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object p1, p1, p0

    aput p3, p1, p2

    add-int/lit8 p0, p0, 0x1

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    const/4 v2, 0x0

    :goto_4
    if-ge p1, p2, :cond_5

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_4

    iget-object v4, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v4, v4, v3

    aget v5, p0, v2

    aput v5, v4, p1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_5
    const/4 p0, 0x0

    :goto_6
    if-ge p0, v1, :cond_8

    iget-object p1, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object p1, p1, p0

    aput p3, p1, p2

    add-int/lit8 p0, p0, 0x1

    goto :goto_6

    :cond_6
    const/4 p1, 0x0

    const/4 p2, 0x0

    :goto_7
    const/16 v1, 0x15

    if-ge p1, v1, :cond_7

    iget-object v1, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aget v2, p0, p2

    aput v2, v1, p1

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_7
    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aput p3, p0, v1

    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    const/16 p1, 0x16

    aput p3, p0, p1

    :cond_8
    return-object v0
.end method

.method private static readScaleFacMixed(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;
    .locals 8

    new-instance v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    iget-object v3, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    aget-object v4, v4, v1

    iget v5, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget v4, v4, v5

    invoke-virtual {p0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    const/4 v3, 0x3

    :goto_1
    const/4 v4, 0x6

    if-ge v3, v4, :cond_2

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v2, :cond_1

    iget-object v5, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v5, v5, v4

    sget-object v6, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    aget-object v6, v6, v1

    iget v7, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget v6, v6, v7

    invoke-virtual {p0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    aput v6, v5, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    :goto_3
    const/16 v3, 0xc

    if-ge v4, v3, :cond_4

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_3

    iget-object v5, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v5, v5, v3

    sget-object v6, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    const/4 v7, 0x1

    aget-object v6, v6, v7

    iget v7, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget v6, v6, v7

    invoke-virtual {p0, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    aput v6, v5, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_4
    const/4 p0, 0x0

    :goto_5
    if-ge p0, v2, :cond_5

    iget-object p1, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object p1, p1, p0

    aput v1, p1, v3

    add-int/lit8 p0, p0, 0x1

    goto :goto_5

    :cond_5
    return-object v0
.end method

.method private static readScaleFacNonSwitch(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[Z)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;
    .locals 8

    new-instance v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;-><init>()V

    sget-object v1, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget v3, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget v1, v1, v3

    sget-object v3, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    const/4 v4, 0x1

    aget-object v3, v3, v4

    iget p1, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget p1, v3, p1

    aget-boolean v3, p2, v2

    const/4 v5, 0x6

    if-eqz v3, :cond_0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v5, :cond_0

    iget-object v6, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v7

    aput v7, v6, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    aget-boolean v3, p2, v4

    const/16 v4, 0xb

    if-eqz v3, :cond_1

    :goto_1
    if-ge v5, v4, :cond_1

    iget-object v3, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    aput v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    aget-boolean v1, p2, v1

    const/16 v3, 0x10

    if-eqz v1, :cond_2

    :goto_2
    if-ge v4, v3, :cond_2

    iget-object v1, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x3

    aget-boolean p2, p2, v1

    const/16 v1, 0x15

    if-eqz p2, :cond_3

    :goto_3
    if-ge v3, v1, :cond_3

    iget-object p2, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    aput v4, p2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    aput v2, p0, v1

    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->large:[I

    const/16 p1, 0x16

    aput v2, p0, p1

    return-object v0
.end method

.method private static readScaleFacShort(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;
    .locals 9

    new-instance v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;-><init>()V

    sget-object v1, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget v3, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget v1, v1, v3

    sget-object v3, Lorg/jcodec/codecs/mpa/MpaConst;->scaleFactorLen:[[I

    const/4 v4, 0x1

    aget-object v3, v3, v4

    iget p1, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    aget p1, v3, p1

    const/4 v3, 0x0

    :goto_0
    const/4 v5, 0x3

    const/4 v6, 0x6

    if-ge v3, v6, :cond_1

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_0

    iget-object v7, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v7, v7, v6

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v8

    aput v8, v7, v3

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_2
    const/16 v1, 0xc

    if-ge v6, v1, :cond_3

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v5, :cond_2

    iget-object v3, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object v3, v3, v1

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v7

    aput v7, v3, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object p0, p0, v2

    aput v2, p0, v1

    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    aget-object p0, p0, v4

    aput v2, p0, v1

    iget-object p0, v0, Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;->small:[[I

    const/4 p1, 0x2

    aget-object p0, p0, p1

    aput v2, p0, v1

    return-object v0
.end method

.method static readScaleFactors(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[Z)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;
    .locals 2

    iget-boolean v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    if-eqz v0, :cond_1

    iget v0, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-boolean p2, p1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-eqz p2, :cond_0

    invoke-static {p0, p1}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readScaleFacMixed(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0, p1}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readScaleFacShort(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {p0, p1, p2}, Lorg/jcodec/codecs/mpa/Mp3Bitstream;->readScaleFacNonSwitch(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;[Z)Lorg/jcodec/codecs/mpa/Mp3Bitstream$ScaleFactors;

    move-result-object p0

    return-object p0
.end method

.method static readSideInfo(Lorg/jcodec/codecs/mpa/MpaHeader;Ljava/nio/ByteBuffer;I)Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;
    .locals 17

    move/from16 v0, p2

    new-instance v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;

    invoke-direct {v1}, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;-><init>()V

    invoke-static/range {p1 .. p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v2

    move-object/from16 v3, p0

    iget v3, v3, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    const/16 v6, 0xc

    const/4 v7, 0x4

    const/16 v8, 0x9

    const/16 v9, 0x8

    const/4 v10, 0x3

    const/4 v11, 0x5

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-ne v3, v14, :cond_d

    invoke-virtual {v2, v8}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->mainDataBegin:I

    if-ne v0, v14, :cond_0

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->privateBits:I

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->privateBits:I

    :goto_0
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v0, :cond_5

    iget-object v15, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->scfsi:[[Z

    aget-object v15, v15, v3

    invoke-virtual {v2}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v16

    if-nez v16, :cond_1

    const/16 v16, 0x1

    goto :goto_2

    :cond_1
    const/16 v16, 0x0

    :goto_2
    aput-boolean v16, v15, v13

    iget-object v15, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->scfsi:[[Z

    aget-object v15, v15, v3

    invoke-virtual {v2}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v16

    if-nez v16, :cond_2

    const/16 v16, 0x1

    goto :goto_3

    :cond_2
    const/16 v16, 0x0

    :goto_3
    aput-boolean v16, v15, v14

    iget-object v15, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->scfsi:[[Z

    aget-object v15, v15, v3

    invoke-virtual {v2}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v16

    if-nez v16, :cond_3

    const/16 v16, 0x1

    goto :goto_4

    :cond_3
    const/16 v16, 0x0

    :goto_4
    aput-boolean v16, v15, v12

    iget-object v15, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->scfsi:[[Z

    aget-object v15, v15, v3

    invoke-virtual {v2}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v16

    if-nez v16, :cond_4

    const/16 v16, 0x1

    goto :goto_5

    :cond_4
    const/16 v16, 0x0

    :goto_5
    aput-boolean v16, v15, v10

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    :goto_6
    if-ge v3, v12, :cond_14

    const/4 v15, 0x0

    :goto_7
    if-ge v15, v0, :cond_c

    iget-object v4, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    aget-object v4, v4, v15

    aget-object v4, v4, v3

    invoke-virtual {v2, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->part23Length:I

    invoke-virtual {v2, v8}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->bigValues:I

    invoke-virtual {v2, v9}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->globalGain:I

    invoke-virtual {v2, v7}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    if-eqz v5, :cond_6

    const/4 v5, 0x1

    goto :goto_8

    :cond_6
    const/4 v5, 0x0

    :goto_8
    iput-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    iget-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    if-eqz v5, :cond_a

    invoke-virtual {v2, v12}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    if-eqz v5, :cond_7

    const/4 v5, 0x1

    goto :goto_9

    :cond_7
    const/4 v5, 0x0

    :goto_9
    iput-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v13

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v14

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v13

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v14

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v12

    iget v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-nez v5, :cond_8

    const/4 v5, 0x0

    return-object v5

    :cond_8
    iget v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-ne v5, v12, :cond_9

    iget-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-nez v5, :cond_9

    iput v9, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    goto :goto_a

    :cond_9
    const/4 v5, 0x7

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    :goto_a
    iget v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    rsub-int/lit8 v5, v5, 0x14

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region1Count:I

    goto :goto_b

    :cond_a
    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v13

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v14

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v12

    invoke-virtual {v2, v7}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region1Count:I

    iput v13, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    :goto_b
    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    if-eqz v5, :cond_b

    const/4 v5, 0x1

    goto :goto_c

    :cond_b
    const/4 v5, 0x0

    :goto_c
    iput-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->preflag:Z

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacScale:I

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->count1tableSelect:I

    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_7

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_6

    :cond_d
    invoke-virtual {v2, v9}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->mainDataBegin:I

    if-ne v0, v14, :cond_e

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->privateBits:I

    goto :goto_d

    :cond_e
    invoke-virtual {v2, v12}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    iput v3, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->privateBits:I

    :goto_d
    const/4 v3, 0x0

    :goto_e
    if-ge v3, v0, :cond_14

    iget-object v4, v1, Lorg/jcodec/codecs/mpa/Mp3Bitstream$MP3SideInfo;->granule:[[Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;

    aget-object v4, v4, v3

    aget-object v4, v4, v13

    invoke-virtual {v2, v6}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->part23Length:I

    invoke-virtual {v2, v8}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->bigValues:I

    invoke-virtual {v2, v9}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->globalGain:I

    invoke-virtual {v2, v8}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacCompress:I

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    if-eqz v5, :cond_f

    const/4 v5, 0x1

    goto :goto_f

    :cond_f
    const/4 v5, 0x0

    :goto_f
    iput-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    iget-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->windowSwitchingFlag:Z

    if-eqz v5, :cond_13

    invoke-virtual {v2, v12}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    if-eqz v5, :cond_10

    const/4 v5, 0x1

    goto :goto_10

    :cond_10
    const/4 v5, 0x0

    :goto_10
    iput-boolean v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v15

    aput v15, v5, v13

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v15

    aput v15, v5, v14

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v15

    aput v15, v5, v13

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v15

    aput v15, v5, v14

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->subblockGain:[I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v15

    aput v15, v5, v12

    iget v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-nez v5, :cond_11

    const/4 v5, 0x0

    return-object v5

    :cond_11
    const/4 v5, 0x0

    iget v15, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    if-ne v15, v12, :cond_12

    iget-boolean v15, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->mixedBlockFlag:Z

    if-nez v15, :cond_12

    iput v9, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    const/4 v15, 0x7

    goto :goto_11

    :cond_12
    const/4 v15, 0x7

    iput v15, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    iget v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    rsub-int/lit8 v5, v5, 0x14

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region1Count:I

    goto :goto_11

    :cond_13
    const/4 v15, 0x7

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v13

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v14

    iget-object v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->tableSelect:[I

    invoke-virtual {v2, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v16

    aput v16, v5, v12

    invoke-virtual {v2, v7}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region0Count:I

    invoke-virtual {v2, v10}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->region1Count:I

    iput v13, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->blockType:I

    :goto_11
    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->scalefacScale:I

    invoke-virtual {v2, v14}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v5

    iput v5, v4, Lorg/jcodec/codecs/mpa/Mp3Bitstream$Granule;->count1tableSelect:I

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_e

    :cond_14
    invoke-virtual {v2}, Lorg/jcodec/common/io/BitReader;->terminate()V

    return-object v1
.end method
