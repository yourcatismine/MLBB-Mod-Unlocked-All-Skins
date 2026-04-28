.class public Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;
.super Ljava/lang/Object;
.source "MBEncoderI16x16.java"

# interfaces
.implements Lorg/jcodec/common/SaveRestore;


# static fields
.field private static DUMMY:[I


# instance fields
.field private cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

.field private leftRow:[[B

.field private topLine:[[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [I

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->DUMMY:[I

    return-void
.end method

.method public constructor <init>([Lorg/jcodec/codecs/h264/io/CAVLC;[[B[[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    iput-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    iput-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    return-void
.end method

.method private chroma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;ILorg/jcodec/common/model/Picture;)V
    .locals 20

    shl-int/lit8 v11, p2, 0x3

    shl-int/lit8 v12, p3, 0x3

    const/4 v13, 0x2

    new-array v0, v13, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, [[I

    new-array v0, v13, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, [[I

    new-array v0, v13, [I

    fill-array-data v0, :array_2

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, [[B

    new-array v0, v13, [I

    fill-array-data v0, :array_3

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, [[B

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v14

    move-object/from16 v3, v16

    move v5, v11

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->predictChroma(Lorg/jcodec/common/model/Picture;[[I[[BIII)V

    const/4 v4, 0x2

    move-object v2, v15

    move-object/from16 v3, v17

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->predictChroma(Lorg/jcodec/common/model/Picture;[[I[[BIII)V

    move-object/from16 v10, p0

    iget-object v0, v10, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    const/16 v18, 0x1

    aget-object v7, v0, v18

    aget-object v8, v0, v13

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v19, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object v5, v14

    move-object v6, v15

    move-object/from16 v10, v19

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaResidual(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;I[[I[[ILorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    aget-object v1, v0, v18

    const/4 v2, 0x1

    move-object/from16 v0, p0

    move v3, v11

    move v4, v12

    move-object/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->putChroma([BIII[[I[[B)V

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object v0

    aget-object v1, v0, v13

    const/4 v2, 0x2

    move-object/from16 v0, p0

    move-object v5, v15

    move-object/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->putChroma([BIII[[I[[B)V

    return-void

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x10
    .end array-data

    :array_2
    .array-data 4
        0x4
        0x10
    .end array-data

    :array_3
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private chromaPredBlk0(III[B)V
    .locals 3

    and-int/lit8 v0, p3, 0x7

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    iget-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p3, p3, p1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object p1, v2, p1

    invoke-direct {p0, p3, p1, v0, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredTwo([B[BII)I

    move-result p1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p1, p2, p1

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    iget-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object p1, p3, p1

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    array-length p2, p4

    if-ge v1, p2, :cond_3

    aget-byte p2, p4, v1

    add-int/2addr p2, p1

    int-to-byte p2, p2

    aput-byte p2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private chromaPredBlk1(III[B)V
    .locals 2

    and-int/lit8 v0, p3, 0x7

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    iget-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object p1, p3, p1

    add-int/lit8 p2, p2, 0x4

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p1, p2, p1

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    array-length p2, p4

    if-ge v1, p2, :cond_2

    aget-byte p2, p4, v1

    add-int/2addr p2, p1

    int-to-byte p2, p2

    aput-byte p2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private chromaPredBlk2(III[B)V
    .locals 2

    and-int/lit8 v0, p3, 0x7

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    iget-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p1, p2, p1

    add-int/lit8 v0, v0, 0x4

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    iget-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object p1, p3, p1

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    array-length p2, p4

    if-ge v1, p2, :cond_2

    aget-byte p2, p4, v1

    add-int/2addr p2, p1

    int-to-byte p2, p2

    aput-byte p2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private chromaPredBlk3(III[B)V
    .locals 3

    and-int/lit8 v0, p3, 0x7

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    iget-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p3, p3, p1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object p1, v2, p1

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 p2, p2, 0x4

    invoke-direct {p0, p3, p1, v0, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredTwo([B[BII)I

    move-result p1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p1, p2, p1

    add-int/lit8 v0, v0, 0x4

    invoke-direct {p0, p1, v0}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    iget-object p3, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object p1, p3, p1

    add-int/lit8 p2, p2, 0x4

    invoke-direct {p0, p1, p2}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredOne([BI)I

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    array-length p2, p4

    if-ge v1, p2, :cond_3

    aget-byte p2, p4, v1

    add-int/2addr p2, p1

    int-to-byte p2, p2

    aput-byte p2, p4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private final chromaPredOne([BI)I
    .locals 2

    aget-byte v0, p1, p2

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x3

    aget-byte p1, p1, p2

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x2

    shr-int/lit8 p1, v0, 0x2

    return p1
.end method

.method private final chromaPredTwo([B[BII)I
    .locals 2

    aget-byte v0, p1, p3

    add-int/lit8 v1, p3, 0x1

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 v1, p3, 0x2

    aget-byte v1, p1, v1

    add-int/2addr v0, v1

    add-int/lit8 p3, p3, 0x3

    aget-byte p1, p1, p3

    add-int/2addr v0, p1

    aget-byte p1, p2, p4

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x1

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p1, p4, 0x2

    aget-byte p1, p2, p1

    add-int/2addr v0, p1

    add-int/lit8 p4, p4, 0x3

    aget-byte p1, p2, p4

    add-int/2addr v0, p1

    add-int/lit8 v0, v0, 0x4

    shr-int/lit8 p1, v0, 0x3

    return p1
.end method

.method public static chromaResidual(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;I[[I[[ILorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/io/CAVLC;Lorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V
    .locals 16

    move/from16 v11, p4

    invoke-static/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->transformChroma([[I)V

    invoke-static/range {p6 .. p6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->transformChroma([[I)V

    invoke-static/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->extractDC([[I)[I

    move-result-object v12

    invoke-static/range {p6 .. p6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->extractDC([[I)[I

    move-result-object v13

    shl-int/lit8 v14, p1, 0x1

    shl-int/lit8 v15, p2, 0x1

    move-object/from16 v0, p7

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move v5, v14

    move v6, v15

    move-object v7, v12

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    invoke-static/range {v0 .. v9}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->writeDC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;III[ILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V

    move-object/from16 v0, p8

    move-object v7, v13

    invoke-static/range {v0 .. v9}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->writeDC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;III[ILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V

    sget-object v10, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->DUMMY:[I

    move-object/from16 v0, p7

    move v4, v14

    move v5, v15

    move-object/from16 v6, p5

    move/from16 v7, p4

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->writeAC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;II[[IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I)V

    sget-object v10, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->DUMMY:[I

    move-object/from16 v0, p8

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->writeAC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;II[[IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I)V

    move-object/from16 v0, p5

    invoke-static {v12, v0, v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->restorePlane([I[[II)V

    move-object/from16 v0, p6

    invoke-static {v13, v0, v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->restorePlane([I[[II)V

    return-void
.end method

.method private static extractDC([[I)[I
    .locals 5

    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget-object v3, p0, v2

    aget v4, v3, v1

    aput v4, v0, v2

    aput v1, v3, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private luma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;ILorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/CAVLC;)V
    .locals 17

    shl-int/lit8 v5, p2, 0x4

    shl-int/lit8 v6, p3, 0x4

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, [[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, [[B

    move-object/from16 v13, p0

    invoke-direct {v13, v5, v6, v12}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->lumaDCPred(II[[B)V

    const/4 v2, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v3, v11

    move-object v4, v12

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->transform(Lorg/jcodec/common/model/Picture;I[[I[[BII)V

    invoke-static {v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->extractDC([[I)[I

    move-result-object v14

    shl-int/lit8 v10, p2, 0x2

    shl-int/lit8 v15, p3, 0x2

    sget-object v8, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    move-object/from16 v0, p7

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    move v5, v10

    move v6, v15

    move-object v7, v14

    invoke-static/range {v0 .. v9}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->writeDC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;III[ILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V

    sget-object v8, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v9, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    sget-object v16, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->DUMMY:[I

    move v4, v10

    move v5, v15

    move-object v6, v11

    move/from16 v7, p5

    move-object/from16 v10, v16

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->writeAC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;II[[IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I)V

    move/from16 v0, p5

    invoke-static {v14, v11, v0}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->restorePlane([I[[II)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, v11

    if-ge v1, v2, :cond_0

    move-object/from16 v2, p6

    invoke-virtual {v2, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    aget-object v4, v11, v1

    aget-object v5, v12, v1

    const/4 v6, 0x4

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    aget v7, v7, v1

    sget-object v8, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    aget v8, v8, v1

    const/4 v9, 0x4

    const/4 v10, 0x4

    invoke-static/range {v3 .. v10}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void

    :array_0
    .array-data 4
        0x10
        0x10
    .end array-data

    :array_1
    .array-data 4
        0x10
        0x10
    .end array-data
.end method

.method private lumaDCPred(II[[B)V
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    if-nez p2, :cond_1

    iget-object p1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object p1, p1, v0

    invoke-static {p1}, Lorg/jcodec/common/ArrayUtil;->sumByte([B)I

    move-result p1

    :goto_0
    add-int/lit8 p1, p1, 0x8

    shr-int/lit8 p1, p1, 0x4

    goto :goto_1

    :cond_1
    const/16 p2, 0x10

    if-nez p1, :cond_2

    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object v1, v1, v0

    invoke-static {v1, p1, p2}, Lorg/jcodec/common/ArrayUtil;->sumByte3([BII)I

    move-result p1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->leftRow:[[B

    aget-object v1, v1, v0

    invoke-static {v1}, Lorg/jcodec/common/ArrayUtil;->sumByte([B)I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->topLine:[[B

    aget-object v2, v2, v0

    invoke-static {v2, p1, p2}, Lorg/jcodec/common/ArrayUtil;->sumByte3([BII)I

    move-result p1

    add-int/2addr v1, p1

    add-int/2addr v1, p2

    shr-int/lit8 p1, v1, 0x5

    :goto_1
    const/4 p2, 0x0

    :goto_2
    array-length v1, p3

    if-ge p2, v1, :cond_4

    const/4 v1, 0x0

    :goto_3
    aget-object v2, p3, p2

    array-length v3, v2

    if-ge v1, v3, :cond_3

    aget-byte v3, v2, v1

    add-int/2addr v3, p1

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method

.method private predictChroma(Lorg/jcodec/common/model/Picture;[[I[[BIII)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v12, p5

    move/from16 v13, p6

    const/4 v3, 0x0

    aget-object v4, p3, v3

    invoke-direct {v0, v2, v12, v13, v4}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredBlk0(III[B)V

    const/4 v14, 0x1

    aget-object v4, p3, v14

    invoke-direct {v0, v2, v12, v13, v4}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredBlk1(III[B)V

    const/4 v15, 0x2

    aget-object v4, p3, v15

    invoke-direct {v0, v2, v12, v13, v4}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredBlk2(III[B)V

    const/16 v16, 0x3

    aget-object v4, p3, v16

    invoke-direct {v0, v2, v12, v13, v4}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chromaPredBlk3(III[B)V

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v6

    aget-object v8, p2, v3

    aget-object v9, p3, v3

    const/4 v10, 0x4

    const/4 v11, 0x4

    move-object v3, v4

    move v4, v5

    move v5, v6

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-static/range {v3 .. v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    add-int/lit8 v20, v12, 0x4

    aget-object v8, p2, v14

    aget-object v9, p3, v14

    move/from16 v6, v20

    invoke-static/range {v3 .. v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    add-int/lit8 v21, v13, 0x4

    aget-object v8, p2, v15

    aget-object v9, p3, v15

    move/from16 v6, p5

    move/from16 v7, v21

    invoke-static/range {v3 .. v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v17

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v18

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v19

    aget-object v22, p2, v16

    aget-object v23, p3, v16

    const/16 v24, 0x4

    const/16 v25, 0x4

    invoke-static/range {v17 .. v25}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    return-void
.end method

.method private putChroma([BIII[[I[[B)V
    .locals 8

    const/4 p2, 0x0

    aget-object v1, p5, p2

    aget-object v2, p6, p2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x4

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    const/4 p2, 0x1

    aget-object v1, p5, p2

    aget-object v2, p6, p2

    const/4 v4, 0x4

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    const/4 p2, 0x2

    aget-object v1, p5, p2

    aget-object v2, p6, p2

    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    const/4 p2, 0x3

    aget-object v1, p5, p2

    aget-object v2, p6, p2

    const/4 v4, 0x4

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->putBlk([B[I[BIIIII)V

    return-void
.end method

.method private static restorePlane([I[[II)V
    .locals 5

    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->invDC2x2([I)V

    invoke-static {p0, p2, v2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeDC2x2([II[I)V

    goto :goto_0

    :cond_0
    array-length v0, p0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->invDC4x2([I)V

    invoke-static {p0, p2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeDC4x2([II)V

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->invDC4x4([I)V

    invoke-static {p0, p2, v2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeDC4x4([II[I)V

    invoke-static {p0}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->reorderDC4x4([I)V

    :goto_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1
    array-length v3, p1

    if-ge v1, v3, :cond_2

    aget-object v3, p1, v1

    invoke-static {v3, p2, v2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->dequantizeAC([II[I)V

    aget-object v3, p1, v1

    aget v4, p0, v1

    aput v4, v3, v0

    invoke-static {v3}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->idct4x4([I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private transform(Lorg/jcodec/common/model/Picture;I[[I[[BII)V
    .locals 12

    move-object v0, p3

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    aget-object v2, v0, v1

    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    sget-object v6, Lorg/jcodec/codecs/h264/H264Const;->BLK_X:[I

    aget v6, v6, v1

    add-int v6, p5, v6

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const;->BLK_Y:[I

    aget v7, v7, v1

    add-int v7, p6, v7

    aget-object v9, p4, v1

    const/4 v10, 0x4

    const/4 v11, 0x4

    move-object v8, v2

    invoke-static/range {v3 .. v11}, Lorg/jcodec/codecs/h264/encode/MBEncoderHelper;->takeSubtract([BIIII[I[BII)V

    invoke-static {v2}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->fdct4x4([I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static transformChroma([[I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    aget-object v1, p0, v0

    invoke-static {v1}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->fdct4x4([I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static writeAC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;II[[IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I)V
    .locals 16

    move-object/from16 v0, p6

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    aget-object v2, v0, v1

    move/from16 v3, p7

    invoke-static {v2, v3}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->quantizeAC([II)V

    sget-object v2, Lorg/jcodec/codecs/h264/H264Const;->BLK_INV_MAP:[I

    aget v2, v2, v1

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_LEFT:[I

    aget v4, v4, v1

    add-int v7, p4, v4

    sget-object v4, Lorg/jcodec/codecs/h264/H264Const;->MB_BLK_OFF_TOP:[I

    aget v4, v4, v1

    add-int v8, p5, v4

    aget-object v11, v0, v1

    sget-object v12, Lorg/jcodec/codecs/h264/H264Const;->totalZeros16:[Lorg/jcodec/common/io/VLC;

    const/4 v13, 0x1

    const/16 v14, 0xf

    sget-object v15, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object/from16 v5, p0

    move-object/from16 v6, p3

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v5 .. v15}, Lorg/jcodec/codecs/h264/io/CAVLC;->writeACBlock(Lorg/jcodec/common/io/BitWriter;IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I[Lorg/jcodec/common/io/VLC;II[I)I

    move-result v4

    invoke-static {v4}, Lorg/jcodec/codecs/h264/io/CAVLC;->totalCoeff(I)I

    move-result v4

    aput v4, p10, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static writeDC(Lorg/jcodec/codecs/h264/io/CAVLC;IILorg/jcodec/common/io/BitWriter;III[ILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;)V
    .locals 11

    move v0, p4

    move-object/from16 v6, p7

    array-length v1, v6

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    invoke-static {v6, p4}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->quantizeDC2x2([II)V

    invoke-static/range {p7 .. p7}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->fvdDC2x2([I)V

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->totalZeros4:[Lorg/jcodec/common/io/VLC;

    const/4 v4, 0x0

    array-length v5, v6

    new-array v7, v2, [I

    fill-array-data v7, :array_0

    move-object v0, p0

    move-object v1, p3

    move-object/from16 v2, p7

    move-object v6, v7

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/io/CAVLC;->writeChrDCBlock(Lorg/jcodec/common/io/BitWriter;[I[Lorg/jcodec/common/io/VLC;II[I)V

    goto :goto_0

    :cond_0
    array-length v1, v6

    const/16 v2, 0x8

    if-ne v1, v2, :cond_1

    invoke-static {v6, p4}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->quantizeDC4x2([II)V

    invoke-static/range {p7 .. p7}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->fvdDC4x2([I)V

    sget-object v3, Lorg/jcodec/codecs/h264/H264Const;->totalZeros8:[Lorg/jcodec/common/io/VLC;

    const/4 v4, 0x0

    array-length v5, v6

    new-array v7, v2, [I

    fill-array-data v7, :array_1

    move-object v0, p0

    move-object v1, p3

    move-object/from16 v2, p7

    move-object v6, v7

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/h264/io/CAVLC;->writeChrDCBlock(Lorg/jcodec/common/io/BitWriter;[I[Lorg/jcodec/common/io/VLC;II[I)V

    goto :goto_0

    :cond_1
    invoke-static/range {p7 .. p7}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->reorderDC4x4([I)V

    invoke-static {v6, p4}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->quantizeDC4x4([II)V

    invoke-static/range {p7 .. p7}, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->fvdDC4x4([I)V

    sget-object v7, Lorg/jcodec/codecs/h264/H264Const;->totalZeros16:[Lorg/jcodec/common/io/VLC;

    const/4 v8, 0x0

    const/16 v9, 0x10

    sget-object v10, Lorg/jcodec/codecs/h264/decode/CoeffTransformer;->zigzag4x4:[I

    move-object v0, p0

    move-object v1, p3

    move/from16 v2, p5

    move/from16 v3, p6

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p7

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/h264/io/CAVLC;->writeLumaDCBlock(Lorg/jcodec/common/io/BitWriter;IILorg/jcodec/codecs/h264/io/model/MBType;Lorg/jcodec/codecs/h264/io/model/MBType;[I[Lorg/jcodec/common/io/VLC;II[I)V

    :goto_0
    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
    .end array-data
.end method


# virtual methods
.method public encodeMacroblock(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;II)V
    .locals 12

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    const/4 v0, 0x0

    invoke-static {v8, v0}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeUE(Lorg/jcodec/common/io/BitWriter;I)V

    move/from16 v1, p9

    invoke-static {v8, v1}, Lorg/jcodec/codecs/h264/io/write/CAVLCWriter;->writeSE(Lorg/jcodec/common/io/BitWriter;I)V

    sget-object v1, Lorg/jcodec/codecs/h264/io/model/MBType;->I_16x16:Lorg/jcodec/codecs/h264/io/model/MBType;

    invoke-virtual {v9, v1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->setType(Lorg/jcodec/codecs/h264/io/model/MBType;)V

    move/from16 v10, p8

    invoke-virtual {v9, v10}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->setQp(I)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v6

    move-object v11, p0

    iget-object v1, v11, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    aget-object v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p8

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->luma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;ILorg/jcodec/common/model/Picture;Lorg/jcodec/codecs/h264/io/CAVLC;)V

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v6

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->chroma(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitWriter;ILorg/jcodec/common/model/Picture;)V

    new-instance v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;

    invoke-direct {v0}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;-><init>()V

    move-object/from16 v1, p6

    move-object/from16 v2, p7

    invoke-virtual {v0, v9, v1, v2}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockMBI(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;)V

    return-void
.end method

.method public getCbpChroma(Lorg/jcodec/common/model/Picture;II)I
    .locals 0

    const/4 p1, 0x2

    return p1
.end method

.method public getCbpLuma(Lorg/jcodec/common/model/Picture;II)I
    .locals 0

    const/16 p1, 0xf

    return p1
.end method

.method public getPredMode(Lorg/jcodec/common/model/Picture;II)I
    .locals 0

    const/4 p1, 0x2

    return p1
.end method

.method public restore()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/CAVLC;->restore()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public save()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/encode/MBEncoderI16x16;->cavlc:[Lorg/jcodec/codecs/h264/io/CAVLC;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lorg/jcodec/codecs/h264/io/CAVLC;->save()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
