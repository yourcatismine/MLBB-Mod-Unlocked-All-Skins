.class public Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "MPEG4Decoder.java"


# static fields
.field public static final B_VOP:I = 0x2

.field public static final I_VOP:I = 0x0

.field public static final N_VOP:I = 0x4

.field public static final P_VOP:I = 0x1

.field public static final S_VOP:I = 0x3


# instance fields
.field private ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

.field private mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

.field private prevMBs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

.field private refs:[Lorg/jcodec/common/model/Picture;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/jcodec/common/model/Picture;

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->refs:[Lorg/jcodec/common/model/Picture;

    return-void
.end method

.method private decodeBFrame(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[[BIII)Lorg/jcodec/common/model/Picture;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v11, p5

    move/from16 v12, p6

    new-instance v13, Lorg/jcodec/common/model/Picture;

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    shl-int/lit8 v2, v1, 0x4

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v3, v1, 0x4

    const/4 v5, 0x0

    move-object v1, v5

    check-cast v1, [[B

    sget-object v6, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    const/4 v7, 0x0

    new-instance v8, Lorg/jcodec/common/model/Rect;

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    iget v4, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    const/4 v14, 0x0

    invoke-direct {v8, v14, v14, v1, v4}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v1, v13

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v8}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    new-instance v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v15}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    new-instance v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;

    invoke-direct {v8}, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget v2, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    if-ge v1, v2, :cond_7

    iput v14, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v14, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v14, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v14, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    const/4 v2, 0x0

    :goto_1
    iget v3, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    if-ge v2, v3, :cond_6

    iget-object v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    iget v4, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v4, v4, v1

    add-int/2addr v4, v2

    aget-object v7, v3, v4

    iget-object v3, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->prevMBs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    iget v4, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v4, v4, v1

    add-int/2addr v4, v2

    aget-object v6, v3, v4

    if-le v11, v12, :cond_0

    move v3, v11

    goto :goto_2

    :cond_0
    move v3, v12

    :goto_2
    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-static {v9, v3}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->checkResyncMarker(Lorg/jcodec/common/io/BitReader;I)Z

    move-result v5

    if-eqz v5, :cond_4

    if-eqz v11, :cond_1

    const/4 v5, 0x1

    goto :goto_3

    :cond_1
    const/4 v5, 0x0

    :goto_3
    if-eqz v12, :cond_2

    const/16 v16, 0x1

    goto :goto_4

    :cond_2
    const/16 v16, 0x0

    :goto_4
    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraDCThreshold:I

    if-eqz v1, :cond_3

    const/16 v17, 0x1

    goto :goto_5

    :cond_3
    const/16 v17, 0x0

    :goto_5
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v4, v5

    move/from16 v5, v16

    move-object/from16 v18, v6

    move/from16 v6, v17

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readVideoPacketHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IZZZ)I

    move-result v1

    iget v2, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    rem-int v2, v1, v2

    iget v3, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    div-int/2addr v1, v3

    iput v14, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v14, v15, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    iput v14, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->y:I

    iput v14, v8, Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;->x:I

    goto :goto_6

    :cond_4
    move-object/from16 v18, v6

    :goto_6
    move v6, v1

    move v5, v2

    iput v5, v7, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iput v6, v7, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    move/from16 v4, p4

    iput v4, v7, Lorg/jcodec/codecs/mpeg4/Macroblock;->quant:I

    move-object/from16 v3, v18

    iget v1, v3, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    const/16 v2, 0x10

    if-ne v1, v2, :cond_5

    iput v14, v7, Lorg/jcodec/codecs/mpeg4/Macroblock;->cbp:I

    const/4 v1, 0x3

    iput v1, v7, Lorg/jcodec/codecs/mpeg4/Macroblock;->mode:I

    invoke-static {v9, v10, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget-object v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->refs:[Lorg/jcodec/common/model/Picture;

    const/4 v7, 0x1

    const/16 v16, 0x1

    move-object/from16 v1, p2

    move-object/from16 v18, v3

    move/from16 v4, p5

    move v14, v5

    move v5, v7

    move v7, v6

    move/from16 v6, v16

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IIZ)V

    move-object/from16 v6, v18

    invoke-static {v13, v6, v14, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->putPix(Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;II)V

    move v1, v7

    move-object/from16 v18, v8

    goto :goto_7

    :cond_5
    move v14, v5

    move v5, v6

    move-object v6, v3

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p5

    move/from16 v4, p6

    move v9, v5

    move-object v5, v7

    move/from16 v16, v9

    move-object v9, v7

    move-object v7, v15

    move-object/from16 v18, v8

    invoke-static/range {v1 .. v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readBi(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;Lorg/jcodec/codecs/mpeg4/Macroblock$Vector;)V

    iget-object v1, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->refs:[Lorg/jcodec/common/model/Picture;

    invoke-static {v10, v1, v11, v12, v9}, Lorg/jcodec/codecs/mpeg4/MPEG4BiRenderer;->renderBi(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;IILorg/jcodec/codecs/mpeg4/Macroblock;)V

    move/from16 v1, v16

    invoke-static {v13, v9, v14, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->putPix(Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;II)V

    :goto_7
    add-int/lit8 v2, v14, 0x1

    move-object/from16 v9, p1

    move-object/from16 v8, v18

    const/4 v14, 0x0

    goto/16 :goto_1

    :cond_6
    move-object/from16 v18, v8

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v9, p1

    const/4 v14, 0x0

    goto/16 :goto_0

    :cond_7
    return-object v13
.end method

.method private decodeIFrame(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[[B)Lorg/jcodec/common/model/Picture;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p2

    new-instance v6, Lorg/jcodec/common/model/Picture;

    iget v1, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    shl-int/lit8 v9, v1, 0x4

    iget v1, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v10, v1, 0x4

    const/4 v12, 0x0

    move-object v1, v12

    check-cast v1, [[B

    sget-object v13, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    const/4 v14, 0x0

    new-instance v15, Lorg/jcodec/common/model/Rect;

    iget v1, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    iget v2, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    const/4 v5, 0x0

    invoke-direct {v15, v5, v5, v1, v2}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v8, v6

    move-object/from16 v11, p3

    invoke-direct/range {v8 .. v15}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    if-ge v1, v3, :cond_4

    const/4 v3, 0x0

    :goto_1
    iget v4, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    if-ge v3, v4, :cond_3

    iget-object v4, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    iget v8, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v8, v8, v1

    add-int/2addr v8, v3

    aget-object v8, v4, v8

    invoke-virtual {v8, v3, v1, v2}, Lorg/jcodec/codecs/mpeg4/Macroblock;->reset(III)V

    move-object/from16 v9, p1

    invoke-static {v9, v7, v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readIntraMode(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget v4, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v1, v1, v4

    add-int/2addr v1, v3

    iget v4, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int v4, v1, v4

    add-int/lit8 v1, v1, -0x1

    iget v10, v7, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int v10, v1, v10

    const/4 v11, 0x0

    if-lt v4, v2, :cond_0

    iget-object v12, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v4, v12, v4

    goto :goto_2

    :cond_0
    move-object v4, v11

    :goto_2
    if-lt v10, v2, :cond_1

    iget-object v12, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v10, v12, v10

    goto :goto_3

    :cond_1
    move-object v10, v11

    :goto_3
    if-lez v3, :cond_2

    if-lt v1, v2, :cond_2

    iget-object v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v1, v2, v1

    move-object v11, v1

    :cond_2
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v8

    const/4 v12, 0x0

    move-object v5, v11

    move-object v11, v6

    move-object v6, v10

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readCoeffIntra(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget v1, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->x:I

    iget v2, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->y:I

    iget v3, v8, Lorg/jcodec/codecs/mpeg4/Macroblock;->bound:I

    invoke-static {v8, v7}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderIntra(Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;)V

    invoke-static {v11, v8, v1, v2}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->putPix(Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;II)V

    add-int/lit8 v1, v1, 0x1

    move-object v6, v11

    const/4 v5, 0x0

    move/from16 v16, v3

    move v3, v1

    move v1, v2

    move/from16 v2, v16

    goto :goto_1

    :cond_3
    move-object/from16 v9, p1

    move-object v11, v6

    const/4 v12, 0x0

    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x0

    goto :goto_0

    :cond_4
    move-object v11, v6

    return-object v11
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readFromHeaders(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    const/16 v1, 0x140

    const/16 v2, 0x64

    const/16 v3, 0x32

    if-le v0, v1, :cond_1

    iget v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    const/16 v1, 0x500

    if-ge v0, v1, :cond_1

    const/16 v0, 0x64

    goto :goto_0

    :cond_1
    const/16 v0, 0x32

    :goto_0
    iget v1, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    const/16 v4, 0xf0

    if-le v1, v4, :cond_2

    iget p0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    const/16 v1, 0x2d0

    if-ge p0, v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v2, 0x32

    :goto_1
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public static putPix(Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;II)V
    .locals 10

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    shl-int/lit8 v2, p3, 0x4

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v3

    mul-int v2, v2, v3

    shl-int/lit8 v3, p2, 0x4

    add-int/2addr v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x10

    if-ge v3, v5, :cond_1

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_0

    add-int v7, v2, v6

    iget-object v8, p1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v8, v8, v0

    aget-byte v8, v8, v4

    aput-byte v8, v1, v7

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v5

    add-int/2addr v2, v5

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_2
    const/4 v2, 0x3

    if-ge v1, v2, :cond_4

    invoke-virtual {p0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    shl-int/lit8 v4, p3, 0x3

    invoke-virtual {p0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    mul-int v4, v4, v5

    shl-int/lit8 v2, p2, 0x3

    add-int/2addr v4, v2

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_3
    const/16 v6, 0x8

    if-ge v2, v6, :cond_3

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v6, :cond_2

    add-int v8, v4, v7

    iget-object v9, p1, Lorg/jcodec/codecs/mpeg4/Macroblock;->pred:[[B

    aget-object v9, v9, v1

    aget-byte v9, v9, v5

    aput-byte v9, v3, v8

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v6

    add-int/2addr v4, v6

    goto :goto_3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method


# virtual methods
.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 10

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    if-nez v0, :cond_0

    new-instance v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;-><init>()V

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readHeaders(Ljava/nio/ByteBuffer;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    const/4 v2, 0x0

    iput v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->intraDCThreshold:I

    iput v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeBackward:I

    iput v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeForward:I

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p1

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readVOPHeader(Lorg/jcodec/common/io/BitReader;)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    iget-object v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v3, v3, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    mul-int v0, v0, v3

    new-array v0, v0, [Lorg/jcodec/codecs/mpeg4/Macroblock;

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    const/4 v0, 0x0

    :goto_0
    iget-object v3, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    array-length v4, v3

    if-ge v0, v4, :cond_3

    new-instance v4, Lorg/jcodec/codecs/mpeg4/Macroblock;

    invoke-direct {v4}, Lorg/jcodec/codecs/mpeg4/Macroblock;-><init>()V

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_8

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v0, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->codingType:I

    const/4 v3, 0x1

    if-eqz v0, :cond_7

    if-eq v0, v3, :cond_6

    const/4 p2, 0x3

    if-eq v0, p2, :cond_5

    const/4 p2, 0x4

    if-eq v0, p2, :cond_4

    goto :goto_1

    :cond_4
    return-object v1

    :cond_5
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "GMC not supported."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v1, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeForward:I

    invoke-virtual {p0, p1, v0, p2, v1}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->decodePFrame(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[[BI)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    goto :goto_1

    :cond_7
    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    invoke-direct {p0, p1, v0, p2}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->decodeIFrame(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[[B)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    :goto_1
    iget-object p2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->refs:[Lorg/jcodec/common/model/Picture;

    aget-object v0, p2, v2

    aput-object v0, p2, v3

    aput-object v1, p2, v2

    iget-object p2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    iput-object p2, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->prevMBs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    goto :goto_2

    :cond_8
    iget-object v5, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v7, v5, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->quant:I

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v8, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeForward:I

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->ctx:Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    iget v9, v0, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->fcodeBackward:I

    move-object v3, p0

    move-object v4, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v9}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->decodeBFrame(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[[BIII)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    :goto_2
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->terminate()V

    return-object v1
.end method

.method decodePFrame(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[[BI)Lorg/jcodec/common/model/Picture;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget v11, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    iget v12, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    new-instance v13, Lorg/jcodec/common/model/Picture;

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    shl-int/lit8 v2, v1, 0x4

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbHeight:I

    shl-int/lit8 v3, v1, 0x4

    const/4 v5, 0x0

    move-object v1, v5

    check-cast v1, [[B

    sget-object v6, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    const/4 v7, 0x0

    new-instance v8, Lorg/jcodec/common/model/Rect;

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    iget v4, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    const/4 v14, 0x0

    invoke-direct {v8, v14, v14, v1, v4}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v1, v13

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v8}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, v12, :cond_7

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v11, :cond_6

    :goto_2
    const/16 v4, 0xa

    invoke-virtual {v9, v4}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_0

    invoke-virtual {v9, v4}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    goto :goto_2

    :cond_0
    add-int/lit8 v4, p4, -0x1

    invoke-static {v9, v4}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->checkResyncMarker(Lorg/jcodec/common/io/BitReader;I)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v8

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readVideoPacketHeader(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;IZZZ)I

    move-result v1

    rem-int v3, v1, v11

    div-int v2, v1, v11

    move v8, v1

    move v15, v2

    goto :goto_3

    :cond_1
    move v15, v1

    move v8, v2

    :goto_3
    move v6, v3

    iget v1, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v1, v1, v15

    add-int/2addr v1, v6

    iget v2, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int v2, v1, v2

    add-int/lit8 v3, v1, -0x1

    iget v4, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int v4, v3, v4

    add-int/2addr v1, v7

    iget v5, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int/2addr v1, v5

    if-lt v2, v8, :cond_2

    iget-object v5, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v2, v5, v2

    move-object v5, v2

    goto :goto_4

    :cond_2
    const/4 v5, 0x0

    :goto_4
    if-lt v4, v8, :cond_3

    iget-object v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v2, v2, v4

    move-object/from16 v16, v2

    goto :goto_5

    :cond_3
    const/16 v16, 0x0

    :goto_5
    if-lez v6, :cond_4

    if-lt v3, v8, :cond_4

    iget-object v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v2, v2, v3

    move-object/from16 v17, v2

    goto :goto_6

    :cond_4
    const/16 v17, 0x0

    :goto_6
    if-lt v1, v8, :cond_5

    iget v2, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    sub-int/2addr v2, v7

    if-ge v6, v2, :cond_5

    iget-object v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    aget-object v1, v2, v1

    move-object/from16 v18, v1

    goto :goto_7

    :cond_5
    const/16 v18, 0x0

    :goto_7
    iget-object v1, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->mbs:[Lorg/jcodec/codecs/mpeg4/Macroblock;

    iget v2, v10, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->mbWidth:I

    mul-int v2, v2, v15

    add-int/2addr v2, v6

    aget-object v7, v1, v2

    invoke-virtual {v7, v6, v15, v8}, Lorg/jcodec/codecs/mpeg4/Macroblock;->reset(III)V

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p4

    move-object v4, v7

    move v14, v6

    move-object/from16 v6, v17

    move-object/from16 p3, v7

    move-object/from16 v7, v16

    move/from16 v16, v8

    move-object/from16 v8, v18

    invoke-static/range {v1 .. v8}, Lorg/jcodec/codecs/mpeg4/MPEG4Bitstream;->readInterModeCoeffs(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;ILorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;Lorg/jcodec/codecs/mpeg4/Macroblock;)V

    iget-object v2, v0, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->refs:[Lorg/jcodec/common/model/Picture;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/mpeg4/MPEG4Renderer;->renderInter(Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;[Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;IIZ)V

    move-object/from16 v1, p3

    invoke-static {v13, v1, v14, v15}, Lorg/jcodec/codecs/mpeg4/MPEG4Decoder;->putPix(Lorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/mpeg4/Macroblock;II)V

    add-int/lit8 v3, v14, 0x1

    move v1, v15

    move/from16 v2, v16

    const/4 v14, 0x0

    goto/16 :goto_1

    :cond_6
    add-int/lit8 v1, v1, 0x1

    const/4 v14, 0x0

    goto/16 :goto_0

    :cond_7
    return-object v13
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->readFromHeaders(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Lorg/jcodec/common/model/Size;

    iget v1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->width:I

    iget p1, p1, Lorg/jcodec/codecs/mpeg4/MPEG4DecodingContext;->height:I

    invoke-direct {v0, v1, p1}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV420J:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, p1}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1
.end method
