.class public Lorg/jcodec/codecs/prores/ProresDecoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "ProresDecoder.java"


# static fields
.field static final mask:[I

.field static final table:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x100

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/prores/ProresDecoder;->table:[I

    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lorg/jcodec/codecs/prores/ProresDecoder;->mask:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x8
        0x7
        0x6
        0x6
        0x5
        0x5
        0x5
        0x5
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x4
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        -0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    return-void
.end method

.method static final bitstream(Ljava/nio/ByteBuffer;I)Lorg/jcodec/common/io/BitReader;
    .locals 0

    invoke-static {p0, p1}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p0

    return-object p0
.end method

.method static final clip(III)I
    .locals 0

    if-ge p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    if-le p0, p2, :cond_1

    move p0, p2

    :cond_1
    :goto_0
    return p0
.end method

.method public static createProresDecoder(I)Lorg/jcodec/codecs/prores/ProresDecoder;
    .locals 1

    const/4 v0, 0x2

    if-ne v0, p0, :cond_0

    new-instance p0, Lorg/jcodec/codecs/prores/ProresToThumb4x4;

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresToThumb4x4;-><init>()V

    return-object p0

    :cond_0
    const/4 v0, 0x4

    if-ne v0, p0, :cond_1

    new-instance p0, Lorg/jcodec/codecs/prores/ProresToThumb2x2;

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresToThumb2x2;-><init>()V

    return-object p0

    :cond_1
    const/16 v0, 0x8

    if-ne v0, p0, :cond_2

    new-instance p0, Lorg/jcodec/codecs/prores/ProresToThumb;

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresToThumb;-><init>()V

    return-object p0

    :cond_2
    new-instance p0, Lorg/jcodec/codecs/prores/ProresDecoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;-><init>()V

    return-object p0
.end method

.method private decodeSlice(Ljava/nio/ByteBuffer;[I[I[IIIIS[[B[[BIII)V
    .locals 20

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move/from16 v2, p12

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v3, v3, 0x3

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0xe0

    const/4 v6, 0x1

    invoke-static {v4, v6, v5}, Lorg/jcodec/codecs/prores/ProresDecoder;->clip(III)I

    move-result v4

    const/16 v5, 0x80

    const/4 v7, 0x2

    if-le v4, v5, :cond_0

    add-int/lit8 v4, v4, -0x60

    shl-int/2addr v4, v7

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v8

    const/4 v9, 0x7

    if-le v3, v9, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    goto :goto_0

    :cond_1
    sub-int v9, p8, v8

    sub-int/2addr v9, v5

    sub-int v3, v9, v3

    :goto_0
    shl-int/lit8 v9, p5, 0x8

    new-array v9, v9, [I

    invoke-static {v0, v5}, Lorg/jcodec/codecs/prores/ProresDecoder;->bitstream(Ljava/nio/ByteBuffer;I)Lorg/jcodec/common/io/BitReader;

    move-result-object v11

    shl-int/lit8 v12, p5, 0x2

    move-object/from16 v5, p2

    invoke-static {v5, v4}, Lorg/jcodec/codecs/prores/ProresDecoder;->scaleMat([II)[I

    move-result-object v14

    const/16 v18, 0x0

    move-object/from16 v10, p0

    move-object v13, v9

    move-object/from16 v15, p4

    move/from16 v16, p6

    move/from16 v17, p7

    invoke-virtual/range {v10 .. v18}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V

    shl-int v5, p5, p13

    shr-int/2addr v5, v6

    shl-int/lit8 v15, v5, 0x6

    new-array v14, v15, [I

    invoke-static {v0, v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->bitstream(Ljava/nio/ByteBuffer;I)Lorg/jcodec/common/io/BitReader;

    move-result-object v11

    invoke-static {v1, v4}, Lorg/jcodec/codecs/prores/ProresDecoder;->scaleMat([II)[I

    move-result-object v8

    const/16 v18, 0x1

    move v12, v5

    move-object v13, v14

    move-object/from16 v19, v14

    move-object v14, v8

    move v8, v15

    move-object/from16 v15, p4

    invoke-virtual/range {v10 .. v18}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V

    new-array v8, v8, [I

    invoke-static {v0, v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->bitstream(Ljava/nio/ByteBuffer;I)Lorg/jcodec/common/io/BitReader;

    move-result-object v11

    invoke-static {v1, v4}, Lorg/jcodec/codecs/prores/ProresDecoder;->scaleMat([II)[I

    move-result-object v14

    const/16 v18, 0x2

    move-object v13, v8

    invoke-virtual/range {v10 .. v18}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V

    const/4 v0, 0x0

    if-nez v2, :cond_2

    const/4 v10, 0x0

    goto :goto_1

    :cond_2
    const/4 v10, 0x1

    :goto_1
    if-ne v2, v7, :cond_3

    const/4 v11, 0x1

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    :goto_2
    move-object/from16 v0, p0

    move-object/from16 v1, p9

    move-object/from16 v2, p10

    move/from16 v3, p11

    move/from16 v4, p6

    move/from16 v5, p7

    move-object v6, v9

    move-object/from16 v7, v19

    move v9, v10

    move v10, v11

    move/from16 v11, p13

    move/from16 v12, p5

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/prores/ProresDecoder;->putSlice([[B[[BIII[I[I[IIIII)V

    return-void
.end method

.method public static final golumbSign(I)I
    .locals 0

    and-int/lit8 p0, p0, 0x1

    neg-int p0, p0

    return p0
.end method

.method public static final golumbToSigned(I)I
    .locals 1

    shr-int/lit8 v0, p0, 0x1

    invoke-static {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;->golumbSign(I)I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method static final hasQMatChroma(I)Z
    .locals 1

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static final hasQMatLuma(I)Z
    .locals 0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final nZeros(I)I
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/prores/ProresDecoder;->table:[I

    and-int/lit16 v1, p0, 0xff

    aget v1, v0, v1

    shr-int/lit8 p0, p0, 0x8

    aget p0, v0, p0

    sget-object v0, Lorg/jcodec/codecs/prores/ProresDecoder;->mask:[I

    aget v0, v0, p0

    and-int/2addr v0, v1

    add-int/2addr p0, v0

    return p0
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 2

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    const/16 v1, 0x69

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    const/16 v1, 0x63

    if-ne v0, v1, :cond_0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    const/16 v1, 0x70

    if-ne v0, v1, :cond_0

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    const/16 v0, 0x66

    if-ne p0, v0, :cond_0

    const/16 p0, 0x64

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private putBlock([B[BII[IIII)V
    .locals 12

    const/4 v0, 0x0

    move v2, p3

    move/from16 v3, p6

    const/4 v1, 0x0

    :goto_0
    const/16 v4, 0xff

    const/4 v5, 0x1

    const/16 v6, 0x8

    if-ge v1, v6, :cond_1

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_0

    add-int v8, v7, v3

    aget v8, p5, v8

    add-int/lit8 v8, v8, 0x2

    shr-int/lit8 v8, v8, 0x2

    invoke-static {v8, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    add-int v9, v7, v2

    add-int/lit8 v8, v8, -0x80

    int-to-byte v8, v8

    aput-byte v8, p1, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    add-int v2, v2, p4

    add-int/lit8 v3, v3, 0x8

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_3

    move v1, p3

    move/from16 v2, p6

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v6, :cond_3

    const/4 v7, 0x0

    :goto_3
    if-ge v7, v6, :cond_2

    add-int v8, v7, v2

    aget v9, p5, v8

    const/4 v10, 0x4

    const/16 v11, 0x3fb

    invoke-static {v9, v10, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v9

    aget v8, p5, v8

    add-int/lit8 v8, v8, 0x2

    shr-int/lit8 v8, v8, 0x2

    invoke-static {v8, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v8

    add-int v10, v7, v1

    shl-int/lit8 v8, v8, 0x2

    sub-int/2addr v9, v8

    int-to-byte v8, v9

    aput-byte v8, p2, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    add-int v1, v1, p4

    add-int/lit8 v2, v2, 0x8

    goto :goto_2

    :cond_3
    return-void
.end method

.method private putChroma([B[BIIII[IIII)V
    .locals 13

    shl-int/lit8 v0, p5, 0x3

    shl-int/lit8 v1, p6, 0x4

    mul-int v1, v1, p4

    add-int/2addr v0, v1

    add-int v0, p3, v0

    const/4 v1, 0x0

    move/from16 v11, p8

    move v9, v0

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v11, :cond_0

    shl-int/lit8 v12, v10, 0x7

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, v9

    move/from16 v4, p4

    move-object/from16 v5, p7

    move v6, v12

    move/from16 v7, p9

    move/from16 v8, p10

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->putBlock([B[BII[IIII)V

    mul-int/lit8 v0, p4, 0x8

    add-int v3, v9, v0

    add-int/lit8 v6, v12, 0x40

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->putBlock([B[BII[IIII)V

    add-int/lit8 v9, v9, 0x8

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private putLuma([B[BIIII[IIII)V
    .locals 14

    shl-int/lit8 v0, p5, 0x4

    shl-int/lit8 v1, p6, 0x4

    mul-int v1, v1, p4

    add-int/2addr v0, v1

    add-int v0, p3, v0

    const/4 v1, 0x0

    move/from16 v11, p8

    move v9, v0

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v11, :cond_0

    shl-int/lit8 v12, v10, 0x8

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move v3, v9

    move/from16 v4, p4

    move-object/from16 v5, p7

    move v6, v12

    move/from16 v7, p9

    move/from16 v8, p10

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->putBlock([B[BII[IIII)V

    add-int/lit8 v3, v9, 0x8

    add-int/lit8 v6, v12, 0x40

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->putBlock([B[BII[IIII)V

    mul-int/lit8 v0, p4, 0x8

    add-int v13, v9, v0

    add-int/lit16 v6, v12, 0x80

    move-object v0, p0

    move v3, v13

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->putBlock([B[BII[IIII)V

    add-int/lit8 v3, v13, 0x8

    add-int/lit16 v6, v12, 0xc0

    invoke-direct/range {v0 .. v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->putBlock([B[BII[IIII)V

    add-int/lit8 v9, v9, 0x10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static final qScale([III)I
    .locals 0

    aget p0, p0, p1

    mul-int p2, p2, p0

    shr-int/lit8 p0, p2, 0x2

    return p0
.end method

.method protected static final readACCoeffs(Lorg/jcodec/common/io/BitReader;[I[II[III)V
    .locals 9

    add-int/lit8 v0, p3, -0x1

    invoke-static {p3}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result p3

    const/16 v1, 0x40

    shl-int/2addr v1, p3

    const/4 v2, 0x4

    const/4 v3, 0x2

    move v4, v0

    :goto_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->remaining()I

    move-result v5

    const/16 v6, 0x20

    if-gt v5, v6, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->checkAllBits()I

    move-result v5

    if-eqz v5, :cond_3

    :cond_0
    sget-object v5, Lorg/jcodec/codecs/prores/ProresConsts;->runCodebooks:[Lorg/jcodec/codecs/prores/Codebook;

    const/16 v6, 0xf

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    aget-object v2, v5, v2

    invoke-static {p0, v2}, Lorg/jcodec/codecs/prores/ProresDecoder;->readCodeword(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/prores/Codebook;)I

    move-result v2

    if-ltz v2, :cond_5

    sub-int v5, v1, v4

    add-int/lit8 v5, v5, -0x1

    if-lt v2, v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v2, 0x1

    add-int/2addr v4, v5

    sget-object v5, Lorg/jcodec/codecs/prores/ProresConsts;->levCodebooks:[Lorg/jcodec/codecs/prores/Codebook;

    const/16 v6, 0x9

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    aget-object v3, v5, v3

    invoke-static {p0, v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->readCodeword(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/prores/Codebook;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    if-ltz v3, :cond_5

    const v5, 0xffff

    if-le v3, v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v5

    neg-int v5, v5

    shr-int v6, v4, p3

    if-lt v6, p5, :cond_4

    :cond_3
    return-void

    :cond_4
    and-int v7, v4, v0

    shl-int/2addr v7, p6

    aget v8, p4, v6

    add-int/2addr v7, v8

    invoke-static {v3, v5}, Lorg/jcodec/common/tools/MathUtil;->toSigned(II)I

    move-result v5

    invoke-static {p1, v6, v5}, Lorg/jcodec/codecs/prores/ProresDecoder;->qScale([III)I

    move-result v5

    aput v5, p2, v7

    goto :goto_0

    :cond_5
    :goto_1
    return-void
.end method

.method public static final readCodeword(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/prores/Codebook;)I
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->check16Bits()I

    move-result v0

    invoke-static {v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->nZeros(I)I

    move-result v0

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skipFast(I)I

    iget v1, p1, Lorg/jcodec/codecs/prores/Codebook;->switchBits:I

    if-le v0, v1, :cond_1

    iget v1, p1, Lorg/jcodec/codecs/prores/Codebook;->golombBits:I

    add-int/2addr v1, v0

    const/16 v0, 0x10

    if-le v1, v0, :cond_0

    const-string v0, "Broken prores slice"

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    shl-int/2addr v0, v1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readFast16(I)I

    move-result p0

    or-int/2addr p0, v0

    iget p1, p1, Lorg/jcodec/codecs/prores/Codebook;->golombOffset:I

    sub-int/2addr p0, p1

    return p0

    :cond_1
    iget v1, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    if-lez v1, :cond_2

    iget v1, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    shl-int/2addr v0, v1

    iget p1, p1, Lorg/jcodec/codecs/prores/Codebook;->riceOrder:I

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readFast16(I)I

    move-result p0

    or-int/2addr p0, v0

    return p0

    :cond_2
    return v0
.end method

.method public static final readDCCoeffs(Lorg/jcodec/common/io/BitReader;[I[III)V
    .locals 9

    sget-object v0, Lorg/jcodec/codecs/prores/ProresConsts;->firstDCCodebook:Lorg/jcodec/codecs/prores/Codebook;

    invoke-static {p0, v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->readCodeword(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/prores/Codebook;)I

    move-result v0

    if-gez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->golumbToSigned(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->qScale([III)I

    move-result v2

    add-int/lit16 v2, v2, 0x1000

    aput v2, p2, v1

    const/4 v2, 0x1

    const/4 v3, 0x5

    move v6, p4

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    if-ge v4, p3, :cond_3

    sget-object v7, Lorg/jcodec/codecs/prores/ProresConsts;->dcCodebooks:[Lorg/jcodec/codecs/prores/Codebook;

    const/4 v8, 0x6

    invoke-static {v3, v8}, Ljava/lang/Math;->min(II)I

    move-result v3

    aget-object v3, v7, v3

    invoke-static {p0, v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->readCodeword(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/prores/Codebook;)I

    move-result v3

    if-gez v3, :cond_1

    return-void

    :cond_1
    if-eqz v3, :cond_2

    invoke-static {v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->golumbSign(I)I

    move-result v7

    xor-int/2addr v5, v7

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    add-int/lit8 v7, v3, 0x1

    shr-int/2addr v7, v2

    invoke-static {v7, v5}, Lorg/jcodec/common/tools/MathUtil;->toSigned(II)I

    move-result v7

    add-int/2addr v0, v7

    invoke-static {p1, v1, v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->qScale([III)I

    move-result v7

    add-int/lit16 v7, v7, 0x1000

    aput v7, p2, v6

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v6, p4

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;
    .locals 15

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-static {p0}, Lorg/jcodec/codecs/prores/ProresDecoder;->readSig(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "icpf"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    shr-int/lit8 v3, v2, 0x2

    and-int/lit8 v6, v3, 0x3

    shr-int/lit8 v2, v2, 0x6

    and-int/lit8 v11, v2, 0x3

    const/4 v2, 0x0

    if-nez v6, :cond_0

    sget-object v3, Lorg/jcodec/codecs/prores/ProresConsts;->progressive_scan:[I

    move-object v8, v3

    goto :goto_0

    :cond_0
    sget-object v3, Lorg/jcodec/codecs/prores/ProresConsts;->interlaced_scan:[I

    const/4 v7, 0x1

    move-object v8, v3

    if-ne v6, v7, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v7, 0x0

    :goto_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    const/16 v9, 0x40

    new-array v10, v9, [I

    new-array v12, v9, [I

    invoke-static {v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->hasQMatLuma(I)Z

    move-result v13

    const/4 v14, 0x4

    if-eqz v13, :cond_2

    invoke-static {p0, v10, v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->readQMat(Ljava/nio/ByteBuffer;[I[I)V

    goto :goto_2

    :cond_2
    invoke-static {v10, v14}, Ljava/util/Arrays;->fill([II)V

    :goto_2
    invoke-static {v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->hasQMatChroma(I)Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-static {p0, v12, v8}, Lorg/jcodec/codecs/prores/ProresDecoder;->readQMat(Ljava/nio/ByteBuffer;[I[I)V

    goto :goto_3

    :cond_3
    invoke-static {v12, v14}, Ljava/util/Arrays;->fill([II)V

    :goto_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v13

    add-int/2addr v13, v1

    invoke-static {v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->hasQMatLuma(I)Z

    move-result v14

    if-eqz v14, :cond_4

    const/16 v14, 0x40

    goto :goto_4

    :cond_4
    const/4 v14, 0x0

    :goto_4
    add-int/lit8 v14, v14, 0x14

    invoke-static {v3}, Lorg/jcodec/codecs/prores/ProresDecoder;->hasQMatChroma(I)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v2, 0x40

    :cond_5
    add-int/2addr v14, v2

    sub-int/2addr v13, v14

    invoke-virtual {p0, v13}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance p0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    sub-int/2addr v0, v1

    add-int/lit8 v3, v0, -0x8

    move-object v2, p0

    move-object v9, v10

    move-object v10, v12

    invoke-direct/range {v2 .. v11}, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;-><init>(IIIIZ[I[I[II)V

    return-object p0

    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Not a prores frame"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static readPictureHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;
    .locals 5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v1, v1, 0x4

    new-array v2, v0, [S

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    aput-short v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;

    invoke-direct {p0, v1, v2}, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;-><init>(I[S)V

    return-object p0
.end method

.method static final readQMat(Ljava/nio/ByteBuffer;[I[I)V
    .locals 3

    const/16 v0, 0x40

    new-array v1, v0, [B

    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v0, :cond_0

    aget v2, p2, p0

    aget-byte v2, v1, v2

    and-int/lit16 v2, v2, 0xff

    aput v2, p1, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static final readSig(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/jcodec/platform/Platform;->stringFromBytes([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final scaleMat([II)[I
    .locals 3

    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget v2, p0, v1

    mul-int v2, v2, p1

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public decodeFields(Ljava/nio/ByteBuffer;[[[B)[Lorg/jcodec/common/model/Picture;
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[[B

    invoke-virtual {p0, p1, p2, v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodeFieldsHiBD(Ljava/nio/ByteBuffer;[[[B[[[B)[Lorg/jcodec/common/model/Picture;

    move-result-object p1

    return-object p1
.end method

.method public decodeFieldsHiBD(Ljava/nio/ByteBuffer;[[[B[[[B)[Lorg/jcodec/common/model/Picture;
    .locals 28

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/prores/ProresDecoder;->readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    move-result-object v0

    iget v1, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    add-int/lit8 v1, v1, 0xf

    and-int/lit8 v1, v1, -0x10

    iget v2, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    add-int/lit8 v2, v2, 0xf

    and-int/lit8 v2, v2, -0x10

    mul-int v3, v1, v2

    shr-int/lit8 v4, v3, 0x1

    iget v5, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    const-string v6, "Provided output picture won\'t fit into provided buffer"

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez v5, :cond_1

    if-eqz p2, :cond_0

    aget-object v12, p2, v8

    aget-object v5, v12, v8

    array-length v5, v5

    if-lt v5, v3, :cond_0

    aget-object v3, v12, v9

    array-length v3, v3

    if-lt v3, v4, :cond_0

    aget-object v3, v12, v7

    array-length v3, v3

    if-lt v3, v4, :cond_0

    aget-object v13, p3, v8

    iget v14, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    iget v15, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    shr-int/lit8 v16, v1, 0x4

    iget-object v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v4, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iget-object v5, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    const/16 v20, 0x0

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move/from16 v21, v0

    invoke-virtual/range {v10 .. v21}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    new-array v0, v9, [Lorg/jcodec/common/model/Picture;

    aget-object v3, p2, v8

    sget-object v4, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, v2, v3, v4}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    aput-object v1, v0, v8

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    shr-int/lit8 v3, v4, 0x1

    if-eqz p2, :cond_2

    aget-object v5, p2, v8

    aget-object v10, v5, v8

    array-length v10, v10

    if-lt v10, v4, :cond_2

    aget-object v10, v5, v9

    array-length v10, v10

    if-lt v10, v3, :cond_2

    aget-object v5, v5, v7

    array-length v5, v5

    if-lt v5, v3, :cond_2

    aget-object v5, p2, v9

    aget-object v10, v5, v8

    array-length v10, v10

    if-lt v10, v4, :cond_2

    aget-object v4, v5, v9

    array-length v4, v4

    if-lt v4, v3, :cond_2

    aget-object v4, v5, v7

    array-length v4, v4

    if-lt v4, v3, :cond_2

    iget-boolean v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    xor-int/2addr v3, v9

    aget-object v12, p2, v3

    iget-boolean v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    xor-int/2addr v3, v9

    aget-object v13, p3, v3

    iget v14, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    iget v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    shr-int/lit8 v15, v3, 0x1

    shr-int/lit8 v22, v1, 0x4

    iget-object v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v4, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iget-object v5, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    const/16 v20, 0x0

    iget v6, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v16, v22

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    move/from16 v21, v6

    invoke-virtual/range {v10 .. v21}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    iget-boolean v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    aget-object v18, p2, v3

    iget-boolean v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    xor-int/2addr v3, v9

    aget-object v19, p3, v3

    iget v3, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    iget v4, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    shr-int/lit8 v21, v4, 0x1

    iget-object v4, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v5, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iget-object v6, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    const/16 v26, 0x0

    iget v0, v0, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v16, p0

    move-object/from16 v17, p1

    move/from16 v20, v3

    move-object/from16 v23, v4

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move/from16 v27, v0

    invoke-virtual/range {v16 .. v27}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    new-array v0, v7, [Lorg/jcodec/common/model/Picture;

    shr-int/2addr v2, v9

    aget-object v3, p2, v8

    sget-object v4, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, v2, v3, v4}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v3

    aput-object v3, v0, v8

    aget-object v3, p2, v9

    sget-object v4, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, v2, v3, v4}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    aput-object v1, v0, v9

    return-object v0

    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v6}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[B

    invoke-virtual {p0, p1, p2, v0}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodeFrameHiBD(Ljava/nio/ByteBuffer;[[B[[B)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    return-object p1
.end method

.method public decodeFrameHiBD(Ljava/nio/ByteBuffer;[[B[[B)Lorg/jcodec/common/model/Picture;
    .locals 19

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/prores/ProresDecoder;->readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    move-result-object v12

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v13, v0, -0x10

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    add-int/lit8 v0, v0, 0xf

    and-int/lit8 v14, v0, -0x10

    mul-int v0, v13, v14

    iget v1, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    rsub-int/lit8 v1, v1, 0x3

    shr-int v1, v0, v1

    if-eqz p2, :cond_5

    const/4 v15, 0x0

    aget-object v2, p2, v15

    array-length v2, v2

    if-lt v2, v0, :cond_5

    const/16 v16, 0x1

    aget-object v0, p2, v16

    array-length v0, v0

    if-lt v0, v1, :cond_5

    const/4 v11, 0x2

    aget-object v0, p2, v11

    array-length v0, v0

    if-lt v0, v1, :cond_5

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->frameType:I

    if-nez v0, :cond_0

    shr-int/lit8 v6, v13, 0x4

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iget-object v9, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    const/4 v10, 0x0

    iget v5, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v13

    move/from16 v16, v5

    move v5, v14

    const/4 v15, 0x2

    move/from16 v11, v16

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    goto :goto_2

    :cond_0
    const/4 v15, 0x2

    shr-int/lit8 v17, v14, 0x1

    shr-int/lit8 v18, v13, 0x4

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iget-object v9, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    iget-boolean v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    if-eqz v0, :cond_1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x2

    :goto_0
    iget v11, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v13

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    iget-object v7, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatLuma:[I

    iget-object v8, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->qMatChroma:[I

    iget-object v9, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->scan:[I

    iget-boolean v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->topFieldFirst:Z

    if-eqz v0, :cond_2

    const/4 v10, 0x2

    goto :goto_1

    :cond_2
    const/4 v10, 0x1

    :goto_1
    iget v11, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v4, v13

    move/from16 v5, v17

    move/from16 v6, v18

    invoke-virtual/range {v0 .. v11}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V

    :goto_2
    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    if-ne v0, v15, :cond_3

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    goto :goto_3

    :cond_3
    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    :goto_3
    move-object v5, v0

    new-instance v8, Lorg/jcodec/common/model/Picture;

    if-nez p3, :cond_4

    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    const/4 v6, 0x2

    :goto_4
    new-instance v7, Lorg/jcodec/common/model/Rect;

    iget v0, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getWidthMask()I

    move-result v1

    and-int/2addr v0, v1

    iget v1, v12, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    invoke-virtual {v5}, Lorg/jcodec/common/model/ColorSpace;->getHeightMask()I

    move-result v2

    and-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-direct {v7, v2, v2, v0, v1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, v8

    move v1, v13

    move v2, v14

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object v8

    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Provided output picture won\'t fit into provided buffer"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected decodeOnePlane(Lorg/jcodec/common/io/BitReader;I[I[I[IIII)V
    .locals 7

    const/16 p8, 0x40

    :try_start_0
    invoke-static {p1, p4, p3, p2, p8}, Lorg/jcodec/codecs/prores/ProresDecoder;->readDCCoeffs(Lorg/jcodec/common/io/BitReader;[I[III)V

    const/16 v5, 0x40

    const/4 v6, 0x6

    move-object v0, p1

    move-object v1, p4

    move-object v2, p3

    move v3, p2

    move-object v4, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/prores/ProresDecoder;->readACCoeffs(Lorg/jcodec/common/io/BitReader;[I[II[III)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "Suppressing slice error at ["

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, ", "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "]."

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, p2, :cond_0

    shl-int/lit8 p4, p1, 0x6

    invoke-static {p3, p4}, Lorg/jcodec/common/dct/SimpleIDCT10Bit;->idct10([II)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_0
    return-void
.end method

.method protected decodePicture(Ljava/nio/ByteBuffer;[[B[[BIII[I[I[III)V
    .locals 22

    move/from16 v0, p6

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/prores/ProresDecoder;->readPictureHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;

    move-result-object v1

    iget v2, v1, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;->log2SliceMbWidth:I

    const/4 v3, 0x1

    shl-int v2, v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_0
    iget-object v6, v1, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;->sliceSizes:[S

    array-length v6, v6

    if-ge v5, v6, :cond_2

    :goto_1
    sub-int v6, v0, v20

    if-ge v6, v2, :cond_0

    shr-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    iget-object v6, v1, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;->sliceSizes:[S

    aget-short v6, v6, v5

    move-object/from16 v15, p1

    invoke-static {v15, v6}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v7

    iget-object v6, v1, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;->sliceSizes:[S

    aget-short v14, v6, v5

    move-object/from16 v6, p0

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move v11, v2

    move/from16 v12, v20

    move/from16 v13, v21

    move-object/from16 v15, p2

    move-object/from16 v16, p3

    move/from16 v17, p4

    move/from16 v18, p10

    move/from16 v19, p11

    invoke-direct/range {v6 .. v19}, Lorg/jcodec/codecs/prores/ProresDecoder;->decodeSlice(Ljava/nio/ByteBuffer;[I[I[IIIIS[[B[[BIII)V

    add-int v6, v20, v2

    if-ne v6, v0, :cond_1

    iget v2, v1, Lorg/jcodec/codecs/prores/ProresConsts$PictureHeader;->log2SliceMbWidth:I

    shl-int v2, v3, v2

    add-int/lit8 v21, v21, 0x1

    const/16 v20, 0x0

    goto :goto_2

    :cond_1
    move/from16 v20, v6

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 3

    invoke-static {p1}, Lorg/jcodec/codecs/prores/ProresDecoder;->readFrameHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;

    move-result-object p1

    new-instance v0, Lorg/jcodec/common/model/Size;

    iget v1, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->width:I

    iget v2, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->height:I

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/model/Size;-><init>(II)V

    iget p1, p1, Lorg/jcodec/codecs/prores/ProresConsts$FrameHeader;->chromaType:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    :goto_0
    invoke-static {v0, p1}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1
.end method

.method public isProgressive(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/16 v0, 0x14

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    and-int/lit16 p1, p1, 0xff

    shr-int/lit8 p1, p1, 0x2

    and-int/lit8 p1, p1, 0x3

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected putSlice([[B[[BIII[I[I[IIIII)V
    .locals 16

    shr-int/lit8 v11, p3, 0x1

    const/4 v0, 0x0

    aget-object v1, p1, v0

    const/4 v12, 0x0

    if-eqz p2, :cond_0

    aget-object v0, p2, v0

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object v2, v12

    :goto_0
    mul-int v13, p10, p3

    shl-int v14, p3, p9

    move-object/from16 v0, p0

    move v3, v13

    move v4, v14

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresDecoder;->putLuma([B[BIIII[IIII)V

    const/4 v15, 0x2

    const/4 v0, 0x1

    move/from16 v1, p11

    if-ne v1, v15, :cond_3

    aget-object v1, p1, v0

    if-eqz p2, :cond_1

    aget-object v0, p2, v0

    move-object v2, v0

    goto :goto_1

    :cond_1
    move-object v2, v12

    :goto_1
    mul-int v13, p10, v11

    shl-int v11, v11, p9

    move-object/from16 v0, p0

    move v3, v13

    move v4, v11

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p7

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresDecoder;->putChroma([B[BIIII[IIII)V

    aget-object v1, p1, v15

    if-eqz p2, :cond_2

    aget-object v0, p2, v15

    move-object v2, v0

    goto :goto_2

    :cond_2
    move-object v2, v12

    :goto_2
    move-object/from16 v0, p0

    move v3, v13

    move v4, v11

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p8

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresDecoder;->putChroma([B[BIIII[IIII)V

    goto :goto_5

    :cond_3
    aget-object v1, p1, v0

    if-eqz p2, :cond_4

    aget-object v0, p2, v0

    move-object v2, v0

    goto :goto_3

    :cond_4
    move-object v2, v12

    :goto_3
    move-object/from16 v0, p0

    move v3, v13

    move v4, v14

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p7

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresDecoder;->putLuma([B[BIIII[IIII)V

    aget-object v1, p1, v15

    if-eqz p2, :cond_5

    aget-object v0, p2, v15

    move-object v2, v0

    goto :goto_4

    :cond_5
    move-object v2, v12

    :goto_4
    move-object/from16 v0, p0

    move v3, v13

    move v4, v14

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p8

    move/from16 v8, p12

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lorg/jcodec/codecs/prores/ProresDecoder;->putLuma([B[BIIII[IIII)V

    :goto_5
    return-void
.end method
