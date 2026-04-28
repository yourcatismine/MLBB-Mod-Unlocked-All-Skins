.class public Lorg/jcodec/codecs/mpeg12/MPEGPred;
.super Ljava/lang/Object;
.source "MPEGPred.java"


# instance fields
.field protected chromaFormat:I

.field protected fCode:[[I

.field protected mvPred:[[[I

.field protected topFieldFirst:Z


# direct methods
.method public constructor <init>([[IIZ)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[I

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    iput-object p1, p0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    iput p2, p0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->chromaFormat:I

    iput-boolean p3, p0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->topFieldFirst:Z

    return-void

    :array_0
    .array-data 4
        0x2
        0x2
        0x2
    .end array-data
.end method

.method private final dpXField(III)I
    .locals 1

    const/4 p3, 0x1

    if-lez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/2addr p1, v0

    shr-int/2addr p1, p3

    add-int/2addr p1, p2

    return p1
.end method

.method private final dpYField(III)I
    .locals 2

    const/4 v0, 0x1

    if-lez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr p1, v1

    shr-int/2addr p1, v0

    shl-int/2addr p3, v0

    sub-int/2addr v0, p3

    add-int/2addr p1, v0

    add-int/2addr p1, p2

    return p1
.end method

.method private final mvectDecode(Lorg/jcodec/common/io/BitReader;II)I
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcMotionCode:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    if-nez v0, :cond_0

    return p3

    :cond_0
    if-gez v0, :cond_1

    const p1, 0xffff

    return p1

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v1

    add-int/lit8 p2, p2, -0x1

    if-lez p2, :cond_2

    add-int/lit8 v0, v0, -0x1

    shl-int/2addr v0, p2

    invoke-virtual {p1, p2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    or-int/2addr p1, v0

    add-int/lit8 v0, p1, 0x1

    :cond_2
    if-eqz v1, :cond_3

    neg-int v0, v0

    :cond_3
    add-int/2addr v0, p3

    add-int/lit8 p2, p2, 0x5

    invoke-direct {p0, v0, p2}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->sign_extend(II)I

    move-result p1

    return p1
.end method

.method private predict16x16DualPrimeField([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;[[II)V
    .locals 35

    move-object/from16 v13, p0

    move-object/from16 v0, p4

    iget-object v1, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    const/4 v14, 0x0

    aget-object v1, v1, v14

    aget v1, v1, v14

    iget-object v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v2, v2, v14

    aget-object v2, v2, v14

    aget v2, v2, v14

    invoke-direct {v13, v0, v1, v2}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvectDecode(Lorg/jcodec/common/io/BitReader;II)I

    move-result v15

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDualPrime:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v1, v0}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    const/4 v12, 0x1

    sub-int/2addr v1, v12

    iget-object v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    aget-object v2, v2, v14

    aget v2, v2, v12

    iget-object v3, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v3, v3, v14

    aget-object v3, v3, v14

    aget v3, v3, v12

    invoke-direct {v13, v0, v2, v3}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvectDecode(Lorg/jcodec/common/io/BitReader;II)I

    move-result v11

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDualPrime:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v2, v0}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    sub-int/2addr v0, v12

    rsub-int/lit8 v10, p6, 0x1

    invoke-direct {v13, v15, v1, v10}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->dpXField(III)I

    move-result v16

    invoke-direct {v13, v11, v0, v10}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->dpYField(III)I

    move-result v17

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->chromaFormat:I

    if-ne v0, v12, :cond_0

    const/16 v18, 0x1

    goto :goto_0

    :cond_0
    const/16 v18, 0x0

    :goto_0
    const/4 v9, 0x3

    if-ne v0, v9, :cond_1

    const/16 v19, 0x0

    goto :goto_1

    :cond_1
    const/16 v19, 0x1

    :goto_1
    const/4 v8, 0x2

    if-ne v0, v12, :cond_2

    const/16 v20, 0x2

    goto :goto_2

    :cond_2
    const/16 v20, 0x1

    :goto_2
    if-ne v0, v9, :cond_3

    const/16 v21, 0x1

    goto :goto_3

    :cond_3
    const/16 v21, 0x2

    :goto_3
    new-array v0, v8, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v22, v0

    check-cast v22, [[I

    new-array v0, v8, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, [[I

    shl-int/lit8 v24, p2, 0x1

    add-int v2, v24, v15

    shl-int/lit8 v25, p3, 0x1

    add-int v3, v25, v11

    shr-int v26, v24, v19

    div-int v0, v15, v21

    add-int v27, v26, v0

    shr-int v28, v25, v18

    div-int v0, v11, v20

    add-int v29, v28, v0

    aget-object v0, p1, p6

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, p6

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, p6

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    const/4 v6, 0x1

    aget-object v30, v22, v14

    const/16 v31, 0x0

    const/16 v32, 0x10

    const/16 v33, 0x10

    const/16 v34, 0x0

    move-object/from16 v0, p0

    move/from16 v7, p6

    const/4 v14, 0x2

    move-object/from16 v8, v30

    move/from16 v9, v31

    move/from16 v30, v10

    move/from16 v10, v32

    move/from16 v31, v11

    move/from16 v11, v33

    const/4 v14, 0x1

    move/from16 v12, v34

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, p6

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, p6

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, p6

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v22, v14

    const/4 v9, 0x0

    const/16 v0, 0x10

    shr-int v19, v0, v19

    shr-int v18, v0, v18

    const/4 v12, 0x0

    move-object/from16 v0, p0

    move/from16 v2, v27

    move/from16 v3, v29

    move/from16 v10, v19

    move/from16 v11, v18

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, p6

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    aget-object v0, p1, p6

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, p6

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v22, v1

    move-object/from16 v0, p0

    move-object v1, v2

    move/from16 v2, v27

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    add-int v2, v24, v16

    add-int v3, v25, v17

    div-int v16, v16, v21

    add-int v16, v26, v16

    div-int v17, v17, v20

    add-int v17, v28, v17

    aget-object v0, p1, v30

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    aget-object v0, p1, v30

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    aget-object v0, p1, v30

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v6

    const/4 v7, 0x1

    aget-object v8, v23, v1

    const/16 v10, 0x10

    const/16 v11, 0x10

    move-object/from16 v0, p0

    move-object v1, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move/from16 v7, v30

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v30

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v30

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v30

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    const/4 v6, 0x1

    aget-object v8, v23, v14

    move-object/from16 v0, p0

    move/from16 v2, v16

    move/from16 v3, v17

    move/from16 v10, v19

    move/from16 v11, v18

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v30

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    aget-object v0, p1, v30

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v30

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v23, v1

    move-object/from16 v0, p0

    move-object v1, v2

    move/from16 v2, v16

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    const/4 v0, 0x3

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_5

    const/4 v2, 0x0

    :goto_5
    aget-object v3, p5, v1

    array-length v4, v3

    if-ge v2, v4, :cond_4

    aget-object v4, v22, v1

    aget v4, v4, v2

    aget-object v5, v23, v1

    aget v5, v5, v2

    add-int/2addr v4, v5

    add-int/2addr v4, v14

    shr-int/2addr v4, v14

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5
    iget-object v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v1, v0, v14

    const/4 v2, 0x0

    aget-object v1, v1, v2

    aget-object v0, v0, v2

    aget-object v0, v0, v2

    aput v15, v0, v2

    aput v15, v1, v2

    aput v31, v0, v14

    aput v31, v1, v14

    return-void

    nop

    :array_0
    .array-data 4
        0x3
        0x100
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x100
    .end array-data
.end method

.method private predict16x16DualPrimeFrame([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[I)V
    .locals 37

    move-object/from16 v13, p0

    move-object/from16 v0, p4

    iget-object v1, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    const/4 v14, 0x0

    aget-object v1, v1, v14

    aget v1, v1, v14

    iget-object v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v2, v2, v14

    aget-object v2, v2, v14

    aget v2, v2, v14

    invoke-direct {v13, v0, v1, v2}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvectDecode(Lorg/jcodec/common/io/BitReader;II)I

    move-result v15

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDualPrime:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v1, v0}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    const/4 v12, 0x1

    sub-int/2addr v1, v12

    iget-object v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    aget-object v2, v2, v14

    aget v2, v2, v12

    iget-object v3, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v3, v3, v14

    aget-object v3, v3, v14

    aget v3, v3, v12

    shr-int/2addr v3, v12

    invoke-direct {v13, v0, v2, v3}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvectDecode(Lorg/jcodec/common/io/BitReader;II)I

    move-result v16

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDualPrime:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v2, v0}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    sub-int/2addr v0, v12

    iget-boolean v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->topFieldFirst:Z

    const/4 v11, 0x3

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    :goto_0
    mul-int v3, v15, v2

    if-lez v15, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    add-int/2addr v3, v4

    shr-int/2addr v3, v12

    add-int v17, v3, v1

    mul-int v3, v16, v2

    if-lez v16, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    add-int/2addr v3, v4

    shr-int/2addr v3, v12

    add-int/2addr v3, v0

    add-int/lit8 v18, v3, -0x1

    rsub-int/lit8 v2, v2, 0x4

    mul-int v3, v15, v2

    if-lez v15, :cond_3

    const/4 v4, 0x1

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    :goto_3
    add-int/2addr v3, v4

    shr-int/2addr v3, v12

    add-int v19, v3, v1

    mul-int v2, v2, v16

    if-lez v16, :cond_4

    const/4 v1, 0x1

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    add-int/2addr v2, v1

    shr-int/lit8 v1, v2, 0x1

    add-int/2addr v1, v0

    add-int/lit8 v20, v1, 0x1

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->chromaFormat:I

    if-ne v0, v12, :cond_5

    const/16 v21, 0x1

    goto :goto_5

    :cond_5
    const/16 v21, 0x0

    :goto_5
    if-ne v0, v11, :cond_6

    const/16 v22, 0x0

    goto :goto_6

    :cond_6
    const/16 v22, 0x1

    :goto_6
    const/4 v10, 0x2

    if-ne v0, v12, :cond_7

    const/16 v23, 0x2

    goto :goto_7

    :cond_7
    const/16 v23, 0x1

    :goto_7
    if-ne v0, v11, :cond_8

    const/16 v24, 0x1

    goto :goto_8

    :cond_8
    const/16 v24, 0x2

    :goto_8
    new-array v0, v10, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, [[I

    new-array v0, v10, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v26, v0

    check-cast v26, [[I

    shl-int/lit8 v27, p2, 0x1

    add-int v28, v27, v15

    add-int v29, p3, v16

    shr-int v30, v27, v22

    div-int v0, v15, v24

    add-int v31, v30, v0

    shr-int v32, p3, v21

    div-int v0, v16, v23

    add-int v33, v32, v0

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    aget-object v8, v25, v14

    const/4 v9, 0x0

    const/16 v34, 0x10

    const/16 v35, 0x8

    const/16 v36, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v10, v34

    move/from16 v11, v35

    move/from16 v12, v36

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v14

    const/4 v12, 0x1

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v25, v12

    const/16 v0, 0x10

    shr-int v22, v0, v22

    const/16 v0, 0x8

    shr-int v21, v0, v21

    const/16 v34, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v31

    move/from16 v3, v33

    move/from16 v10, v22

    move/from16 v11, v21

    move/from16 v12, v34

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v14

    const/4 v12, 0x2

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v25, v12

    move-object/from16 v0, p0

    move/from16 v12, v34

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    const/4 v12, 0x1

    aget-object v0, p1, v12

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v12

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v12

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    const/4 v7, 0x1

    aget-object v8, v25, v14

    const/4 v9, 0x1

    const/16 v10, 0x10

    const/16 v11, 0x8

    move-object/from16 v0, p0

    move/from16 v2, v28

    move/from16 v3, v29

    const/4 v14, 0x1

    move/from16 v12, v34

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v25, v14

    const/4 v12, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v31

    move/from16 v3, v33

    move/from16 v10, v22

    move/from16 v11, v21

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v14

    const/4 v12, 0x2

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v25, v12

    const/16 v28, 0x1

    move-object/from16 v0, p0

    move/from16 v12, v28

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    add-int v2, v27, v17

    add-int v3, p3, v18

    div-int v17, v17, v24

    add-int v17, v30, v17

    div-int v18, v18, v23

    add-int v18, v32, v18

    aget-object v0, p1, v14

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    aget-object v0, p1, v14

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v6

    const/4 v8, 0x1

    aget-object v9, v26, v1

    const/4 v10, 0x0

    const/16 v11, 0x10

    const/16 v12, 0x8

    move-object/from16 v0, p0

    move-object v1, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move-object v8, v9

    move v9, v10

    move v10, v11

    move v11, v12

    move/from16 v12, v28

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x1

    aget-object v8, v26, v14

    const/4 v9, 0x0

    const/4 v12, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v10, v22

    move/from16 v11, v21

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    aget-object v0, p1, v14

    const/4 v12, 0x2

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v0, p1, v14

    invoke-virtual {v0, v12}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v26, v12

    move-object/from16 v0, p0

    move/from16 v12, v28

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    add-int v2, v27, v19

    add-int v3, p3, v20

    div-int v19, v19, v24

    add-int v17, v30, v19

    div-int v20, v20, v23

    add-int v18, v32, v20

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {v1, v0}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v4, p1, v0

    invoke-virtual {v4, v0}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v5, p1, v0

    invoke-virtual {v5, v0}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    const/4 v7, 0x0

    aget-object v8, v26, v0

    const/4 v9, 0x1

    const/16 v10, 0x10

    const/16 v11, 0x8

    const/4 v12, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {v1, v14}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v2, p1, v0

    invoke-virtual {v2, v14}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v2, p1, v0

    invoke-virtual {v2, v14}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v26, v14

    move-object/from16 v0, p0

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v10, v22

    move/from16 v11, v21

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    const/4 v0, 0x0

    aget-object v1, p1, v0

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v1

    aget-object v3, p1, v0

    invoke-virtual {v3, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    aget-object v3, p1, v0

    invoke-virtual {v3, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, v26, v2

    move-object/from16 v0, p0

    move/from16 v2, v17

    move/from16 v3, v18

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    const/4 v0, 0x3

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_a

    const/4 v2, 0x0

    :goto_a
    aget-object v3, p6, v1

    array-length v4, v3

    if-ge v2, v4, :cond_9

    aget-object v4, v25, v1

    aget v4, v4, v2

    aget-object v5, v26, v1

    aget v5, v5, v2

    add-int/2addr v4, v5

    add-int/2addr v4, v14

    shr-int/2addr v4, v14

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_a
    iget-object v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v1, v0, v14

    const/4 v2, 0x0

    aget-object v1, v1, v2

    aget-object v0, v0, v2

    aget-object v0, v0, v2

    aput v15, v0, v2

    aput v15, v1, v2

    shl-int/lit8 v2, v16, 0x1

    aput v2, v0, v14

    aput v2, v1, v14

    return-void

    nop

    :array_0
    .array-data 4
        0x3
        0x100
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x100
    .end array-data
.end method

.method private predict16x8MC([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[III)V
    .locals 15

    invoke-virtual/range {p4 .. p4}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v11

    aget-object v1, p1, v11

    add-int v3, p3, p7

    const/16 v8, 0x10

    const/16 v9, 0x8

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object v0, p0

    move/from16 v2, p2

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v13, p8

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictGeneric(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[IIIIIIIII)V

    return-void
.end method

.method private predictFieldInFrame(Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;II)V
    .locals 19

    move/from16 v15, p7

    const/4 v14, 0x1

    shr-int/lit8 v16, p3, 0x1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v17

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/16 v9, 0x8

    const/4 v10, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v16

    move-object/from16 v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p4

    move/from16 v11, v17

    move/from16 v14, v18

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictGeneric(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[IIIIIIIII)V

    if-eqz v15, :cond_1

    const/4 v0, 0x1

    if-ne v15, v0, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v15, p0

    iget-object v1, v15, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v2, v1, v0

    aget-object v2, v2, p6

    const/4 v3, 0x0

    aget-object v1, v1, v3

    aget-object v1, v1, p6

    aget v4, v1, v3

    aput v4, v2, v3

    aget v5, v1, v0

    aput v5, v2, v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/16 v9, 0x8

    const/4 v10, 0x1

    rsub-int/lit8 v0, v17, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v3, v4

    move v4, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v0

    move-object/from16 v11, p4

    invoke-virtual/range {v1 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictMB(Lorg/jcodec/common/model/Picture;IIIIIIII[[III)V

    goto :goto_1

    :cond_1
    :goto_0
    move-object/from16 v15, p0

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v11

    const/4 v7, 0x1

    const/16 v8, 0x10

    const/16 v9, 0x8

    const/4 v10, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/4 v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v16

    move-object/from16 v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictGeneric(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[IIIIIIIII)V

    :goto_1
    return-void
.end method

.method private final sign_extend(II)I
    .locals 0

    rsub-int/lit8 p2, p2, 0x20

    shl-int/2addr p1, p2

    shr-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected final getPix1([BIIIIII)I
    .locals 2

    add-int/lit8 v0, p2, -0x1

    const/4 v1, 0x0

    invoke-static {p4, v1, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p4

    const/4 v0, 0x1

    shl-int p6, v0, p6

    sub-int/2addr p3, p6

    add-int/2addr p3, p7

    invoke-static {p5, v1, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p3

    mul-int p3, p3, p2

    add-int/2addr p3, p4

    aget-byte p1, p1, p3

    add-int/lit16 p1, p1, 0x80

    return p1
.end method

.method protected final getPix2([BIIIIIIII)I
    .locals 3

    add-int/lit8 v0, p2, -0x1

    const/4 v1, 0x0

    invoke-static {p4, v1, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p4

    const/4 v2, 0x1

    shl-int p8, v2, p8

    sub-int/2addr p3, p8

    add-int/2addr p3, p9

    invoke-static {p5, v1, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p5

    invoke-static {p6, v1, v0}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p6

    invoke-static {p7, v1, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p3

    mul-int p5, p5, p2

    add-int/2addr p5, p4

    aget-byte p4, p1, p5

    mul-int p3, p3, p2

    add-int/2addr p3, p6

    aget-byte p1, p1, p3

    add-int/2addr p4, p1

    add-int/2addr p4, v2

    shr-int/lit8 p1, p4, 0x1

    add-int/lit16 p1, p1, 0x80

    return p1
.end method

.method protected final getPix4([BIIIIIIIIIIII)I
    .locals 1

    const/4 v0, 0x1

    shl-int p12, v0, p12

    sub-int/2addr p3, p12

    add-int/2addr p3, p13

    add-int/lit8 p12, p2, -0x1

    const/4 p13, 0x0

    invoke-static {p4, p13, p12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p4

    invoke-static {p5, p13, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p5

    invoke-static {p6, p13, p12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p6

    invoke-static {p7, p13, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p7

    invoke-static {p8, p13, p12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p8

    invoke-static {p9, p13, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p9

    invoke-static {p10, p13, p12}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p10

    invoke-static {p11, p13, p3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result p3

    mul-int p5, p5, p2

    add-int/2addr p5, p4

    aget-byte p4, p1, p5

    mul-int p7, p7, p2

    add-int/2addr p7, p6

    aget-byte p5, p1, p7

    add-int/2addr p4, p5

    mul-int p9, p9, p2

    add-int/2addr p9, p8

    aget-byte p5, p1, p9

    add-int/2addr p4, p5

    mul-int p3, p3, p2

    add-int/2addr p3, p10

    aget-byte p1, p1, p3

    add-int/2addr p4, p1

    add-int/lit8 p4, p4, 0x3

    shr-int/lit8 p1, p4, 0x2

    add-int/lit16 p1, p1, 0x80

    return p1
.end method

.method protected predict16x16Field([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[I)V
    .locals 15

    invoke-virtual/range {p4 .. p4}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v11

    aget-object v1, p1, v11

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/16 v9, 0x10

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v0, p0

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictGeneric(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[IIIIIIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    const/4 v2, 0x1

    aget-object v3, v1, v2

    aget-object v3, v3, p5

    const/4 v4, 0x0

    aget-object v1, v1, v4

    aget-object v1, v1, p5

    aget v5, v1, v4

    aput v5, v3, v4

    aget v1, v1, v2

    aput v1, v3, v2

    return-void
.end method

.method protected predict16x16Frame(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[I)V
    .locals 15

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    invoke-virtual/range {v0 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictGeneric(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[IIIIIIIII)V

    iget-object v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    const/4 v2, 0x1

    aget-object v3, v1, v2

    aget-object v3, v3, p5

    const/4 v4, 0x0

    aget-object v1, v1, v4

    aget-object v1, v1, p5

    aget v5, v1, v4

    aput v5, v3, v4

    aget v1, v1, v2

    aput v1, v3, v2

    return-void
.end method

.method public predict16x16NoMV(Lorg/jcodec/common/model/Picture;IIII[[I)V
    .locals 15

    move-object v13, p0

    move/from16 v0, p4

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    shl-int/lit8 v4, p2, 0x1

    iget-object v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v0, v0, v2

    aget-object v0, v0, p5

    aget v5, v0, v2

    shl-int/lit8 v6, p3, 0x1

    aget v7, v0, v3

    const/16 v8, 0x10

    const/16 v9, 0x10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    move v7, v9

    move v8, v10

    move v9, v11

    move-object/from16 v10, p6

    move v11, v12

    move v12, v14

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictMB(Lorg/jcodec/common/model/Picture;IIIIIIII[[III)V

    goto :goto_0

    :cond_0
    shl-int/lit8 v4, p2, 0x1

    iget-object v1, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v1, v1, v2

    aget-object v1, v1, p5

    aget v5, v1, v2

    shl-int/lit8 v6, p3, 0x1

    aget v7, v1, v3

    const/16 v8, 0x10

    const/16 v9, 0x10

    const/4 v10, 0x1

    add-int/lit8 v11, v0, -0x1

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    move v7, v9

    move v8, v10

    move v9, v11

    move-object/from16 v10, p6

    move v11, v12

    move v12, v14

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictMB(Lorg/jcodec/common/model/Picture;IIIIIIII[[III)V

    :goto_0
    return-void
.end method

.method public predictEvenOddSafe([BIIIIII[IIIII)V
    .locals 2

    shl-int/2addr p3, p6

    add-int/2addr p3, p7

    mul-int p3, p3, p4

    add-int/2addr p3, p2

    mul-int p9, p9, p10

    shl-int p2, p4, p6

    sub-int/2addr p2, p10

    mul-int p12, p12, p10

    const/4 p4, 0x0

    const/4 p5, 0x0

    :goto_0
    if-ge p5, p11, :cond_1

    const/4 p6, 0x0

    :goto_1
    if-ge p6, p10, :cond_0

    add-int/lit8 p7, p9, 0x1

    aget-byte v0, p1, p3

    add-int/lit8 p3, p3, 0x1

    aget-byte v1, p1, p3

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    shr-int/lit8 v0, v0, 0x1

    add-int/lit16 v0, v0, 0x80

    aput v0, p8, p9

    add-int/lit8 p6, p6, 0x1

    move p9, p7

    goto :goto_1

    :cond_0
    add-int/2addr p3, p2

    add-int/2addr p9, p12

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictEvenOddUnSafe([BIIIIII[IIIII)V
    .locals 19

    move/from16 v0, p10

    mul-int v1, v0, p9

    mul-int v2, p12, v0

    const/4 v3, 0x0

    move/from16 v4, p11

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    add-int v6, v5, p3

    shl-int v6, v6, p6

    add-int v6, v6, p7

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v0, :cond_0

    add-int/lit8 v17, v1, 0x1

    add-int v11, v15, p2

    add-int/lit8 v13, v11, 0x1

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p4

    move/from16 v10, p5

    move v12, v6

    move v14, v6

    move/from16 v18, v15

    move/from16 v15, p6

    move/from16 v16, p7

    invoke-virtual/range {v7 .. v16}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->getPix2([BIIIIIIII)I

    move-result v7

    aput v7, p8, v1

    add-int/lit8 v15, v18, 0x1

    move/from16 v1, v17

    goto :goto_1

    :cond_0
    add-int/2addr v1, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictFullXFullYSafe([BIIIIII[IIIII)V
    .locals 1

    shl-int/2addr p3, p6

    add-int/2addr p3, p7

    mul-int p3, p3, p4

    add-int/2addr p3, p2

    mul-int p9, p9, p10

    shl-int p2, p4, p6

    sub-int/2addr p2, p10

    mul-int p12, p12, p10

    const/4 p4, 0x0

    const/4 p5, 0x0

    :goto_0
    if-ge p5, p11, :cond_1

    const/4 p6, 0x0

    :goto_1
    if-ge p6, p10, :cond_0

    add-int/lit8 p7, p9, 0x1

    add-int/lit8 v0, p3, 0x1

    aget-byte p3, p1, p3

    add-int/lit16 p3, p3, 0x80

    aput p3, p8, p9

    add-int/lit8 p6, p6, 0x1

    move p9, p7

    move p3, v0

    goto :goto_1

    :cond_0
    add-int/2addr p3, p2

    add-int/2addr p9, p12

    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictFullXFullYUnSafe([BIIIIII[IIIII)V
    .locals 17

    move/from16 v0, p10

    mul-int v1, v0, p9

    mul-int v2, p12, v0

    const/4 v3, 0x0

    move/from16 v4, p11

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    add-int v6, v5, p3

    shl-int v6, v6, p6

    add-int v6, v6, p7

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v0, :cond_0

    add-int/lit8 v16, v1, 0x1

    add-int v11, v15, p2

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p4

    move/from16 v10, p5

    move v12, v6

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-virtual/range {v7 .. v14}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->getPix1([BIIIIII)I

    move-result v7

    aput v7, p8, v1

    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v16

    goto :goto_1

    :cond_0
    add-int/2addr v1, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected predictGeneric(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[IIIIIIIII)V
    .locals 18

    move-object/from16 v13, p0

    move-object/from16 v0, p4

    iget-object v1, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    aget-object v1, v1, p5

    const/4 v14, 0x0

    aget v1, v1, v14

    iget-object v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v2, v2, p13

    aget-object v2, v2, p5

    aget v2, v2, v14

    invoke-direct {v13, v0, v1, v2}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvectDecode(Lorg/jcodec/common/io/BitReader;II)I

    move-result v15

    iget-object v1, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->fCode:[[I

    aget-object v1, v1, p5

    const/16 v16, 0x1

    aget v1, v1, v16

    iget-object v2, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v2, v2, p13

    aget-object v2, v2, p5

    aget v2, v2, v16

    shr-int v2, v2, p14

    invoke-direct {v13, v0, v1, v2}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvectDecode(Lorg/jcodec/common/io/BitReader;II)I

    move-result v17

    shl-int/lit8 v2, p2, 0x1

    shl-int/lit8 v4, p3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v15

    move/from16 v5, v17

    move/from16 v6, p8

    move/from16 v7, p9

    move/from16 v8, p10

    move/from16 v9, p11

    move-object/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictMB(Lorg/jcodec/common/model/Picture;IIIIIIII[[III)V

    iget-object v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    aget-object v0, v0, p13

    aget-object v0, v0, p5

    aput v15, v0, v14

    shl-int v1, v17, p14

    aput v1, v0, v16

    return-void
.end method

.method public predictInField([Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V
    .locals 19

    move/from16 v0, p6

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p5

    move-object/from16 v5, p4

    move/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16DualPrimeField([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;[[II)V

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p5

    move/from16 v6, p7

    move-object/from16 v7, p4

    invoke-direct/range {v1 .. v9}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x8MC([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[III)V

    const/16 v17, 0x8

    const/16 v18, 0x1

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p2

    move/from16 v13, p3

    move-object/from16 v14, p5

    move/from16 v15, p7

    move-object/from16 v16, p4

    invoke-direct/range {v10 .. v18}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x8MC([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[III)V

    goto :goto_0

    :cond_2
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p5

    move/from16 v5, p7

    move-object/from16 v6, p4

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16Field([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[I)V

    :goto_0
    return-void
.end method

.method public predictInFrame(Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V
    .locals 9

    move v0, p6

    const/4 v1, 0x2

    new-array v3, v1, [Lorg/jcodec/common/model/Picture;

    const/4 v2, 0x0

    aput-object p1, v3, v2

    const/4 v2, 0x1

    aput-object p1, v3, v2

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, p0

    move v4, p2

    move v5, p3

    move-object v6, p5

    move/from16 v7, p7

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16DualPrimeFrame([Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[I)V

    goto :goto_0

    :cond_1
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p5

    move/from16 v5, p7

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16Frame(Lorg/jcodec/common/model/Picture;IILorg/jcodec/common/io/BitReader;I[[I)V

    goto :goto_0

    :cond_2
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move/from16 v6, p7

    move/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictFieldInFrame(Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;II)V

    :goto_0
    return-void
.end method

.method public predictMB(Lorg/jcodec/common/model/Picture;IIIIIIII[[III)V
    .locals 20

    move-object/from16 v0, p1

    move-object/from16 v14, p0

    iget v1, v14, Lorg/jcodec/codecs/mpeg12/MPEGPred;->chromaFormat:I

    const/4 v2, 0x0

    const/4 v15, 0x1

    if-ne v1, v15, :cond_0

    const/16 v16, 0x1

    goto :goto_0

    :cond_0
    const/16 v16, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ne v1, v3, :cond_1

    const/16 v17, 0x0

    goto :goto_1

    :cond_1
    const/16 v17, 0x1

    :goto_1
    const/4 v13, 0x2

    if-ne v1, v15, :cond_2

    const/16 v18, 0x2

    goto :goto_2

    :cond_2
    const/16 v18, 0x1

    :goto_2
    if-ne v1, v3, :cond_3

    const/16 v19, 0x1

    goto :goto_3

    :cond_3
    const/16 v19, 0x2

    :goto_3
    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    add-int v4, p2, p3

    add-int v5, p4, p5

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v6

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v7

    aget-object v9, p10, v2

    move-object/from16 v1, p0

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v10, p11

    move/from16 v11, p6

    move/from16 v12, p7

    move/from16 v13, p12

    invoke-virtual/range {v1 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    invoke-virtual {v0, v15}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    shr-int v1, p2, v17

    div-int v3, p3, v19

    add-int v19, v1, v3

    shr-int v1, p4, v16

    div-int v3, p5, v18

    add-int v18, v1, v3

    invoke-virtual {v0, v15}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    invoke-virtual {v0, v15}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v6

    aget-object v9, p10, v15

    shr-int v15, p6, v17

    shr-int v16, p7, v16

    move-object/from16 v1, p0

    move/from16 v3, v19

    move/from16 v4, v18

    move v11, v15

    move/from16 v12, v16

    invoke-virtual/range {v1 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v2

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v4

    invoke-virtual {v0, v1}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v5

    aget-object v8, p10, v1

    move-object/from16 v0, p0

    move-object v1, v2

    move/from16 v2, v19

    move/from16 v3, v18

    move/from16 v6, p8

    move/from16 v7, p9

    move/from16 v9, p11

    move v10, v15

    move/from16 v11, v16

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictPlane([BIIIIII[IIIII)V

    return-void
.end method

.method public predictOddEvenSafe([BIIIIII[IIIII)V
    .locals 3

    shl-int/2addr p3, p6

    add-int/2addr p3, p7

    mul-int p3, p3, p4

    add-int/2addr p3, p2

    mul-int p9, p9, p10

    shl-int p2, p4, p6

    sub-int p4, p2, p10

    mul-int p12, p12, p10

    const/4 p5, 0x0

    const/4 p6, 0x0

    :goto_0
    if-ge p6, p11, :cond_1

    const/4 p7, 0x0

    :goto_1
    if-ge p7, p10, :cond_0

    add-int/lit8 v0, p9, 0x1

    aget-byte v1, p1, p3

    add-int v2, p3, p2

    aget-byte v2, p1, v2

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    shr-int/lit8 v1, v1, 0x1

    add-int/lit16 v1, v1, 0x80

    aput v1, p8, p9

    add-int/lit8 p3, p3, 0x1

    add-int/lit8 p7, p7, 0x1

    move p9, v0

    goto :goto_1

    :cond_0
    add-int/2addr p3, p4

    add-int/2addr p9, p12

    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictOddEvenUnSafe([BIIIIII[IIIII)V
    .locals 20

    move/from16 v10, p10

    mul-int v0, v10, p9

    mul-int v11, p12, v10

    const/4 v12, 0x0

    move/from16 v13, p11

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v13, :cond_1

    add-int v1, v14, p3

    shl-int v2, v1, p6

    add-int v15, v2, p7

    add-int/lit8 v1, v1, 0x1

    shl-int v1, v1, p6

    add-int v16, v1, p7

    move/from16 v17, v0

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v10, :cond_0

    add-int/lit8 v18, v17, 0x1

    add-int v6, v9, p2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move v4, v6

    move v5, v15

    move/from16 v7, v16

    move/from16 v8, p6

    move/from16 v19, v9

    move/from16 v9, p7

    invoke-virtual/range {v0 .. v9}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->getPix2([BIIIIIIII)I

    move-result v0

    aput v0, p8, v17

    add-int/lit8 v9, v19, 0x1

    move/from16 v17, v18

    goto :goto_1

    :cond_0
    add-int v0, v17, v11

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictOddOddSafe([BIIIIII[IIIII)V
    .locals 14

    move/from16 v0, p10

    shl-int v1, p3, p6

    add-int v1, v1, p7

    mul-int v1, v1, p4

    add-int v1, v1, p2

    mul-int v2, v0, p9

    shl-int v3, p4, p6

    sub-int v4, v3, v0

    mul-int v5, p12, v0

    const/4 v6, 0x0

    move/from16 v7, p11

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_1

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v0, :cond_0

    add-int/lit8 v10, v2, 0x1

    aget-byte v11, p1, v1

    add-int/lit8 v12, v1, 0x1

    aget-byte v13, p1, v12

    add-int/2addr v11, v13

    add-int/2addr v1, v3

    aget-byte v13, p1, v1

    add-int/2addr v11, v13

    add-int/lit8 v1, v1, 0x1

    aget-byte v1, p1, v1

    add-int/2addr v11, v1

    add-int/lit8 v11, v11, 0x3

    shr-int/lit8 v1, v11, 0x2

    add-int/lit16 v1, v1, 0x80

    aput v1, p8, v2

    add-int/lit8 v9, v9, 0x1

    move v2, v10

    move v1, v12

    goto :goto_1

    :cond_0
    add-int/2addr v1, v4

    add-int/2addr v2, v5

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictOddOddUnSafe([BIIIIII[IIIII)V
    .locals 23

    move/from16 v14, p10

    mul-int v0, v14, p9

    mul-int v15, p12, v14

    const/16 v16, 0x0

    move/from16 v13, p11

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v13, :cond_1

    add-int v1, v12, p3

    shl-int v2, v1, p6

    add-int v17, v2, p7

    add-int/lit8 v1, v1, 0x1

    shl-int v1, v1, p6

    add-int v18, v1, p7

    move/from16 v19, v0

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v14, :cond_0

    add-int v8, v11, p2

    add-int/lit8 v20, v19, 0x1

    add-int/lit8 v10, v8, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move v4, v8

    move/from16 v5, v17

    move v6, v10

    move/from16 v7, v17

    move/from16 v9, v18

    move/from16 v21, v11

    move/from16 v11, v18

    move/from16 v22, v12

    move/from16 v12, p6

    move/from16 v13, p7

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->getPix4([BIIIIIIIIIIII)I

    move-result v0

    aput v0, p8, v19

    add-int/lit8 v11, v21, 0x1

    move/from16 v13, p11

    move/from16 v19, v20

    move/from16 v12, v22

    goto :goto_1

    :cond_0
    move/from16 v22, v12

    add-int v0, v19, v15

    add-int/lit8 v12, v22, 0x1

    move/from16 v13, p11

    goto :goto_0

    :cond_1
    return-void
.end method

.method public predictPlane([BIIIIII[IIIII)V
    .locals 13

    shr-int/lit8 v2, p2, 0x1

    shr-int/lit8 v3, p3, 0x1

    const/4 v0, 0x1

    if-ltz v2, :cond_0

    if-ltz v3, :cond_0

    add-int v1, v2, p10

    move/from16 v4, p4

    if-ge v1, v4, :cond_1

    add-int v1, v3, p11

    shl-int v1, v1, p6

    move/from16 v5, p5

    if-ge v1, v5, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move/from16 v4, p4

    :cond_1
    move/from16 v5, p5

    :cond_2
    const/4 v1, 0x0

    :goto_0
    and-int/lit8 v6, p2, 0x1

    if-nez v6, :cond_6

    and-int/lit8 v0, p3, 0x1

    if-nez v0, :cond_4

    if-eqz v1, :cond_3

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictFullXFullYSafe([BIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_3
    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictFullXFullYUnSafe([BIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_4
    if-eqz v1, :cond_5

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictOddEvenSafe([BIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_5
    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictOddEvenUnSafe([BIIIIII[IIIII)V

    goto/16 :goto_1

    :cond_6
    and-int/lit8 v0, p3, 0x1

    if-nez v0, :cond_8

    if-eqz v1, :cond_7

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictEvenOddSafe([BIIIIII[IIIII)V

    goto :goto_1

    :cond_7
    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictEvenOddUnSafe([BIIIIII[IIIII)V

    goto :goto_1

    :cond_8
    if-eqz v1, :cond_9

    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictOddOddSafe([BIIIIII[IIIII)V

    goto :goto_1

    :cond_9
    move-object v0, p0

    move-object v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictOddOddUnSafe([BIIIIII[IIIII)V

    :goto_1
    return-void
.end method

.method public reset()V
    .locals 6

    iget-object v0, p0, Lorg/jcodec/codecs/mpeg12/MPEGPred;->mvPred:[[[I

    const/4 v1, 0x0

    aget-object v2, v0, v1

    aget-object v3, v2, v1

    const/4 v4, 0x1

    aget-object v2, v2, v4

    aget-object v0, v0, v4

    aget-object v5, v0, v1

    aget-object v0, v0, v4

    aput v1, v0, v4

    aput v1, v0, v1

    aput v1, v5, v4

    aput v1, v5, v1

    aput v1, v2, v4

    aput v1, v2, v1

    aput v1, v3, v4

    aput v1, v3, v1

    return-void
.end method
