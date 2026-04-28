.class public Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;
.super Lorg/jcodec/codecs/mjpeg/JpegDecoder;
.source "JpegToThumb4x4.java"


# static fields
.field private static final mapping4x4:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x40

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;->mapping4x4:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x4
        0x8
        0x5
        0x2
        0x3
        0x6
        0x9
        0xc
        0x10
        0xd
        0xa
        0x7
        0x10
        0x10
        0x10
        0xb
        0xe
        0x10
        0x10
        0x10
        0x10
        0x10
        0xf
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
        0x10
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/mjpeg/JpegDecoder;-><init>()V

    return-void
.end method

.method private putBlock4x4([BI[IIIII)V
    .locals 2

    shr-int/lit8 p2, p2, 0x1

    mul-int p7, p7, p2

    mul-int p6, p6, p2

    shr-int/lit8 p2, p5, 0x1

    mul-int p2, p2, p7

    add-int/2addr p6, p2

    shr-int/lit8 p2, p4, 0x1

    add-int/2addr p6, p2

    const/4 p2, 0x0

    const/4 p4, 0x0

    :goto_0
    const/16 p5, 0x10

    if-ge p4, p5, :cond_0

    aget p5, p3, p4

    const/16 v0, 0xff

    invoke-static {p5, p2, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p5

    add-int/lit8 p5, p5, -0x80

    int-to-byte p5, p5

    aput-byte p5, p1, p6

    add-int/lit8 p5, p6, 0x1

    add-int/lit8 v1, p4, 0x1

    aget v1, p3, v1

    invoke-static {v1, p2, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    add-int/lit8 v1, v1, -0x80

    int-to-byte v1, v1

    aput-byte v1, p1, p5

    add-int/lit8 p5, p6, 0x2

    add-int/lit8 v1, p4, 0x2

    aget v1, p3, v1

    invoke-static {v1, p2, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    add-int/lit8 v1, v1, -0x80

    int-to-byte v1, v1

    aput-byte v1, p1, p5

    add-int/lit8 p5, p6, 0x3

    add-int/lit8 v1, p4, 0x3

    aget v1, p3, v1

    invoke-static {v1, p2, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    add-int/lit8 v0, v0, -0x80

    int-to-byte v0, v0

    aput-byte v0, p1, p5

    add-int/2addr p6, p7

    add-int/lit8 p4, p4, 0x4

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method decodeBlock(Lorg/jcodec/common/io/BitReader;[I[[I[Lorg/jcodec/common/io/VLC;Lorg/jcodec/common/model/Picture;[IIIIIII)V
    .locals 10

    move-object v8, p0

    move-object v0, p1

    move-object v1, p5

    move-object/from16 v3, p6

    move/from16 v2, p9

    const/16 v4, 0xf

    const/4 v5, 0x0

    aput v5, v3, v4

    const/16 v4, 0xe

    aput v5, v3, v4

    const/16 v4, 0xd

    aput v5, v3, v4

    const/16 v4, 0xc

    aput v5, v3, v4

    const/16 v4, 0xb

    aput v5, v3, v4

    const/16 v4, 0xa

    aput v5, v3, v4

    const/16 v4, 0x9

    aput v5, v3, v4

    const/16 v4, 0x8

    aput v5, v3, v4

    const/4 v4, 0x7

    aput v5, v3, v4

    const/4 v4, 0x6

    aput v5, v3, v4

    const/4 v4, 0x5

    aput v5, v3, v4

    const/4 v4, 0x4

    aput v5, v3, v4

    const/4 v4, 0x3

    aput v5, v3, v4

    const/4 v4, 0x2

    aput v5, v3, v4

    const/4 v6, 0x1

    aput v5, v3, v6

    aget-object v6, p4, p10

    invoke-virtual {p0, p1, v6}, Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;->readDCValue(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;)I

    move-result v6

    aget-object v7, p3, p10

    aget v9, v7, v5

    mul-int v6, v6, v9

    aget v9, p2, v2

    add-int/2addr v6, v9

    aput v6, v3, v5

    aput v6, p2, v2

    add-int/lit8 v4, p10, 0x2

    aget-object v4, p4, v4

    invoke-virtual {p0, p1, v3, v4, v7}, Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;->readACValues(Lorg/jcodec/common/io/BitReader;[ILorg/jcodec/common/io/VLC;[I)V

    invoke-static {v3, v5}, Lorg/jcodec/common/dct/IDCT4x4;->idct([II)V

    invoke-virtual {p5, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    invoke-virtual {p5, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v2

    move-object v0, p0

    move-object v1, v4

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p11

    move/from16 v7, p12

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;->putBlock4x4([BI[IIIII)V

    return-void
.end method

.method public decodeField(Ljava/nio/ByteBuffer;[[BII)Lorg/jcodec/common/model/Picture;
    .locals 8

    invoke-super {p0, p1, p2, p3, p4}, Lorg/jcodec/codecs/mjpeg/JpegDecoder;->decodeField(Ljava/nio/ByteBuffer;[[BII)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    new-instance p2, Lorg/jcodec/common/model/Picture;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result p3

    shr-int/lit8 v1, p3, 0x1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getHeight()I

    move-result p3

    shr-int/lit8 v2, p3, 0x1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v3

    const/4 v4, 0x0

    move-object p3, v4

    check-cast p3, [[B

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v5

    const/4 v6, 0x0

    new-instance v7, Lorg/jcodec/common/model/Rect;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result p3

    shr-int/lit8 p3, p3, 0x1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result p1

    shr-int/lit8 p1, p1, 0x1

    const/4 p4, 0x0

    invoke-direct {v7, p4, p4, p3, p1}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v0, p2

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    return-object p2
.end method

.method readACValues(Lorg/jcodec/common/io/BitReader;[ILorg/jcodec/common/io/VLC;[I)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {p3, p1}, Lorg/jcodec/common/io/VLC;->readVLC16(Lorg/jcodec/common/io/BitReader;)I

    move-result v2

    const/16 v3, 0xf0

    if-ne v2, v3, :cond_1

    add-int/lit8 v1, v1, 0x10

    goto :goto_0

    :cond_1
    if-lez v2, :cond_2

    shr-int/lit8 v4, v2, 0x4

    add-int/2addr v1, v4

    and-int/lit8 v4, v2, 0xf

    sget-object v5, Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;->mapping4x4:[I

    aget v5, v5, v1

    invoke-virtual {p1, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v6

    invoke-static {v6, v4}, Lorg/jcodec/codecs/mjpeg/JpegToThumb4x4;->toValue(II)I

    move-result v4

    aget v6, p4, v1

    mul-int v4, v4, v6

    aput v4, p2, v5

    add-int/2addr v1, v0

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    const/16 v4, 0x13

    if-lt v1, v4, :cond_0

    :cond_3
    if-eqz v2, :cond_7

    :cond_4
    invoke-virtual {p3, p1}, Lorg/jcodec/common/io/VLC;->readVLC16(Lorg/jcodec/common/io/BitReader;)I

    move-result p2

    if-ne p2, v3, :cond_5

    add-int/lit8 v1, v1, 0x10

    goto :goto_1

    :cond_5
    if-lez p2, :cond_6

    shr-int/lit8 p4, p2, 0x4

    add-int/2addr v1, p4

    and-int/lit8 p4, p2, 0xf

    invoke-virtual {p1, p4}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    add-int/2addr v1, v0

    :cond_6
    :goto_1
    if-eqz p2, :cond_7

    const/16 p2, 0x40

    if-lt v1, p2, :cond_4

    :cond_7
    return-void
.end method
