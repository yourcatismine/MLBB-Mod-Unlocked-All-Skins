.class public Lorg/jcodec/codecs/vpx/FilterUtil;
.super Ljava/lang/Object;
.source "FilterUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/vpx/FilterUtil$Segment;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)I
    .locals 0

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/FilterUtil;->minus128(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(I)I
    .locals 0

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/FilterUtil;->clipSigned(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(I)I
    .locals 0

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/FilterUtil;->clipPlus128(I)I

    move-result p0

    return p0
.end method

.method private static clipPlus128(I)I
    .locals 0

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/FilterUtil;->clipSigned(I)I

    move-result p0

    add-int/lit16 p0, p0, 0x80

    return p0
.end method

.method private static clipSigned(I)I
    .locals 1

    const/16 v0, -0x80

    if-ge p0, v0, :cond_0

    const/16 p0, -0x80

    goto :goto_0

    :cond_0
    const/16 v0, 0x7f

    if-le p0, v0, :cond_1

    const/16 p0, 0x7f

    :cond_1
    :goto_0
    return p0
.end method

.method public static loopFilterUV([[Lorg/jcodec/codecs/vpx/Macroblock;IZ)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, v0

    const/4 v5, 0x2

    sub-int/2addr v4, v5

    if-ge v3, v4, :cond_f

    const/4 v4, 0x0

    :goto_1
    aget-object v6, v0, v2

    array-length v6, v6

    sub-int/2addr v6, v5

    if-ge v4, v6, :cond_e

    add-int/lit8 v6, v3, 0x1

    aget-object v7, v0, v6

    add-int/lit8 v8, v4, 0x1

    aget-object v7, v7, v8

    iget v9, v7, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    if-eqz v9, :cond_d

    iget v10, v7, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    const/4 v11, 0x4

    const/4 v12, 0x1

    if-lez v1, :cond_1

    if-le v1, v11, :cond_0

    const/4 v13, 0x2

    goto :goto_2

    :cond_0
    const/4 v13, 0x1

    :goto_2
    shr-int/2addr v10, v13

    rsub-int/lit8 v13, v1, 0x9

    if-le v10, v13, :cond_1

    move v10, v13

    :cond_1
    if-nez v10, :cond_2

    const/4 v10, 0x1

    :cond_2
    if-eqz p2, :cond_c

    const/16 v13, 0x28

    if-lt v9, v13, :cond_3

    const/4 v13, 0x2

    goto :goto_3

    :cond_3
    const/16 v13, 0xf

    if-lt v9, v13, :cond_4

    const/4 v13, 0x1

    goto :goto_3

    :cond_4
    const/4 v13, 0x0

    :goto_3
    add-int/lit8 v14, v9, 0x2

    mul-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v10

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v9, v10

    if-lez v4, :cond_6

    aget-object v4, v0, v6

    add-int/lit8 v15, v8, -0x1

    aget-object v4, v4, v15

    const/4 v15, 0x0

    :goto_4
    if-ge v15, v5, :cond_6

    iget-object v5, v7, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v15

    aget-object v5, v5, v2

    iget-object v11, v4, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v11, v11, v15

    aget-object v11, v11, v12

    iget-object v12, v7, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v15

    aget-object v12, v12, v2

    iget-object v2, v4, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v2, v2, v15

    const/16 v16, 0x1

    aget-object v2, v2, v16

    move-object/from16 v17, v4

    const/4 v1, 0x0

    :goto_5
    const/4 v4, 0x4

    if-ge v1, v4, :cond_5

    invoke-static {v5, v11, v1}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->horizontal(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v4

    invoke-virtual {v4, v13, v10, v14}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterMb(III)V

    invoke-virtual {v4, v5, v11, v1}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyHorizontally(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    invoke-static {v12, v2, v1}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->horizontal(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v4

    invoke-virtual {v4, v13, v10, v14}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterMb(III)V

    invoke-virtual {v4, v12, v2, v1}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyHorizontally(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, p1

    move-object/from16 v4, v17

    const/4 v2, 0x0

    const/4 v5, 0x2

    const/4 v11, 0x4

    const/4 v12, 0x1

    goto :goto_4

    :cond_6
    iget-boolean v1, v7, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    if-nez v1, :cond_8

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x2

    if-ge v1, v2, :cond_8

    iget-object v2, v7, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v2, v2, v1

    const/4 v4, 0x0

    aget-object v2, v2, v4

    iget-object v5, v7, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v1

    const/4 v11, 0x1

    aget-object v5, v5, v11

    iget-object v12, v7, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v1

    aget-object v12, v12, v4

    iget-object v4, v7, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, v1

    aget-object v4, v4, v11

    const/4 v11, 0x0

    :goto_7
    const/4 v15, 0x4

    if-ge v11, v15, :cond_7

    invoke-static {v5, v2, v11}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->horizontal(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v15

    invoke-virtual {v15, v13, v10, v9}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterSb(III)V

    invoke-virtual {v15, v5, v2, v11}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyHorizontally(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    invoke-static {v4, v12, v11}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->horizontal(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v15

    invoke-virtual {v15, v13, v10, v9}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterSb(III)V

    invoke-virtual {v15, v4, v12, v11}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyHorizontally(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_8
    if-lez v3, :cond_a

    add-int/lit8 v6, v6, -0x1

    aget-object v1, v0, v6

    aget-object v1, v1, v8

    const/4 v2, 0x2

    const/4 v4, 0x0

    :goto_8
    if-ge v4, v2, :cond_a

    iget-object v2, v1, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v5, 0x1

    aget-object v2, v2, v5

    aget-object v2, v2, v4

    iget-object v6, v7, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v11, 0x0

    aget-object v6, v6, v11

    aget-object v6, v6, v4

    iget-object v12, v1, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v5

    aget-object v5, v12, v4

    iget-object v12, v7, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v11

    aget-object v11, v12, v4

    const/4 v12, 0x0

    :goto_9
    const/4 v15, 0x4

    if-ge v12, v15, :cond_9

    invoke-static {v6, v2, v12}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->vertical(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v15

    invoke-virtual {v15, v13, v10, v14}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterMb(III)V

    invoke-virtual {v15, v6, v2, v12}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyVertically(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    invoke-static {v11, v5, v12}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->vertical(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v15

    invoke-virtual {v15, v13, v10, v14}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterMb(III)V

    invoke-virtual {v15, v11, v5, v12}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyVertically(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    :cond_9
    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x2

    goto :goto_8

    :cond_a
    iget-boolean v1, v7, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    if-nez v1, :cond_d

    const/4 v1, 0x2

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v1, :cond_d

    iget-object v2, v7, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v5, 0x0

    aget-object v2, v2, v5

    aget-object v2, v2, v4

    iget-object v6, v7, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v11, 0x1

    aget-object v6, v6, v11

    aget-object v6, v6, v4

    iget-object v12, v7, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v5

    aget-object v12, v12, v4

    iget-object v14, v7, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v14, v14, v11

    aget-object v14, v14, v4

    const/4 v1, 0x4

    const/4 v15, 0x0

    :goto_b
    if-ge v15, v1, :cond_b

    invoke-static {v6, v2, v15}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->vertical(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v1

    invoke-virtual {v1, v13, v10, v9}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterSb(III)V

    invoke-virtual {v1, v6, v2, v15}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyVertically(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    invoke-static {v14, v12, v15}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->vertical(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v1

    invoke-virtual {v1, v13, v10, v9}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterSb(III)V

    invoke-virtual {v1, v14, v12, v15}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyVertically(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v15, v15, 0x1

    const/4 v1, 0x4

    goto :goto_b

    :cond_b
    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x2

    goto :goto_a

    :cond_c
    new-instance v0, Lorg/jcodec/api/NotImplementedException;

    const-string v1, "TODO: non-key frames are not supported yet."

    invoke-direct {v0, v1}, Lorg/jcodec/api/NotImplementedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    const/4 v5, 0x0

    move/from16 v1, p1

    move v4, v8

    const/4 v2, 0x0

    const/4 v5, 0x2

    goto/16 :goto_1

    :cond_e
    const/4 v5, 0x0

    add-int/lit8 v3, v3, 0x1

    move/from16 v1, p1

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_f
    return-void
.end method

.method public static loopFilterY([[Lorg/jcodec/codecs/vpx/Macroblock;IZ)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, v0

    const/4 v5, 0x2

    sub-int/2addr v4, v5

    if-ge v3, v4, :cond_12

    const/4 v4, 0x0

    :goto_1
    aget-object v6, v0, v2

    array-length v6, v6

    sub-int/2addr v6, v5

    if-ge v4, v6, :cond_11

    add-int/lit8 v6, v3, 0x1

    aget-object v7, v0, v6

    add-int/lit8 v8, v4, 0x1

    aget-object v7, v7, v8

    iget v9, v7, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    if-eqz v9, :cond_f

    iget v10, v7, Lorg/jcodec/codecs/vpx/Macroblock;->filterLevel:I

    const/4 v11, 0x4

    const/4 v12, 0x1

    if-lez v1, :cond_1

    if-le v1, v11, :cond_0

    const/4 v13, 0x2

    goto :goto_2

    :cond_0
    const/4 v13, 0x1

    :goto_2
    shr-int/2addr v10, v13

    rsub-int/lit8 v13, v1, 0x9

    if-le v10, v13, :cond_1

    move v10, v13

    :cond_1
    if-nez v10, :cond_2

    const/4 v10, 0x1

    :cond_2
    if-eqz p2, :cond_e

    const/16 v13, 0x28

    if-lt v9, v13, :cond_3

    const/4 v13, 0x2

    goto :goto_3

    :cond_3
    const/16 v13, 0xf

    if-lt v9, v13, :cond_4

    const/4 v13, 0x1

    goto :goto_3

    :cond_4
    const/4 v13, 0x0

    :goto_3
    add-int/lit8 v14, v9, 0x2

    mul-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v10

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v9, v10

    const/4 v15, 0x3

    if-lez v4, :cond_6

    aget-object v6, v0, v6

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v4, v12

    aget-object v4, v6, v4

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v11, :cond_6

    iget-object v5, v7, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v6

    aget-object v5, v5, v2

    iget-object v2, v4, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v2, v2, v6

    aget-object v2, v2, v15

    const/4 v15, 0x0

    :goto_5
    if-ge v15, v11, :cond_5

    invoke-static {v5, v2, v15}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->horizontal(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v12

    invoke-virtual {v12, v13, v10, v14}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterMb(III)V

    invoke-virtual {v12, v5, v2, v15}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyHorizontally(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v15, v15, 0x1

    const/4 v12, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x2

    const/4 v12, 0x1

    const/4 v15, 0x3

    goto :goto_4

    :cond_6
    iget-boolean v2, v7, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    if-nez v2, :cond_9

    const/4 v2, 0x1

    :goto_6
    if-ge v2, v11, :cond_9

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v11, :cond_8

    iget-object v5, v7, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v4

    add-int/lit8 v6, v2, -0x1

    aget-object v5, v5, v6

    iget-object v6, v7, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v6, v6, v4

    aget-object v6, v6, v2

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v11, :cond_7

    invoke-static {v6, v5, v12}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->horizontal(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v15

    invoke-virtual {v15, v13, v10, v9}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterSb(III)V

    invoke-virtual {v15, v6, v5, v12}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyHorizontally(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_9
    if-lez v3, :cond_b

    add-int/lit8 v2, v3, -0x1

    const/4 v4, 0x1

    add-int/2addr v2, v4

    aget-object v2, v0, v2

    aget-object v2, v2, v8

    const/4 v5, 0x0

    :goto_9
    if-ge v5, v11, :cond_b

    iget-object v6, v2, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v12, 0x3

    aget-object v6, v6, v12

    aget-object v6, v6, v5

    iget-object v15, v7, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/16 v16, 0x0

    aget-object v15, v15, v16

    aget-object v15, v15, v5

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v11, :cond_a

    invoke-static {v15, v6, v4}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->vertical(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v12

    invoke-virtual {v12, v13, v10, v14}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterMb(III)V

    invoke-virtual {v12, v15, v6, v4}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyVertically(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v4, v4, 0x1

    const/4 v12, 0x3

    goto :goto_a

    :cond_a
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x1

    goto :goto_9

    :cond_b
    const/16 v16, 0x0

    iget-boolean v2, v7, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    if-nez v2, :cond_10

    const/4 v12, 0x1

    :goto_b
    if-ge v12, v11, :cond_10

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v11, :cond_d

    iget-object v4, v7, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    add-int/lit8 v5, v12, -0x1

    aget-object v4, v4, v5

    aget-object v4, v4, v2

    iget-object v5, v7, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v12

    aget-object v5, v5, v2

    const/4 v6, 0x0

    :goto_d
    if-ge v6, v11, :cond_c

    invoke-static {v5, v4, v6}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->vertical(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)Lorg/jcodec/codecs/vpx/FilterUtil$Segment;

    move-result-object v14

    invoke-virtual {v14, v13, v10, v9}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->filterSb(III)V

    invoke-virtual {v14, v5, v4, v6}, Lorg/jcodec/codecs/vpx/FilterUtil$Segment;->applyVertically(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;Lorg/jcodec/codecs/vpx/Macroblock$Subblock;I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_d
    add-int/lit8 v12, v12, 0x1

    goto :goto_b

    :cond_e
    new-instance v0, Lorg/jcodec/api/NotImplementedException;

    const-string v1, "TODO: non-key frames are not supported yet"

    invoke-direct {v0, v1}, Lorg/jcodec/api/NotImplementedException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    const/16 v16, 0x0

    :cond_10
    move v4, v8

    const/4 v2, 0x0

    const/4 v5, 0x2

    goto/16 :goto_1

    :cond_11
    const/16 v16, 0x0

    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_12
    return-void
.end method

.method private static minus128(I)I
    .locals 0

    add-int/lit8 p0, p0, -0x80

    return p0
.end method
