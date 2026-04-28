.class public Lnet/sourceforge/jaad/aac/error/HCR;
.super Ljava/lang/Object;
.source "HCR.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sourceforge/jaad/aac/error/HCR$Codeword;
    }
.end annotation


# static fields
.field private static final MAX_CB:I = 0x20

.field private static final MAX_CW_LEN:[I

.field private static final NUM_CB:I = 0x6

.field private static final NUM_CB_ER:I = 0x16

.field private static final PRE_SORT_CB_ER:[I

.field private static final PRE_SORT_CB_STD:[I

.field private static final VCB11_FIRST:I = 0x10

.field private static final VCB11_LAST:I = 0x1f


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/error/HCR;->PRE_SORT_CB_STD:[I

    const/16 v0, 0x16

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lnet/sourceforge/jaad/aac/error/HCR;->PRE_SORT_CB_ER:[I

    const/16 v0, 0x20

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lnet/sourceforge/jaad/aac/error/HCR;->MAX_CW_LEN:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xb
        0x9
        0x7
        0x5
        0x3
        0x1
    .end array-data

    :array_1
    .array-data 4
        0xb
        0x1f
        0x1e
        0x1d
        0x1c
        0x1b
        0x1a
        0x19
        0x18
        0x17
        0x16
        0x15
        0x14
        0x13
        0x12
        0x11
        0x10
        0x9
        0x7
        0x5
        0x3
        0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0xb
        0x9
        0x14
        0x10
        0xd
        0xb
        0xe
        0xc
        0x11
        0xe
        0x31
        0x0
        0x0
        0x0
        0x0
        0xe
        0x11
        0x15
        0x15
        0x19
        0x19
        0x1d
        0x1d
        0x1d
        0x1d
        0x21
        0x21
        0x21
        0x25
        0x25
        0x29
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeReorderedSpectralData(Lnet/sourceforge/jaad/aac/syntax/ICStream;Lnet/sourceforge/jaad/aac/syntax/IBitStream;[SZ)V
    .locals 39
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v2

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v3

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object v4

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsetMax()I

    move-result v5

    const/4 v6, 0x2

    new-array v7, v6, [I

    fill-array-data v7, :array_0

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[I

    new-array v8, v6, [I

    fill-array-data v8, :array_1

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [[I

    const/4 v9, 0x0

    new-array v10, v9, [I

    new-array v11, v6, [I

    fill-array-data v11, :array_2

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [[I

    new-array v12, v6, [I

    fill-array-data v12, :array_3

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[I

    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getReorderedSpectralDataLength()I

    move-result v13

    if-nez v13, :cond_0

    return-void

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getLongestCodewordLength()I

    move-result v14

    if-eqz v14, :cond_17

    if-ge v14, v13, :cond_17

    const/16 v15, 0x8

    new-array v6, v15, [I

    move-object/from16 v9, p2

    array-length v9, v9

    div-int/2addr v9, v15

    const/4 v15, 0x0

    aput v15, v6, v15

    const/4 v15, 0x1

    :goto_0
    if-ge v15, v2, :cond_1

    add-int/lit8 v0, v15, -0x1

    aget v16, v6, v0

    invoke-virtual {v1, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v0

    mul-int v0, v0, v9

    add-int v16, v16, v0

    aput v16, v6, v15

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    goto :goto_0

    :cond_1
    const/16 v0, 0x200

    new-array v9, v0, [Lnet/sourceforge/jaad/aac/error/HCR$Codeword;

    new-array v0, v0, [Lnet/sourceforge/jaad/aac/error/BitsBuffer;

    if-eqz p3, :cond_2

    sget-object v15, Lnet/sourceforge/jaad/aac/error/HCR;->PRE_SORT_CB_ER:[I

    const/16 v16, 0x16

    move-object/from16 v16, v9

    const/16 v9, 0x16

    goto :goto_1

    :cond_2
    sget-object v15, Lnet/sourceforge/jaad/aac/error/HCR;->PRE_SORT_CB_STD:[I

    const/16 v16, 0x6

    move-object/from16 v16, v9

    const/4 v9, 0x6

    :goto_1
    move-object/from16 p2, v0

    const/4 v0, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    :goto_2
    if-ge v0, v9, :cond_e

    move/from16 p3, v9

    aget v9, v15, v0

    move-object/from16 v21, v15

    const/4 v15, 0x0

    :goto_3
    if-ge v15, v3, :cond_d

    move/from16 v22, v20

    move/from16 v20, v19

    move/from16 v19, v18

    move/from16 v18, v17

    const/16 v17, 0x0

    :goto_4
    move/from16 v23, v3

    mul-int/lit8 v3, v17, 0x4

    add-int/lit8 v24, v15, 0x1

    move/from16 v25, v0

    aget v0, v4, v24

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    aget v26, v4, v15

    sub-int v0, v0, v26

    if-ge v3, v0, :cond_c

    const/4 v0, 0x0

    :goto_5
    if-ge v0, v2, :cond_b

    move/from16 v26, v2

    const/4 v3, 0x0

    :goto_6
    aget v2, v10, v0

    if-ge v3, v2, :cond_a

    aget-object v2, v7, v0

    aget v2, v2, v3

    if-gt v2, v15, :cond_9

    aget-object v2, v8, v0

    aget v2, v2, v3

    if-le v2, v15, :cond_9

    aget-object v2, v11, v0

    aget v2, v2, v3

    invoke-static {v9, v2}, Lnet/sourceforge/jaad/aac/error/HCR;->isGoodCB(II)Z

    move-result v27

    if-eqz v27, :cond_9

    aget-object v27, v12, v0

    aget v28, v27, v24

    aget v27, v27, v15

    move-object/from16 v29, v4

    sub-int v4, v28, v27

    move/from16 v27, v5

    const/4 v5, 0x5

    const/16 v28, 0x4

    if-ge v2, v5, :cond_3

    const/4 v5, 0x4

    goto :goto_7

    :cond_3
    const/4 v5, 0x2

    :goto_7
    invoke-virtual {v1, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v30

    mul-int/lit8 v30, v30, 0x4

    move-object/from16 v28, v1

    div-int v1, v30, v5

    sget-object v30, Lnet/sourceforge/jaad/aac/error/HCR;->MAX_CW_LEN:[I

    move-object/from16 v31, v7

    aget v7, v30, v2

    invoke-static {v7, v14}, Ljava/lang/Math;->min(II)I

    move-result v7

    move-object/from16 v30, v8

    move/from16 v32, v9

    move/from16 v9, v22

    const/4 v8, 0x0

    :goto_8
    if-ge v8, v1, :cond_8

    mul-int v22, v17, v1

    move/from16 v33, v1

    add-int v1, v8, v22

    if-ge v1, v4, :cond_8

    aget v22, v6, v0

    aget-object v34, v12, v0

    aget v34, v34, v15

    add-int v22, v22, v34

    mul-int v1, v1, v5

    add-int v1, v22, v1

    if-nez v20, :cond_7

    move/from16 v34, v4

    add-int v4, v9, v7

    if-gt v4, v13, :cond_4

    aget-object v1, p2, v18

    move-object/from16 v9, p1

    invoke-virtual {v1, v7, v9}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->readSegment(ILnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    aget-object v1, p2, v18

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->rewindReverse()V

    add-int/lit8 v18, v18, 0x1

    move v9, v4

    move/from16 v35, v5

    move-object/from16 v36, v6

    move/from16 v37, v7

    move-object/from16 v38, v10

    const/4 v4, 0x0

    goto/16 :goto_b

    :cond_4
    move-object/from16 v4, p1

    if-ge v9, v13, :cond_6

    sub-int v9, v13, v9

    move/from16 v35, v5

    aget-object v5, p2, v18

    invoke-virtual {v5, v9, v4}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->readSegment(ILnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    aget-object v5, p2, v18

    iget v4, v5, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    add-int/lit8 v20, v18, -0x1

    move-object/from16 v36, v6

    aget-object v6, p2, v20

    iget v6, v6, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    add-int/2addr v4, v6

    iput v4, v5, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    aget-object v4, p2, v18

    invoke-virtual {v4}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->rewindReverse()V

    aget-object v4, p2, v20

    iget v4, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    const/16 v5, 0x20

    if-le v4, v5, :cond_5

    aget-object v4, p2, v20

    aget-object v6, p2, v18

    iget v6, v6, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    move/from16 v37, v7

    aget-object v7, p2, v20

    move-object/from16 v38, v10

    iget v10, v7, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    sub-int/2addr v10, v5

    invoke-virtual {v7, v10}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->showBits(I)I

    move-result v7

    add-int/2addr v6, v7

    iput v6, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    aget-object v4, p2, v20

    aget-object v6, p2, v18

    iget v6, v6, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    aget-object v7, p2, v20

    invoke-virtual {v7, v5}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->showBits(I)I

    move-result v5

    add-int/2addr v6, v5

    iput v6, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    goto :goto_9

    :cond_5
    move/from16 v37, v7

    move-object/from16 v38, v10

    aget-object v4, p2, v20

    aget-object v5, p2, v18

    iget v5, v5, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    aget-object v6, p2, v20

    iget v7, v6, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    invoke-virtual {v6, v7}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->showBits(I)I

    move-result v6

    add-int/2addr v5, v6

    iput v5, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    aget-object v4, p2, v20

    aget-object v5, p2, v18

    iget v5, v5, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    iput v5, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    :goto_9
    aget-object v4, p2, v20

    iget v5, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    add-int/2addr v5, v9

    iput v5, v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    goto :goto_a

    :cond_6
    move/from16 v35, v5

    move-object/from16 v36, v6

    move/from16 v37, v7

    move-object/from16 v38, v10

    :goto_a
    const/4 v4, 0x0

    aget-object v5, v16, v4

    invoke-static {v5, v1, v2}, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->access$000(Lnet/sourceforge/jaad/aac/error/HCR$Codeword;II)V

    move v9, v13

    const/16 v20, 0x1

    goto :goto_b

    :cond_7
    move/from16 v34, v4

    move/from16 v35, v5

    move-object/from16 v36, v6

    move/from16 v37, v7

    move-object/from16 v38, v10

    const/4 v4, 0x0

    sub-int v5, v19, v18

    aget-object v5, v16, v5

    invoke-static {v5, v1, v2}, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->access$000(Lnet/sourceforge/jaad/aac/error/HCR$Codeword;II)V

    :goto_b
    add-int/lit8 v19, v19, 0x1

    add-int/lit8 v8, v8, 0x1

    move/from16 v1, v33

    move/from16 v4, v34

    move/from16 v5, v35

    move-object/from16 v6, v36

    move/from16 v7, v37

    move-object/from16 v10, v38

    goto/16 :goto_8

    :cond_8
    move-object/from16 v36, v6

    move-object/from16 v38, v10

    const/4 v4, 0x0

    move/from16 v22, v9

    goto :goto_c

    :cond_9
    move-object/from16 v28, v1

    move-object/from16 v29, v4

    move/from16 v27, v5

    move-object/from16 v36, v6

    move-object/from16 v31, v7

    move-object/from16 v30, v8

    move/from16 v32, v9

    move-object/from16 v38, v10

    const/4 v4, 0x0

    :goto_c
    add-int/lit8 v3, v3, 0x1

    move/from16 v5, v27

    move-object/from16 v1, v28

    move-object/from16 v4, v29

    move-object/from16 v8, v30

    move-object/from16 v7, v31

    move/from16 v9, v32

    move-object/from16 v6, v36

    move-object/from16 v10, v38

    goto/16 :goto_6

    :cond_a
    move-object/from16 v28, v1

    move-object/from16 v29, v4

    move/from16 v27, v5

    move-object/from16 v36, v6

    move-object/from16 v31, v7

    move-object/from16 v30, v8

    move/from16 v32, v9

    move-object/from16 v38, v10

    const/4 v4, 0x0

    add-int/lit8 v0, v0, 0x1

    move/from16 v2, v26

    move-object/from16 v4, v29

    goto/16 :goto_5

    :cond_b
    move-object/from16 v28, v1

    move/from16 v26, v2

    move-object/from16 v29, v4

    move/from16 v27, v5

    move-object/from16 v36, v6

    move-object/from16 v31, v7

    move-object/from16 v30, v8

    move/from16 v32, v9

    move-object/from16 v38, v10

    const/4 v4, 0x0

    add-int/lit8 v17, v17, 0x1

    move/from16 v3, v23

    move/from16 v0, v25

    move-object/from16 v4, v29

    goto/16 :goto_4

    :cond_c
    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v22

    move/from16 v3, v23

    move/from16 v15, v24

    move/from16 v0, v25

    goto/16 :goto_3

    :cond_d
    move/from16 v25, v0

    move-object/from16 v28, v1

    move/from16 v26, v2

    move/from16 v23, v3

    move-object/from16 v29, v4

    move/from16 v27, v5

    move-object/from16 v36, v6

    move-object/from16 v31, v7

    move-object/from16 v30, v8

    move-object/from16 v38, v10

    const/4 v4, 0x0

    add-int/lit8 v0, v25, 0x1

    move/from16 v9, p3

    move-object/from16 v15, v21

    move-object/from16 v4, v29

    goto/16 :goto_2

    :cond_e
    move/from16 v0, v17

    const/4 v4, 0x0

    if-eqz v0, :cond_16

    div-int v1, v18, v0

    const/4 v15, 0x1

    :goto_d
    if-gt v15, v1, :cond_15

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_13

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v0, :cond_12

    add-int v5, v2, v3

    rem-int/2addr v5, v0

    mul-int v17, v15, v0

    add-int v17, v3, v17

    sub-int v6, v17, v0

    sub-int v7, v18, v0

    if-lt v6, v7, :cond_f

    goto :goto_10

    :cond_f
    aget-object v7, v16, v6

    iget v7, v7, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->decoded:I

    if-nez v7, :cond_11

    aget-object v7, p2, v5

    iget v7, v7, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    if-lez v7, :cond_11

    aget-object v7, v16, v6

    iget-object v7, v7, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->bits:Lnet/sourceforge/jaad/aac/error/BitsBuffer;

    iget v7, v7, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    if-eqz v7, :cond_10

    aget-object v7, p2, v5

    aget-object v6, v16, v6

    iget-object v6, v6, Lnet/sourceforge/jaad/aac/error/HCR$Codeword;->bits:Lnet/sourceforge/jaad/aac/error/BitsBuffer;

    invoke-virtual {v7, v6}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->concatBits(Lnet/sourceforge/jaad/aac/error/BitsBuffer;)V

    :cond_10
    aget-object v5, p2, v5

    iget v5, v5, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    :cond_11
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_12
    :goto_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_13
    const/4 v2, 0x0

    :goto_11
    if-ge v2, v0, :cond_14

    aget-object v3, p2, v2

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->rewindReverse()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_14
    add-int/lit8 v15, v15, 0x1

    goto :goto_d

    :cond_15
    return-void

    :cond_16
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    const-string v1, "no segments _in HCR"

    invoke-direct {v0, v1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    const-string v1, "length of longest HCR codeword out of range"

    invoke-direct {v0, v1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_13

    :goto_12
    throw v0

    :goto_13
    goto :goto_12

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private static isGoodCB(II)Z
    .locals 3

    const/16 v0, 0xb

    const/4 v1, 0x0

    if-lez p1, :cond_0

    if-le p1, v0, :cond_1

    :cond_0
    const/16 v2, 0x10

    if-lt p1, v2, :cond_4

    const/16 v2, 0x1f

    if-gt p1, v2, :cond_4

    :cond_1
    const/4 v2, 0x1

    if-ge p0, v0, :cond_3

    if-eq p1, p0, :cond_2

    add-int/2addr p0, v2

    if-ne p1, p0, :cond_4

    :cond_2
    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    if-ne p1, p0, :cond_4

    goto :goto_0

    :cond_4
    :goto_1
    return v1
.end method
