.class Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;
.super Ljava/lang/Object;
.source "MPEG4Bitstream.java"


# static fields
.field private static final DQUANT_TABLE:[I

.field private static final ESCAPE:I = 0x3

.field private static final NUMBITS_VP_RESYNC_MARKER:I = 0x11

.field private static final RESYNC_MARKER:I = 0x1

.field private static final REVERSE_EVENT_LAST:I = 0x1

.field private static final REVERSE_EVENT_LEN:I = 0x0

.field private static final REVERSE_EVENT_LEVEL:I = 0x3

.field private static final REVERSE_EVENT_RUN:I = 0x2

.field private static final SPRITE_GMC:I = 0x2

.field private static final SPRITE_STATIC:I = 0x1

.field private static final VIDOBJLAY_SHAPE_BINARY_ONLY:I = 0x2

.field private static final VIDOBJLAY_SHAPE_RECTANGULAR:I = 0x0

.field private static final VLC_CODE:I = 0x0

.field private static final VLC_LEN:I = 0x1

.field private static final VLC_TABLE_EVENT_LAST:I = 0x2

.field private static final VLC_TABLE_EVENT_LEVEL:I = 0x4

.field private static final VLC_TABLE_EVENT_RUN:I = 0x3

.field private static final VLC_TABLE_VLC_CODE:I = 0x0

.field private static final VLC_TABLE_VLC_LEN:I = 0x1

.field private static final vlcTab:[[[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->DQUANT_TABLE:[I

    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[B

    sput-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->vlcTab:[[[B

    invoke-static {}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->initVLCTables()V

    return-void

    :array_0
    .array-data 4
        -0x1
        -0x2
        0x1
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x1000
        0x4
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addAcdc(Lorg/jcodec/codecs/mpeg4/Macroblock;III)V
    .locals 5

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v0, v0, p2

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredDirections:[I

    aget v1, v1, p2

    int-to-byte v1, v1

    iget-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object p2, v2, p2

    const/4 v2, 0x0

    aget-short v3, v0, v2

    iget-object v4, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->predictors:[S

    aget-short v4, v4, v2

    add-int/2addr v3, v4

    int-to-short v3, v3

    aput-short v3, v0, v2

    mul-int v3, v3, p3

    int-to-short p3, v3

    aput-short p3, p2, v2

    if-eqz p1, :cond_0

    const/16 v3, 0x22

    if-le p1, v3, :cond_3

    :cond_0
    const/16 p1, -0x800

    if-ge p3, p1, :cond_1

    const/16 p3, -0x800

    goto :goto_0

    :cond_1
    const/16 p1, 0x7ff

    if-le p3, p1, :cond_2

    const/16 p3, 0x7ff

    :cond_2
    :goto_0
    aput-short p3, p2, v2

    :cond_3
    const/16 p1, 0x8

    const/4 p3, 0x1

    if-ne v1, p3, :cond_4

    :goto_1
    if-ge p3, p1, :cond_6

    aget-short v1, v0, p3

    iget-object v2, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->predictors:[S

    aget-short v2, v2, p3

    add-int/2addr v1, v2

    int-to-short v1, v1

    aput-short v1, v0, p3

    aput-short v1, p2, p3

    add-int/lit8 v1, p3, 0x7

    mul-int/lit8 v2, p3, 0x8

    aget-short v2, v0, v2

    aput-short v2, p2, v1

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_4
    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    :goto_2
    if-ge p3, p1, :cond_6

    mul-int/lit8 v1, p3, 0x8

    aget-short v2, v0, v1

    iget-object v3, p0, Lorg/jcodec/codecs/mpeg4/Macroblock;->predictors:[S

    aget-short v3, v3, p3

    add-int/2addr v2, v3

    int-to-short v2, v2

    aput-short v2, v0, v1

    add-int/lit8 v1, p3, 0x7

    aput-short v2, p2, v1

    aget-short v1, v0, p3

    aput-short v1, p2, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    if-ge p3, p1, :cond_6

    aget-short p0, v0, p3

    aput-short p0, p2, p3

    add-int/lit8 p0, p3, 0x7

    mul-int/lit8 v1, p3, 0x8

    aget-short v1, v0, v1

    aput-short v1, p2, p0

    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method static checkResyncMarker(Lorg/jcodec/common/io/BitReader;I)Z
    .locals 4

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->bitsToAlign()I

    move-result v0

    add-int/lit8 p1, p1, 0x11

    add-int v1, p1, v0

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->checkNBitDontCare(I)I

    move-result p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    shl-int v0, v1, v0

    sub-int/2addr v0, v1

    shl-int v2, v1, p1

    sub-int/2addr v2, v1

    shr-int p1, p0, p1

    const/4 v3, 0x0

    if-ne p1, v0, :cond_1

    and-int/2addr p0, v2

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    return v3
.end method

.method private static dequantH263Intra(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[SII)V
    .locals 5

    shl-int/lit8 p0, p2, 0x1

    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p2, -0x1

    :goto_0
    const/4 v0, 0x0

    aget-short v1, p1, v0

    mul-int v1, v1, p3

    const/16 p3, -0x800

    const/16 v2, 0x7ff

    invoke-static {v1, p3, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-short v1, v1

    aput-short v1, p1, v0

    const/4 v1, 0x1

    :goto_1
    const/16 v3, 0x40

    if-ge v1, v3, :cond_5

    aget-short v3, p1, v1

    if-nez v3, :cond_1

    aput-short v0, p1, v1

    goto :goto_4

    :cond_1
    if-gez v3, :cond_3

    neg-int v3, v3

    mul-int v3, v3, p0

    add-int/2addr v3, p2

    const/16 v4, 0x800

    if-gt v3, v4, :cond_2

    neg-int v3, v3

    goto :goto_2

    :cond_2
    const/16 v3, -0x800

    :goto_2
    int-to-short v3, v3

    aput-short v3, p1, v1

    goto :goto_4

    :cond_3
    mul-int v3, v3, p0

    add-int/2addr v3, p2

    if-gt v3, v2, :cond_4

    goto :goto_3

    :cond_4
    const/16 v3, 0x7ff

    :goto_3
    int-to-short v3, v3

    aput-short v3, p1, v1

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private static dequantMpegIntra(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[SII)V
    .locals 5

    const/4 v0, 0x0

    aget-short v1, p1, v0

    mul-int v1, v1, p3

    const/16 p3, -0x800

    const/16 v2, 0x7ff

    invoke-static {v1, p3, v2}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-short v1, v1

    aput-short v1, p1, v0

    const/4 v1, 0x1

    :goto_0
    const/16 v3, 0x40

    if-ge v1, v3, :cond_4

    aget-short v3, p1, v1

    if-nez v3, :cond_0

    aput-short v0, p1, v1

    goto :goto_3

    :cond_0
    if-gez v3, :cond_2

    neg-int v3, v3

    iget-object v4, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraMpegQuantMatrix:[S

    aget-short v4, v4, v1

    mul-int v3, v3, v4

    mul-int v3, v3, p2

    shr-int/lit8 v3, v3, 0x3

    const/16 v4, 0x800

    if-gt v3, v4, :cond_1

    int-to-short v3, v3

    neg-int v3, v3

    goto :goto_1

    :cond_1
    const/16 v3, -0x800

    :goto_1
    int-to-short v3, v3

    aput-short v3, p1, v1

    goto :goto_3

    :cond_2
    iget-object v4, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraMpegQuantMatrix:[S

    aget-short v4, v4, v1

    mul-int v3, v3, v4

    mul-int v3, v3, p2

    shr-int/lit8 v3, v3, 0x3

    if-gt v3, v2, :cond_3

    goto :goto_2

    :cond_3
    const/16 v3, 0x7ff

    :goto_2
    int-to-short v3, v3

    aput-short v3, p1, v1

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private static getBMotionVector(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;ILorg/jcodec/codecs/mpeg4/Macroblock$Vector;II)V
    .locals 2

    add-int/lit8 p4, p2, -0x1

    const/4 p5, 0x1

    shl-int p4, p5, p4

    mul-int/lit8 v0, p4, 0x20

    sub-int/2addr v0, p5

    mul-int/lit8 p5, p4, -0x20

    mul-int/lit8 p4, p4, 0x40

    invoke-static {p0, p2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v1

    invoke-static {p0, p2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result p0

    iget p2, p3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v1, p2

    iget p2, p3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr p0, p2

    if-ge v1, p5, :cond_0

    add-int/2addr v1, p4

    goto :goto_0

    :cond_0
    if-le v1, v0, :cond_1

    sub-int/2addr v1, p4

    :cond_1
    :goto_0
    if-ge p0, p5, :cond_2

    add-int/2addr p0, p4

    goto :goto_1

    :cond_2
    if-le p0, v0, :cond_3

    sub-int/2addr p0, p4

    :cond_3
    :goto_1
    iput v1, p1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput p0, p1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    return-void
.end method

.method private static getDCScaler(IZ)I
    .locals 3

    const/4 v0, 0x5

    const/16 v1, 0x8

    if-ge p0, v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x19

    if-ge p0, v0, :cond_1

    if-nez p1, :cond_1

    add-int/lit8 p0, p0, 0xd

    div-int/lit8 p0, p0, 0x2

    return p0

    :cond_1
    const/16 v2, 0x9

    if-ge p0, v2, :cond_2

    mul-int/lit8 p0, p0, 0x2

    return p0

    :cond_2
    if-ge p0, v0, :cond_3

    add-int/2addr p0, v1

    return p0

    :cond_3
    if-eqz p1, :cond_4

    mul-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, -0x10

    return p0

    :cond_4
    add-int/lit8 p0, p0, -0x6

    return p0
.end method

.method private static getPMV2(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIIILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;
    .locals 2

    const/4 p0, 0x4

    new-array p1, p0, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 p2, 0x0

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p0, :cond_0

    new-instance v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v0, p1, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x3

    const/4 p3, 0x2

    const/4 v0, 0x1

    if-eqz p4, :cond_3

    if-eq p4, v0, :cond_2

    if-eq p4, p3, :cond_1

    move-object p6, p5

    move-object p8, p6

    const/4 p4, 0x2

    goto :goto_1

    :cond_1
    move-object p6, p5

    move-object p8, p6

    move-object p5, p7

    const/4 p4, 0x3

    :goto_1
    const/4 p7, 0x0

    const/4 v1, 0x1

    goto :goto_3

    :cond_2
    const/4 p4, 0x0

    const/4 p7, 0x3

    goto :goto_2

    :cond_3
    move-object p5, p7

    const/4 p4, 0x1

    const/4 p7, 0x2

    :goto_2
    const/4 v1, 0x2

    :goto_3
    if-eqz p5, :cond_4

    iget-object p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object p4, p5, p4

    aput-object p4, p1, v0

    const/4 p4, 0x1

    goto :goto_4

    :cond_4
    sget-object p4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p4, p1, v0

    const/4 p4, 0x0

    :goto_4
    if-eqz p6, :cond_5

    add-int/lit8 p4, p4, 0x1

    iget-object p5, p6, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object p5, p5, p7

    aput-object p5, p1, p3

    const/4 p5, 0x2

    goto :goto_5

    :cond_5
    sget-object p5, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p5, p1, p3

    const/4 p5, 0x1

    :goto_5
    if-eqz p8, :cond_6

    add-int/lit8 p4, p4, 0x1

    iget-object p5, p8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object p5, p5, v1

    aput-object p5, p1, p0

    const/4 p5, 0x3

    goto :goto_6

    :cond_6
    sget-object p6, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p6, p1, p0

    :goto_6
    if-le p4, v0, :cond_7

    aget-object p4, p1, p2

    aget-object p5, p1, v0

    iget p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object p6, p1, p3

    iget p6, p6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object p7, p1, p0

    iget p7, p7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p5, p6, p7}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->selectCand(III)I

    move-result p5

    iput p5, p4, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object p4, p1, p2

    aget-object p5, p1, v0

    iget p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object p3, p1, p3

    iget p3, p3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object p0, p1, p0

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {p5, p3, p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->selectCand(III)I

    move-result p0

    iput p0, p4, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object p0, p1, p2

    return-object p0

    :cond_7
    aget-object p0, p1, p5

    return-object p0
.end method

.method private static getPMV2Interlaced(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;ILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;
    .locals 4

    const/4 p0, 0x4

    new-array p1, p0, [Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 p2, 0x0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_0

    new-instance v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v1}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    if-eqz p4, :cond_2

    iget-boolean v0, p4, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-eqz v0, :cond_1

    iget-object p4, p4, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvsAvg:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p4, p1, p0

    goto :goto_1

    :cond_1
    iget-object p4, p4, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object p4, p4, p0

    aput-object p4, p1, p0

    :goto_1
    const/4 p4, 0x1

    goto :goto_2

    :cond_2
    sget-object p4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p4, p1, p0

    const/4 p4, 0x0

    :goto_2
    const/4 v0, 0x2

    if-eqz p3, :cond_4

    add-int/lit8 p4, p4, 0x1

    iget-boolean v1, p3, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-eqz v1, :cond_3

    iget-object p3, p3, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvsAvg:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p3, p1, v0

    goto :goto_3

    :cond_3
    iget-object p3, p3, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object p3, p3, v0

    aput-object p3, p1, v0

    :goto_3
    const/4 p3, 0x2

    goto :goto_4

    :cond_4
    sget-object p3, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p3, p1, v0

    const/4 p3, 0x1

    :goto_4
    const/4 v1, 0x3

    if-eqz p5, :cond_6

    add-int/lit8 p4, p4, 0x1

    iget-boolean p3, p5, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-eqz p3, :cond_5

    iget-object p3, p5, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvsAvg:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p3, p1, v1

    goto :goto_5

    :cond_5
    iget-object p3, p5, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object p3, p3, v0

    aput-object p3, p1, v1

    :goto_5
    const/4 p3, 0x3

    goto :goto_6

    :cond_6
    sget-object p5, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object p5, p1, v1

    :goto_6
    if-le p4, p0, :cond_7

    aget-object p3, p1, p2

    aget-object p4, p1, p0

    iget p4, p4, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object p5, p1, v0

    iget p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p4, p5}, Ljava/lang/Math;->max(II)I

    move-result p4

    aget-object p5, p1, v0

    iget p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v2, p1, v1

    iget v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p5, v2}, Ljava/lang/Math;->max(II)I

    move-result p5

    aget-object v2, p1, p0

    iget v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object v3, p1, v1

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {p5, v2}, Ljava/lang/Math;->min(II)I

    move-result p5

    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p4

    iput p4, p3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    aget-object p3, p1, p2

    aget-object p4, p1, p0

    iget p4, p4, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object p5, p1, v0

    iget p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {p4, p5}, Ljava/lang/Math;->max(II)I

    move-result p4

    aget-object p5, p1, v0

    iget p5, p5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object v0, p1, v1

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {p5, v0}, Ljava/lang/Math;->max(II)I

    move-result p5

    aget-object p0, p1, p0

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object v0, p1, v1

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p5, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    iput p0, p3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    aget-object p0, p1, p2

    return-object p0

    :cond_7
    aget-object p0, p1, p3

    return-object p0
.end method

.method private static final initVLCTables()V
    .locals 15

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x1000

    if-ge v3, v4, :cond_0

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->vlcTab:[[[B

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    aput-byte v0, v4, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_2
    if-ge v1, v3, :cond_4

    const/4 v4, 0x0

    :goto_3
    const/16 v5, 0x66

    if-ge v4, v5, :cond_3

    sget-object v5, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->COEFF_TAB:[[[I

    aget-object v5, v5, v1

    aget-object v5, v5, v4

    const/4 v6, 0x1

    aget v5, v5, v6

    sget-object v7, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->COEFF_TAB:[[[I

    aget-object v7, v7, v1

    aget-object v7, v7, v4

    aget v7, v7, v3

    sget-object v8, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->COEFF_TAB:[[[I

    aget-object v8, v8, v1

    aget-object v8, v8, v4

    aget v8, v8, v2

    sget-object v9, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->COEFF_TAB:[[[I

    aget-object v9, v9, v1

    aget-object v9, v9, v4

    const/4 v10, 0x4

    aget v9, v9, v10

    sget-object v10, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->COEFF_TAB:[[[I

    aget-object v10, v10, v1

    aget-object v10, v10, v4

    aget v10, v10, v0

    rsub-int/lit8 v11, v5, 0xc

    const/4 v12, 0x0

    :goto_4
    shl-int v13, v6, v11

    if-ge v12, v13, :cond_2

    shl-int v13, v10, v11

    or-int/2addr v13, v12

    sget-object v14, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->vlcTab:[[[B

    aget-object v14, v14, v1

    aget-object v13, v14, v13

    int-to-byte v14, v5

    aput-byte v14, v13, v0

    int-to-byte v14, v7

    aput-byte v14, v13, v6

    int-to-byte v14, v8

    aput-byte v14, v13, v3

    int-to-byte v14, v9

    aput-byte v14, v13, v2

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method static last(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method static level(I)I
    .locals 0

    int-to-short p0, p0

    return p0
.end method

.method static neg(I)I
    .locals 0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static packCoeff(III)I
    .locals 0

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, p2

    const p2, 0xffff

    and-int/2addr p0, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static predictAcdc(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIIII[SILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p3

    move-object/from16 v2, p8

    move-object/from16 v3, p9

    move-object/from16 v4, p10

    move-object/from16 v5, p11

    iget v6, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v6, v6, p2

    add-int v6, v6, p1

    sget-object v7, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DEFAULT_ACDC_VALUES:[S

    sget-object v8, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DEFAULT_ACDC_VALUES:[S

    sget-object v9, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DEFAULT_ACDC_VALUES:[S

    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x0

    if-eqz p1, :cond_1

    add-int/lit8 v14, p7, 0x1

    if-lt v6, v14, :cond_1

    iget v14, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eq v14, v11, :cond_0

    iget v14, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v14, v10, :cond_1

    :cond_0
    iget-object v14, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v14, v14, v12

    iget v15, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    goto :goto_0

    :cond_1
    move/from16 v15, p4

    const/4 v14, 0x0

    :goto_0
    iget v13, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    add-int v13, p7, v13

    if-lt v6, v13, :cond_3

    iget v13, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eq v13, v11, :cond_2

    iget v13, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v13, v10, :cond_3

    :cond_2
    iget-object v13, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v13, v13, v12

    iget v12, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    goto :goto_1

    :cond_3
    move/from16 v12, p4

    const/4 v13, 0x0

    :goto_1
    const/4 v10, 0x1

    if-eqz p1, :cond_5

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    add-int v0, p7, v0

    add-int/2addr v0, v10

    if-lt v6, v0, :cond_5

    iget v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eq v0, v11, :cond_4

    iget v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v6, 0x4

    if-ne v0, v6, :cond_5

    :cond_4
    iget-object v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v6, 0x0

    aget-object v0, v0, v6

    goto :goto_2

    :cond_5
    const/4 v6, 0x0

    const/4 v0, 0x0

    :goto_2
    iget-object v11, v2, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v11, v11, v6

    const/4 v6, 0x2

    if-eqz v1, :cond_12

    if-eq v1, v10, :cond_10

    if-eq v1, v6, :cond_e

    const/4 v10, 0x3

    if-eq v1, v10, :cond_d

    const/4 v10, 0x4

    if-eq v1, v10, :cond_a

    const/4 v10, 0x5

    if-eq v1, v10, :cond_7

    :cond_6
    :goto_3
    const/4 v0, 0x0

    goto/16 :goto_5

    :cond_7
    if-eqz v14, :cond_8

    iget-object v4, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v7, v4, v10

    :cond_8
    if-eqz v13, :cond_9

    iget-object v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v8, v3, v10

    :cond_9
    if-eqz v0, :cond_6

    iget-object v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v9, v0, v10

    goto :goto_3

    :cond_a
    if-eqz v14, :cond_b

    iget-object v4, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v10, 0x4

    aget-object v7, v4, v10

    goto :goto_4

    :cond_b
    const/4 v10, 0x4

    :goto_4
    if-eqz v13, :cond_c

    iget-object v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v8, v3, v10

    :cond_c
    if-eqz v0, :cond_6

    iget-object v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v9, v0, v10

    goto :goto_3

    :cond_d
    iget-object v0, v2, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v7, v0, v6

    iget-object v0, v2, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v3, 0x1

    aget-object v8, v0, v3

    move/from16 v12, p4

    move v15, v12

    move-object v9, v11

    goto :goto_3

    :cond_e
    const/4 v3, 0x1

    if-eqz v14, :cond_f

    iget-object v0, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v5, 0x3

    aget-object v7, v0, v5

    iget-object v0, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v9, v0, v3

    :cond_f
    move/from16 v12, p4

    move-object v8, v11

    goto :goto_3

    :cond_10
    const/4 v5, 0x3

    if-eqz v13, :cond_11

    iget-object v0, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v8, v0, v5

    iget-object v0, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v9, v0, v6

    :cond_11
    move/from16 v15, p4

    move-object v7, v11

    goto :goto_3

    :cond_12
    if-eqz v14, :cond_13

    iget-object v4, v4, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v7, 0x1

    aget-object v4, v4, v7

    move-object v7, v4

    :cond_13
    if-eqz v13, :cond_14

    iget-object v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    aget-object v8, v3, v6

    :cond_14
    if-eqz v0, :cond_6

    iget-object v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock;->predValues:[[S

    const/4 v3, 0x3

    aget-object v9, v0, v3

    goto :goto_3

    :goto_5
    aget-short v3, v7, v0

    aget-short v4, v9, v0

    sub-int/2addr v3, v4

    invoke-static {v3}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v3

    aget-short v4, v9, v0

    aget-short v5, v8, v0

    sub-int/2addr v4, v5

    invoke-static {v4}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v4

    const/16 v5, 0x8

    if-ge v3, v4, :cond_18

    iget-object v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredDirections:[I

    const/4 v3, 0x1

    aput v3, v2, v1

    aget-short v1, v8, v0

    ushr-int/lit8 v0, p5, 0x1

    if-lez v1, :cond_15

    add-int/2addr v1, v0

    goto :goto_6

    :cond_15
    sub-int/2addr v1, v0

    :goto_6
    div-int v1, v1, p5

    int-to-short v0, v1

    const/4 v1, 0x0

    aput-short v0, p6, v1

    const/4 v10, 0x1

    :goto_7
    if-ge v10, v5, :cond_1c

    aget-short v0, v8, v10

    mul-int v1, v0, v12

    if-eqz v0, :cond_17

    ushr-int/lit8 v0, p4, 0x1

    if-lez v1, :cond_16

    add-int/2addr v1, v0

    goto :goto_8

    :cond_16
    sub-int/2addr v1, v0

    :goto_8
    div-int v1, v1, p4

    int-to-short v0, v1

    goto :goto_9

    :cond_17
    const/4 v0, 0x0

    :goto_9
    aput-short v0, p6, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    :cond_18
    const/4 v3, 0x1

    iget-object v0, v2, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredDirections:[I

    aput v6, v0, v1

    const/4 v0, 0x0

    aget-short v1, v7, v0

    ushr-int/lit8 v0, p5, 0x1

    if-lez v1, :cond_19

    add-int/2addr v1, v0

    goto :goto_a

    :cond_19
    sub-int/2addr v1, v0

    :goto_a
    div-int v1, v1, p5

    int-to-short v0, v1

    const/4 v6, 0x0

    aput-short v0, p6, v6

    const/4 v10, 0x1

    :goto_b
    if-ge v10, v5, :cond_1c

    add-int/lit8 v0, v10, 0x7

    aget-short v0, v7, v0

    mul-int v1, v0, v15

    if-eqz v0, :cond_1b

    ushr-int/lit8 v0, p4, 0x1

    if-lez v1, :cond_1a

    add-int/2addr v1, v0

    goto :goto_c

    :cond_1a
    sub-int/2addr v1, v0

    :goto_c
    div-int v1, v1, p4

    int-to-short v0, v1

    goto :goto_d

    :cond_1b
    const/4 v0, 0x0

    :goto_d
    aput-short v0, p6, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_b

    :cond_1c
    return-void
.end method

.method static readBi(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    const/4 v12, 0x4

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-nez v0, :cond_4

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    invoke-static/range {p0 .. p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMBType(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    iput v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-nez v0, :cond_0

    const/4 v0, 0x6

    invoke-virtual {v6, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    goto :goto_0

    :cond_0
    iput v14, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    :goto_0
    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz v0, :cond_2

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    if-eqz v0, :cond_2

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    invoke-static/range {p0 .. p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readDBQuant(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    const/16 v1, 0x1f

    if-le v0, v1, :cond_1

    iput v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    goto :goto_1

    :cond_1
    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    if-ge v0, v13, :cond_2

    iput v13, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    :cond_2
    :goto_1
    iget-boolean v0, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz v0, :cond_5

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    if-eqz v0, :cond_3

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldDCT:Z

    :cond_3
    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    iget-boolean v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-eqz v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldForTop:Z

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldForBottom:Z

    goto :goto_2

    :cond_4
    iput v12, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    iput v14, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    :cond_5
    :goto_2
    new-instance v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v15}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz v0, :cond_9

    const/4 v5, 0x3

    const/4 v4, 0x2

    if-eq v0, v13, :cond_8

    if-eq v0, v4, :cond_7

    if-eq v0, v5, :cond_6

    if-eq v0, v12, :cond_a

    goto/16 :goto_6

    :cond_6
    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v0, v14

    iget v9, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v11, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    move-object/from16 v0, p0

    move/from16 v2, p2

    move-object/from16 v3, p6

    const/4 v12, 0x2

    move v4, v9

    const/4 v9, 0x3

    move v5, v11

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getBMotionVector(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;ILorg/jcodec/codecs/mpeg4/Macroblock$Vector;II)V

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {v6, v7, v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto/16 :goto_6

    :cond_7
    const/4 v9, 0x3

    const/4 v12, 0x2

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v0, v14

    iget v4, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v5, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    move-object/from16 v0, p0

    move/from16 v2, p3

    move-object/from16 v3, p7

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getBMotionVector(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;ILorg/jcodec/codecs/mpeg4/Macroblock$Vector;II)V

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v11, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v11, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {v6, v7, v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto/16 :goto_6

    :cond_8
    const/4 v9, 0x3

    const/4 v12, 0x2

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v0, v14

    iget v4, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v5, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    move-object/from16 v0, p0

    move/from16 v2, p2

    move-object/from16 v3, p6

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getBMotionVector(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;ILorg/jcodec/codecs/mpeg4/Macroblock$Vector;II)V

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v0, v14

    iget v4, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v5, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    move-object/from16 v0, p0

    move/from16 v2, p3

    move-object/from16 v3, p7

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getBMotionVector(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;ILorg/jcodec/codecs/mpeg4/Macroblock$Vector;II)V

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v11, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v12

    iget-object v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v9

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v14

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v11, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    invoke-static {v6, v7, v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto/16 :goto_6

    :cond_9
    const/4 v2, 0x1

    sget-object v3, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->ZERO_MV:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget v4, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v5, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    move-object/from16 v0, p0

    move-object v1, v15

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getBMotionVector(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;ILorg/jcodec/codecs/mpeg4/Macroblock$Vector;II)V

    :cond_a
    :goto_3
    if-ge v14, v12, :cond_d

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v14

    iget-object v1, v9, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v14

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bframeTs:I

    mul-int v1, v1, v2

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    div-int/2addr v1, v2

    iget v2, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v14

    iget-object v1, v9, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v14

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bframeTs:I

    mul-int v1, v1, v2

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    div-int/2addr v1, v2

    iget v2, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v14

    iget v1, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-eqz v1, :cond_b

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v14

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v2, v9, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v14

    iget v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    sub-int/2addr v1, v2

    goto :goto_4

    :cond_b
    iget-object v1, v9, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v14

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bframeTs:I

    iget v3, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    sub-int/2addr v2, v3

    mul-int v1, v1, v2

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    div-int/2addr v1, v2

    :goto_4
    iput v1, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bmvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v14

    iget v1, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-eqz v1, :cond_c

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v14

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-object v2, v9, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v14

    iget v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    sub-int/2addr v1, v2

    goto :goto_5

    :cond_c
    iget-object v1, v9, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v14

    iget v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bframeTs:I

    iget v3, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    sub-int/2addr v2, v3

    mul-int v1, v1, v2

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->pframeTs:I

    div-int/2addr v1, v2

    :goto_5
    iput v1, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_3

    :cond_d
    invoke-static {v6, v7, v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    :goto_6
    return-void
.end method

.method static readCbpy(Lorg/jcodec/common/io/BitReader;Z)I
    .locals 3

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v0

    sget-object v1, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->CBPY_TABLE:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    sget-object p0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->CBPY_TABLE:[[I

    aget-object p0, p0, v0

    const/4 v0, 0x0

    aget p0, p0, v0

    if-nez p1, :cond_0

    rsub-int/lit8 p0, p0, 0xf

    :cond_0
    return p0
.end method

.method static readCoeffIntra(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    const/4 v15, 0x0

    const/4 v12, 0x0

    :goto_0
    const/4 v1, 0x6

    if-ge v12, v1, :cond_9

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v1, v1, v12

    invoke-static {v1, v15}, Ljava/util/Arrays;->fill([SS)V

    iget v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    const/4 v11, 0x4

    const/4 v10, 0x1

    if-ge v12, v11, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-static {v1, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getDCScaler(IZ)I

    move-result v9

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    iget v5, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget-object v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->predictors:[S

    iget v8, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v1, p1

    move v4, v12

    move v6, v9

    move/from16 v16, v9

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move v0, v12

    move-object/from16 v12, p5

    invoke-static/range {v1 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->predictAcdc(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIIII[SILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget-boolean v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredFlag:Z

    if-nez v1, :cond_1

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredDirections:[I

    aput v15, v1, v0

    :cond_1
    iget v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget v2, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraDCThreshold:I

    if-ge v1, v2, :cond_5

    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    invoke-static/range {p0 .. p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readDCSizeLum(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    goto :goto_2

    :cond_2
    invoke-static/range {p0 .. p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readDCSizeChrom(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    :goto_2
    move v2, v0

    move-object/from16 v0, p0

    if-eqz v1, :cond_3

    invoke-static {v0, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readDCDif(Lorg/jcodec/common/io/BitReader;I)S

    move-result v3

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    const/16 v4, 0x8

    if-le v1, v4, :cond_4

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    goto :goto_4

    :cond_4
    const/4 v1, 0x1

    :goto_4
    iget-object v4, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v4, v4, v2

    aput-short v3, v4, v15

    const/4 v10, 0x1

    goto :goto_5

    :cond_5
    const/4 v1, 0x1

    move v2, v0

    move-object/from16 v0, p0

    const/4 v10, 0x0

    :goto_5
    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    rsub-int/lit8 v4, v2, 0x5

    shl-int/2addr v1, v4

    and-int/2addr v1, v3

    if-eqz v1, :cond_7

    iget-boolean v1, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->alternateVerticalScan:Z

    if-eqz v1, :cond_6

    const/4 v1, 0x2

    goto :goto_6

    :cond_6
    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredDirections:[I

    aget v1, v1, v2

    :goto_6
    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v3, v3, v2

    invoke-static {v0, v3, v1, v10}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readIntraBlock(Lorg/jcodec/common/io/BitReader;[SII)V

    :cond_7
    iget v1, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->bsVersion:I

    move/from16 v3, v16

    invoke-static {v14, v1, v2, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->addAcdc(Lorg/jcodec/codecs/mpeg4/Macroblock;III)V

    iget-boolean v1, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantType:Z

    if-nez v1, :cond_8

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v1, v1, v2

    iget v4, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    invoke-static {v13, v1, v4, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->dequantH263Intra(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[SII)V

    goto :goto_7

    :cond_8
    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v1, v1, v2

    iget v4, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    invoke-static {v13, v1, v4, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->dequantMpegIntra(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[SII)V

    :goto_7
    add-int/lit8 v12, v2, 0x1

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method static readCoeffs(Lorg/jcodec/common/io/BitReader;ZZ)I
    .locals 8

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v2

    const/16 v3, 0x40

    const/16 v4, 0xc

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v2, v5, :cond_3

    sget-object p2, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->vlcTab:[[[B

    aget-object p1, p2, p1

    invoke-virtual {p0, v4}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result p2

    aget-object p1, p1, p2

    aget-byte p2, p1, v5

    int-to-short p2, p2

    if-nez p2, :cond_1

    invoke-static {v0, v3, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->packCoeff(III)I

    move-result p0

    return p0

    :cond_1
    aget-byte v1, p1, v7

    aget-byte v2, p1, v6

    aget-byte p1, p1, v0

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p0

    if-eqz p0, :cond_2

    neg-int p2, p2

    :cond_2
    invoke-static {p2, v2, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->packCoeff(III)I

    move-result p0

    return p0

    :cond_3
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    const/4 v1, 0x6

    if-eqz p2, :cond_6

    invoke-virtual {p0, v7}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    int-to-byte p0, p0

    int-to-short p0, p0

    if-eqz p0, :cond_4

    const/16 v0, 0x80

    if-ne p0, v0, :cond_5

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Illegal LEVEL for ESCAPE mode 4: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    :cond_5
    invoke-static {p0, p2, p1}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->packCoeff(III)I

    move-result p0

    return p0

    :cond_6
    invoke-virtual {p0, v6}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result p2

    if-ge p2, v5, :cond_b

    if-ne p2, v6, :cond_7

    const/4 v1, 0x2

    goto :goto_0

    :cond_7
    const/4 v1, 0x1

    :goto_0
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    sget-object v1, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->vlcTab:[[[B

    aget-object v1, v1, p1

    invoke-virtual {p0, v4}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v2

    aget-object v1, v1, v2

    aget-byte v2, v1, v5

    int-to-short v2, v2

    if-nez v2, :cond_8

    invoke-static {v0, v3, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->packCoeff(III)I

    move-result p0

    return p0

    :cond_8
    aget-byte v3, v1, v7

    aget-byte v4, v1, v6

    aget-byte v0, v1, v0

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    if-ge p2, v6, :cond_9

    sget-object p2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->MAX_LEVEL:[[[B

    aget-object p1, p2, p1

    aget-object p1, p1, v3

    aget-byte p1, p1, v4

    add-int/2addr v2, p1

    int-to-short v2, v2

    goto :goto_1

    :cond_9
    sget-object p2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->MAX_RUN:[[[B

    aget-object p1, p2, p1

    aget-object p1, p1, v3

    aget-byte p1, p1, v2

    add-int/2addr p1, v7

    add-int/2addr v4, p1

    :goto_1
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p0

    if-eqz p0, :cond_a

    neg-int v2, v2

    :cond_a
    invoke-static {v2, v4, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->packCoeff(III)I

    move-result p0

    return p0

    :cond_b
    invoke-virtual {p0, v6}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p2

    invoke-virtual {p0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    shl-int/lit8 v0, v0, 0x14

    shr-int/lit8 v0, v0, 0x14

    int-to-short v0, v0

    invoke-virtual {p0, v7}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-static {v0, p2, p1}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->packCoeff(III)I

    move-result p0

    return p0
.end method

.method static readDBQuant(Lorg/jcodec/common/io/BitReader;)I
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, -0x2

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method static readDCDif(Lorg/jcodec/common/io/BitReader;I)S
    .locals 1

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    add-int/lit8 v0, p1, -0x1

    shr-int v0, p0, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    shl-int p1, v0, p1

    sub-int/2addr p1, v0

    xor-int/2addr p0, p1

    mul-int/lit8 p0, p0, -0x1

    int-to-short p0, p0

    return p0

    :cond_0
    int-to-short p0, p0

    return p0
.end method

.method static readDCSizeChrom(Lorg/jcodec/common/io/BitReader;)I
    .locals 3

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v1

    :goto_0
    const/4 v2, 0x2

    if-le v0, v2, :cond_1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    return v0

    :cond_0
    shr-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    rsub-int/lit8 p0, p0, 0x3

    return p0
.end method

.method static readDCSizeLum(Lorg/jcodec/common/io/BitReader;)I
    .locals 4

    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v1

    :goto_0
    const/4 v2, 0x3

    const/4 v3, 0x1

    if-le v0, v2, :cond_1

    if-ne v1, v3, :cond_0

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    add-int/2addr v0, v3

    return v0

    :cond_0
    shr-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DC_LUM_TAB:[[I

    aget-object v0, v0, v1

    aget v0, v0, v3

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    sget-object p0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->DC_LUM_TAB:[[I

    aget-object p0, p0, v1

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method static readInterBlockH263(Lorg/jcodec/common/io/BitReader;[SII)V
    .locals 7

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object p2, v0, p2

    shl-int/lit8 v0, p3, 0x1

    and-int/lit8 v1, p3, 0x1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p3, p3, -0x1

    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_1
    invoke-static {p0, v1, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCoeffs(Lorg/jcodec/common/io/BitReader;ZZ)I

    move-result v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->level(I)I

    move-result v4

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->run(I)I

    move-result v5

    add-int/2addr v2, v5

    and-int/lit8 v5, v2, -0x40

    if-eqz v5, :cond_2

    const-string p0, "invalid run or index"

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    goto :goto_4

    :cond_2
    if-gez v4, :cond_4

    mul-int v4, v4, v0

    sub-int/2addr v4, p3

    aget-short v5, p2, v2

    const/16 v6, -0x800

    if-lt v4, v6, :cond_3

    goto :goto_1

    :cond_3
    const/16 v4, -0x800

    :goto_1
    int-to-short v4, v4

    aput-short v4, p1, v5

    goto :goto_3

    :cond_4
    mul-int v4, v4, v0

    add-int/2addr v4, p3

    aget-short v5, p2, v2

    const/16 v6, 0x7ff

    if-gt v4, v6, :cond_5

    goto :goto_2

    :cond_5
    const/16 v4, 0x7ff

    :goto_2
    int-to-short v4, v4

    aput-short v4, p1, v5

    :goto_3
    add-int/lit8 v2, v2, 0x1

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->last(I)I

    move-result v3

    if-eqz v3, :cond_1

    :goto_4
    return-void
.end method

.method static readInterBlockMPEG(Lorg/jcodec/common/io/BitReader;[SII[S)V
    .locals 7

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object p2, v0, p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_0
    invoke-static {p0, v0, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCoeffs(Lorg/jcodec/common/io/BitReader;ZZ)I

    move-result v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->level(I)I

    move-result v4

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->run(I)I

    move-result v5

    add-int/2addr v1, v5

    and-int/lit8 v5, v1, -0x40

    if-eqz v5, :cond_1

    const-string p0, "invalid run or index"

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    goto :goto_3

    :cond_1
    if-gez v4, :cond_3

    neg-int v4, v4

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    aget-short v5, p2, v1

    aget-short v6, p4, v5

    mul-int v4, v4, v6

    mul-int v4, v4, p3

    shr-int/lit8 v4, v4, 0x4

    const/16 v6, 0x800

    if-gt v4, v6, :cond_2

    neg-int v4, v4

    goto :goto_0

    :cond_2
    const/16 v4, -0x800

    :goto_0
    int-to-short v4, v4

    aput-short v4, p1, v5

    goto :goto_2

    :cond_3
    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    aget-short v5, p2, v1

    aget-short v6, p4, v5

    mul-int v4, v4, v6

    mul-int v4, v4, p3

    shr-int/lit8 v4, v4, 0x4

    const/16 v6, 0x7ff

    if-gt v4, v6, :cond_4

    goto :goto_1

    :cond_4
    const/16 v4, 0x7ff

    :goto_1
    int-to-short v4, v4

    aput-short v4, p1, v5

    :goto_2
    aget-short v4, p2, v1

    aget-short v4, p1, v4

    xor-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->last(I)I

    move-result v3

    if-eqz v3, :cond_0

    :goto_3
    and-int/lit8 p0, v2, 0x1

    if-nez p0, :cond_5

    const/16 p0, 0x3f

    aget-short p2, p1, p0

    xor-int/lit8 p2, p2, 0x1

    int-to-short p2, p2

    aput-short p2, p1, p0

    :cond_5
    return-void
.end method

.method static readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 8

    iget v0, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget-boolean v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->alternateVerticalScan:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x6

    if-ge v3, v4, :cond_3

    iget-object v4, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->block:[[S

    aget-object v4, v4, v3

    invoke-static {v4, v2}, Ljava/util/Arrays;->fill([SS)V

    iget v5, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    rsub-int/lit8 v6, v3, 0x5

    const/4 v7, 0x1

    shl-int v6, v7, v6

    and-int/2addr v5, v6

    if-eqz v5, :cond_2

    iget-boolean v5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantType:Z

    if-eqz v5, :cond_1

    iget-object v5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interMpegQuantMatrix:[S

    invoke-static {p0, v4, v1, v0, v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterBlockMPEG(Lorg/jcodec/common/io/BitReader;[SII[S)V

    goto :goto_2

    :cond_1
    invoke-static {p0, v4, v1, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterBlockH263(Lorg/jcodec/common/io/BitReader;[SII)V

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method static readInterModeCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;ILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 18

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move-object/from16 v14, p3

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    const/4 v15, 0x3

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v9, 0x0

    if-nez v0, :cond_11

    iput-boolean v10, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->coded:Z

    invoke-static/range {p0 .. p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMcbpcInter(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    and-int/lit8 v1, v0, 0x7

    iput v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v1, 0x4

    ushr-int/2addr v0, v1

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eq v2, v15, :cond_1

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-eqz v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v3

    iput-boolean v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredFlag:Z

    :cond_2
    iput-boolean v9, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mcsel:Z

    invoke-static {v12, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCbpy(Lorg/jcodec/common/io/BitReader;Z)I

    move-result v3

    shl-int/2addr v3, v11

    or-int/2addr v0, v3

    iput v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eq v0, v10, :cond_3

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v0, v1, :cond_5

    :cond_3
    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->DQUANT_TABLE:[I

    invoke-virtual {v12, v11}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    aget v0, v0, v1

    iget v1, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    add-int/2addr v1, v0

    iput v1, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    iget v0, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    const/16 v1, 0x1f

    if-le v0, v1, :cond_4

    iput v1, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    goto :goto_2

    :cond_4
    iget v0, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    if-ge v0, v10, :cond_5

    iput v10, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    :cond_5
    :goto_2
    iget v0, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    iput v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget-boolean v0, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz v0, :cond_9

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    if-nez v0, :cond_6

    if-eqz v2, :cond_7

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldDCT:Z

    :cond_7
    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz v0, :cond_8

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v0, v10, :cond_9

    :cond_8
    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    iget-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-eqz v0, :cond_9

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldForTop:Z

    invoke-virtual/range {p0 .. p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    iput-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldForBottom:Z

    :cond_9
    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz v0, :cond_b

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eq v0, v10, :cond_b

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v0, v11, :cond_a

    goto :goto_3

    :cond_a
    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v9

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v10

    iget-object v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v11

    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v15

    iput v9, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v9, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v9, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v9, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v9

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v10

    iget-object v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v11

    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v15

    iput v9, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v9, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v9, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v9, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCoeffIntra(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto/16 :goto_6

    :cond_b
    :goto_3
    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-eqz v0, :cond_d

    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v0, v10, :cond_c

    goto :goto_4

    :cond_c
    iget v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v0, v11, :cond_f

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    const/4 v4, 0x0

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v5, v0, v9

    iget v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    const/16 v16, 0x1

    move-object/from16 v10, p5

    const/16 v17, 0x2

    move-object/from16 v11, p7

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMV(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock$Vector;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    const/4 v4, 0x1

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v5, v0, v16

    iget v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMV(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock$Vector;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    const/4 v4, 0x2

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v5, v0, v17

    iget v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMV(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock$Vector;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    const/4 v4, 0x3

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v5, v0, v15

    iget v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMV(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock$Vector;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto/16 :goto_5

    :cond_d
    :goto_4
    const/16 v16, 0x1

    const/16 v17, 0x2

    iget-boolean v0, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz v0, :cond_e

    iget-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-eqz v0, :cond_e

    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    const/4 v4, 0x0

    iget v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v5, p3

    move/from16 v6, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p7

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVInterlaced(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto :goto_5

    :cond_e
    iget v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    const/4 v4, 0x0

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v5, v0, v9

    iget v7, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v6, p2

    move-object/from16 v8, p3

    const/4 v11, 0x0

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p7

    invoke-static/range {v0 .. v11}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMV(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock$Vector;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v16

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v17

    iget-object v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v15

    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v16

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v17

    iget-object v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v15

    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v4

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v3, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :cond_f
    :goto_5
    iget-boolean v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    if-nez v0, :cond_10

    invoke-static {v12, v13, v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto :goto_6

    :cond_10
    invoke-static {v12, v13, v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    goto :goto_6

    :cond_11
    const/4 v4, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x2

    const/16 v0, 0x10

    iput v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    iget v0, v13, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    iput v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v4

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v16

    iget-object v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v17

    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v15

    iput v4, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v4, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v4, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v4, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v4

    iget-object v1, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v16

    iget-object v2, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v17

    iget-object v3, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v15

    iput v4, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v4, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v4, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v4, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v4, v14, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    invoke-static {v12, v13, v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    :goto_6
    return-void
.end method

.method static readIntraBlock(Lorg/jcodec/common/io/BitReader;[SII)V
    .locals 4

    sget-object v0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object p2, v0, p2

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCoeffs(Lorg/jcodec/common/io/BitReader;ZZ)I

    move-result v0

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->level(I)I

    move-result v1

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->run(I)I

    move-result v2

    add-int/2addr p3, v2

    and-int/lit8 v2, p3, -0x40

    if-eqz v2, :cond_1

    const-string p0, "invalid run or index"

    invoke-static {p0}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    aget-short v2, p2, p3

    int-to-short v3, v1

    aput-short v3, p1, v2

    const/16 v2, -0x7ff

    if-lt v1, v2, :cond_2

    const/16 v2, 0x7ff

    if-le v1, v2, :cond_3

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "intra_overflow: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/common/logging/Logger;->error(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 p3, p3, 0x1

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->last(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void
.end method

.method static readIntraMode(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 10

    :goto_0
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->checkResyncMarker(Lorg/jcodec/common/io/BitReader;I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    move-object v4, p1

    invoke-static/range {v3 .. v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readVideoPacketHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IZZZ)I

    move-result v1

    iput v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    iget v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    iget v3, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    rem-int/2addr v1, v3

    iput v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    iget v3, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    div-int/2addr v1, v3

    iput v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    :cond_1
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMcbpcIntra(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    and-int/lit8 v3, v1, 0x7

    iput v3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/4 v3, 0x4

    ushr-int/2addr v1, v3

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v4

    iput-boolean v4, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->acpredFlag:Z

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCbpy(Lorg/jcodec/common/io/BitReader;Z)I

    move-result v4

    const/4 v5, 0x2

    shl-int/2addr v4, v5

    or-int/2addr v1, v4

    iput v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    iget v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    if-ne v1, v3, :cond_3

    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    sget-object v3, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->DQUANT_TABLE:[I

    invoke-virtual {p0, v5}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    aget v3, v3, v4

    add-int/2addr v1, v3

    iput v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    const/16 v3, 0x1f

    if-le v1, v3, :cond_2

    iput v3, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    goto :goto_1

    :cond_2
    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    if-ge v1, v2, :cond_3

    iput v2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    :cond_3
    :goto_1
    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    iput v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    iget-object v1, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v1, v1, v0

    iget-object v3, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v3, v3, v0

    iget-object v4, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v4, v4, v2

    iget-object v6, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v6, v2

    iget-object v6, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v6, v6, v5

    iget-object v7, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v5, v7, v5

    iget-object v7, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    const/4 v8, 0x3

    aget-object v7, v7, v8

    iget-object v9, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v8, v9, v8

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v0, v5, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v0, v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v0, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v0, v4, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v0, v3, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-boolean p1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->interlacing:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p0

    iput-boolean p0, p2, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldDCT:Z

    :cond_4
    return-void
.end method

.method static readMBType(Lorg/jcodec/common/io/BitReader;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-gt v0, v1, :cond_1

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static readMV(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock$Vector;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p5

    move/from16 v2, p6

    add-int/lit8 v3, v2, -0x1

    const/4 v4, 0x1

    shl-int v3, v4, v3

    mul-int/lit8 v5, v3, 0x20

    sub-int/2addr v5, v4

    mul-int/lit8 v4, v3, -0x20

    mul-int/lit8 v3, v3, 0x40

    move-object/from16 v6, p1

    move/from16 v7, p7

    move/from16 v8, p2

    move/from16 v9, p3

    move/from16 v10, p4

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    move-object/from16 v13, p10

    move-object/from16 v14, p11

    invoke-static/range {v6 .. v14}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getPMV2(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIIILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    move-result-object v6

    new-instance v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v7}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v8

    iput v8, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v2, v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v2

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v2, v6, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v0, v2

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-ge v0, v4, :cond_0

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v3

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_0

    :cond_0
    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-le v0, v5, :cond_1

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    sub-int/2addr v0, v3

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    :cond_1
    :goto_0
    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-ge v0, v4, :cond_2

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v0, v3

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    goto :goto_1

    :cond_2
    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-le v0, v5, :cond_3

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    sub-int/2addr v0, v3

    iput v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :cond_3
    :goto_1
    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v0, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    return-void
.end method

.method static readMVComponent(Lorg/jcodec/common/io/BitReader;I)I
    .locals 3

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    shl-int v1, v0, p1

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVData(Lorg/jcodec/common/io/BitReader;)I

    move-result v2

    if-eq v1, v0, :cond_2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    sub-int/2addr p1, v0

    mul-int p1, p1, v1

    add-int/2addr p1, p0

    add-int/2addr p1, v0

    if-gez v2, :cond_1

    neg-int p1, p1

    :cond_1
    return p1

    :cond_2
    :goto_0
    return v2
.end method

.method static readMVData(Lorg/jcodec/common/io/BitReader;)I
    .locals 4

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v0

    const/16 v2, 0x200

    if-lt v0, v2, :cond_1

    sget-object v2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->TMNMV_TAB_0:[[I

    shr-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, -0x2

    aget-object v0, v2, v0

    goto :goto_0

    :cond_1
    const/16 v2, 0x80

    if-lt v0, v2, :cond_2

    sget-object v2, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->TMNMV_TAB_1:[[I

    shr-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x20

    aget-object v0, v2, v0

    goto :goto_0

    :cond_2
    const/4 v2, 0x4

    if-ge v0, v2, :cond_3

    return v1

    :cond_3
    sget-object v3, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->TMNMV_TAB_2:[[I

    sub-int/2addr v0, v2

    aget-object v0, v3, v0

    :goto_0
    const/4 v2, 0x1

    aget v2, v0, v2

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    aget p0, v0, v1

    return p0
.end method

.method private static readMVInterlaced(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IIILorg/jcodec/codecs/mpeg4/Macroblock;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p5

    move/from16 v2, p6

    add-int/lit8 v3, v2, -0x1

    const/4 v4, 0x1

    shl-int v3, v4, v3

    mul-int/lit8 v5, v3, 0x20

    sub-int/2addr v5, v4

    mul-int/lit8 v6, v3, -0x20

    mul-int/lit8 v3, v3, 0x40

    move-object/from16 v7, p1

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    invoke-static/range {v7 .. v12}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->getPMV2Interlaced(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;ILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    move-result-object v7

    new-instance v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v8}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    new-instance v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v9}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    new-instance v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v10}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    iget-boolean v11, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->fieldPred:Z

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v14, 0x2

    if-nez v11, :cond_4

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v9

    iput v9, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v2

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v0, v2

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-ge v0, v6, :cond_0

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v3

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_0

    :cond_0
    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-le v0, v5, :cond_1

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    sub-int/2addr v0, v3

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    :cond_1
    :goto_0
    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-ge v0, v6, :cond_2

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v0, v3

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    goto :goto_1

    :cond_2
    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-le v0, v5, :cond_3

    iget v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    sub-int/2addr v0, v3

    iput v0, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :cond_3
    :goto_1
    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget-object v3, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object v8, v1, v12

    aput-object v8, v3, v14

    aput-object v8, v2, v4

    aput-object v8, v0, v13

    goto/16 :goto_6

    :cond_4
    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v8

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v8

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v11, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v8, v11

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v11, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    div-int/2addr v11, v14

    add-int/2addr v8, v11

    mul-int/lit8 v8, v8, 0x2

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-ge v8, v6, :cond_5

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v8, v3

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_2

    :cond_5
    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-le v8, v5, :cond_6

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    sub-int/2addr v8, v3

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    :cond_6
    :goto_2
    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-ge v8, v6, :cond_7

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v8, v3

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    goto :goto_3

    :cond_7
    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-le v8, v5, :cond_8

    iget v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    sub-int/2addr v8, v3

    iput v8, v9, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :cond_8
    :goto_3
    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v8

    iput v8, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    invoke-static {p0, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readMVComponent(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v2

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    div-int/2addr v2, v14

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x2

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-ge v0, v6, :cond_9

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v3

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_4

    :cond_9
    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    if-le v0, v5, :cond_a

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    sub-int/2addr v0, v3

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    :cond_a
    :goto_4
    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-ge v0, v6, :cond_b

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v0, v3

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    goto :goto_5

    :cond_b
    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    if-le v0, v5, :cond_c

    iget v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    sub-int/2addr v0, v3

    iput v0, v10, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :cond_c
    :goto_5
    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object v9, v0, v13

    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aput-object v10, v0, v4

    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v14

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v12

    iput v13, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v13, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v14

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v12

    iput v13, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v13, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v4

    iget v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    add-int/2addr v0, v2

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvsAvg:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    shr-int/lit8 v3, v0, 0x1

    and-int/2addr v0, v4

    or-int/2addr v0, v3

    iput v0, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iget-object v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v0, v0, v13

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iget-object v2, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvs:[Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    aget-object v2, v2, v4

    iget v2, v2, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    add-int/2addr v0, v2

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg4/Macroblock;->mvsAvg:Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    shr-int/lit8 v2, v0, 0x1

    and-int/2addr v0, v4

    or-int/2addr v0, v2

    iput v0, v1, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    :goto_6
    return-void
.end method

.method static readMatrix(Lorg/jcodec/common/io/BitReader;[S)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    sget-object v4, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object v4, v4, v0

    add-int/lit8 v5, v2, 0x1

    aget-short v2, v4, v2

    int-to-short v4, v3

    aput-short v4, p1, v2

    const/16 v2, 0x40

    if-eqz v3, :cond_1

    if-lt v5, v2, :cond_0

    goto :goto_1

    :cond_0
    move v1, v3

    move v2, v5

    goto :goto_0

    :cond_1
    :goto_1
    add-int/lit8 v5, v5, -0x1

    :goto_2
    if-ge v5, v2, :cond_2

    sget-object p0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->SCAN_TABLES:[[S

    aget-object p0, p0, v0

    add-int/lit8 v3, v5, 0x1

    aget-short p0, p0, v5

    int-to-short v4, v1

    aput-short v4, p1, p0

    move v5, v3

    goto :goto_2

    :cond_2
    return-void
.end method

.method static readMcbpcInter(Lorg/jcodec/common/io/BitReader;)I
    .locals 3

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v0

    const/16 v1, 0x100

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sget-object v1, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->MCBPC_INTER_TABLE:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    sget-object p0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->MCBPC_INTER_TABLE:[[I

    aget-object p0, p0, v0

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method static readMcbpcIntra(Lorg/jcodec/common/io/BitReader;)I
    .locals 3

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v0

    shr-int/lit8 v0, v0, 0x3

    sget-object v1, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->MCBPC_INTRA_TABLE:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    sget-object p0, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->MCBPC_INTRA_TABLE:[[I

    aget-object p0, p0, v0

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method static readVideoPacketHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IZZZ)I
    .locals 5

    add-int/lit8 p2, p2, 0x11

    iget v0, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    mul-int v0, v0, v1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {v0}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->align()I

    invoke-virtual {p0, p2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    iget p2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p2

    if-eqz p2, :cond_1

    iget v2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-eq v2, v1, :cond_1

    const/16 v2, 0xd

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    iget v2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    iget v2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quantBits:I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    iput v2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    :cond_2
    iget v2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-nez v2, :cond_3

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p2

    :cond_3
    const/4 v2, 0x3

    if-eqz p2, :cond_c

    :goto_1
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    iget p2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    if-eqz p2, :cond_5

    iget p2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    invoke-virtual {p0, p2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_5
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    invoke-virtual {p0, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p2

    iget v4, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eqz v4, :cond_6

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    if-eqz p2, :cond_6

    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_6
    iget v4, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-eq v4, v3, :cond_c

    if-eqz p5, :cond_7

    sget-object p5, Lorg/jcodec/codecs/mpeg4/MPEG4Consts;->INTRA_DC_THRESHOLD_TABLE:[I

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v4

    aget p5, p5, v4

    iput p5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraDCThreshold:I

    :cond_7
    iget p5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteEnable:I

    if-ne p5, v3, :cond_8

    if-ne p2, v2, :cond_8

    iget p5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->spriteWarpingPoints:I

    :cond_8
    iget-boolean p5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->reducedResolutionEnable:Z

    if-eqz p5, :cond_a

    iget p5, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->shape:I

    if-nez p5, :cond_a

    if-eq p2, v1, :cond_9

    if-nez p2, :cond_a

    :cond_9
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_a
    if-eqz p2, :cond_b

    if-eqz p3, :cond_b

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p3

    iput p3, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeForward:I

    :cond_b
    if-ne p2, v3, :cond_c

    if-eqz p4, :cond_c

    invoke-virtual {p0, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p2

    iput p2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeBackward:I

    :cond_c
    iget-boolean p2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->newPredEnable:Z

    if-eqz p2, :cond_e

    iget p2, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    add-int/2addr p2, v2

    const/16 p3, 0xf

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readBool()Z

    move-result p2

    if-eqz p2, :cond_d

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->timeIncrementBits:I

    add-int/2addr p1, v2

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_d
    invoke-virtual {p0, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :cond_e
    return v0
.end method

.method static run(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static selectCand(III)I
    .locals 3

    sub-int v0, p0, p1

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->neg(I)I

    move-result v1

    sub-int v2, p0, p2

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->neg(I)I

    move-result v2

    sub-int p2, p1, p2

    invoke-static {p2}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->neg(I)I

    move-result p2

    add-int/2addr v0, p2

    sub-int/2addr v0, v2

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->neg(I)I

    move-result v0

    sub-int/2addr p1, p0

    add-int/2addr p1, v0

    add-int/2addr p1, v1

    sub-int/2addr p1, p2

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->neg(I)I

    move-result p1

    sub-int/2addr p0, v1

    add-int/2addr p0, p1

    return p0
.end method
