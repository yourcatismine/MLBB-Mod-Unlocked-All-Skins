.class public Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
.super Lorg/jcodec/codecs/vpx/vp9/ModeInfo;
.source "InterModeInfo.java"


# instance fields
.field private mvl0:J

.field private mvl1:J

.field private mvl2:J

.field private mvl3:J


# direct methods
.method public constructor <init>(IZIIII)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;-><init>(IZIIII)V

    return-void
.end method

.method public constructor <init>(IZIIIIJJJJ)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/jcodec/codecs/vpx/vp9/ModeInfo;-><init>(IZIIII)V

    iput-wide p7, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl0:J

    iput-wide p9, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl1:J

    iput-wide p11, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl2:J

    iput-wide p13, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl3:J

    return-void
.end method

.method private static clampMvCol(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;I)I
    .locals 2

    shl-int/lit8 v0, p0, 0x6

    neg-int v0, v0

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getMiFrameWidth()I

    move-result p2

    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget p1, v1, p1

    sub-int/2addr p2, p1

    sub-int/2addr p2, p0

    shl-int/lit8 p0, p2, 0x6

    add-int/lit8 v0, v0, -0x80

    add-int/lit16 p0, p0, 0x80

    invoke-static {v0, p0, p3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clip3(III)I

    move-result p0

    return p0
.end method

.method private static clampMvRow(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;I)I
    .locals 2

    shl-int/lit8 v0, p0, 0x6

    neg-int v0, v0

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getMiFrameHeight()I

    move-result p2

    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget p1, v1, p1

    sub-int/2addr p2, p1

    sub-int/2addr p2, p0

    shl-int/lit8 p0, p2, 0x6

    add-int/lit8 v0, v0, -0x80

    add-int/lit16 p0, p0, 0x80

    invoke-static {v0, p0, p3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clip3(III)I

    move-result p0

    return p0
.end method

.method private static clampMvs(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;J)J
    .locals 3

    const/4 v0, 0x0

    invoke-static {p4, p5, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {p4, p5, v1}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p4

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result p5

    invoke-static {p0, p2, p3, p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clampMvCol(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;I)I

    move-result p5

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result v1

    invoke-static {p1, p2, p3, v1}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clampMvRow(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;I)I

    move-result v1

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result v2

    invoke-static {p0, p2, p3, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clampMvCol(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;I)I

    move-result p0

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result v2

    invoke-static {p1, p2, p3, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clampMvRow(IILorg/jcodec/codecs/vpx/vp9/DecodingContext;I)I

    move-result p1

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result p2

    invoke-static {p5, v1, p2}, Lorg/jcodec/codecs/vpx/vp9/MV;->create(III)I

    move-result p2

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result p3

    invoke-static {p0, p1, p3}, Lorg/jcodec/codecs/vpx/vp9/MV;->create(III)I

    move-result p0

    invoke-static {p2, p0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->create(II)J

    move-result-wide p0

    return-wide p0
.end method

.method private static clearHp(Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)J
    .locals 3

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isAllowHpMv()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->largeMv(I)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result v1

    and-int/lit8 v1, v1, -0x2

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result v2

    and-int/lit8 v2, v2, -0x2

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result v0

    invoke-static {v1, v2, v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->create(III)I

    move-result v0

    :cond_1
    const/4 v1, 0x1

    invoke-static {p1, p2, v1}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p1

    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isAllowHpMv()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->largeMv(I)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result p0

    and-int/lit8 p0, p0, -0x2

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result p2

    and-int/lit8 p2, p2, -0x2

    invoke-static {p1}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result p1

    invoke-static {p0, p2, p1}, Lorg/jcodec/codecs/vpx/vp9/MV;->create(III)I

    move-result p1

    :cond_3
    invoke-static {v0, p1}, Lorg/jcodec/codecs/vpx/vp9/MVList;->create(II)J

    move-result-wide p0

    return-wide p0
.end method

.method private static clip3(III)I
    .locals 0

    if-ge p2, p0, :cond_0

    goto :goto_0

    :cond_0
    if-le p2, p1, :cond_1

    move p0, p1

    goto :goto_0

    :cond_1
    move p0, p2

    :goto_0
    return p0
.end method

.method public static findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J
    .locals 19

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftMVs()[[J

    move-result-object v9

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveMVs()[[J

    move-result-object v10

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveLeftMVs()[[J

    move-result-object v11

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeft4x4MVs()[J

    move-result-object v12

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAbove4x4MVs()[J

    move-result-object v13

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks:[[I

    aget-object v0, v0, p2

    const/4 v14, 0x0

    aget v3, v0, v14

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks:[[I

    aget-object v0, v0, p2

    const/4 v15, 0x1

    aget v16, v0, v15

    move-object v0, v9

    move-object v1, v10

    move-object v2, v11

    move/from16 v4, p1

    move/from16 v5, p0

    move-object/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->getMV([[J[[J[[JIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)J

    move-result-wide v17

    move/from16 v3, v16

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->getMV([[J[[J[[JIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    const/4 v6, 0x2

    if-ne v8, v15, :cond_1

    cmp-long v4, v17, v2

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    rem-int/lit8 v2, p1, 0x8

    aget-wide v2, v12, v2

    :goto_0
    move-wide/from16 v17, v2

    goto :goto_1

    :cond_1
    if-ne v8, v6, :cond_3

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    move-wide v0, v2

    goto :goto_1

    :cond_2
    aget-wide v0, v13, p0

    :cond_3
    :goto_1
    move-wide/from16 v2, v17

    const-wide/16 v12, 0x0

    cmp-long v4, v2, v12

    if-eqz v4, :cond_4

    const/4 v4, 0x1

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    cmp-long v5, v0, v12

    if-eqz v5, :cond_5

    const/4 v5, 0x1

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    :goto_3
    or-int/2addr v4, v5

    invoke-static {v7, v12, v13, v2, v3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processCandidate(IJJ)J

    move-result-wide v2

    invoke-static {v7, v2, v3, v0, v1}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processCandidate(IJJ)J

    move-result-wide v0

    move v8, v4

    const/4 v3, 0x2

    move-wide v4, v0

    :goto_4
    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks:[[I

    aget-object v0, v0, p2

    array-length v0, v0

    if-ge v3, v0, :cond_7

    invoke-static {v4, v5}, Lorg/jcodec/codecs/vpx/vp9/MVList;->size(J)I

    move-result v0

    if-ge v0, v6, :cond_7

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks:[[I

    aget-object v0, v0, p2

    aget v16, v0, v3

    move-object v0, v9

    move-object v1, v10

    move-object v2, v11

    move/from16 v17, v3

    move/from16 v3, v16

    move-wide v14, v4

    move/from16 v4, p1

    move/from16 v5, p0

    move-object/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->getMV([[J[[J[[JIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)J

    move-result-wide v0

    cmp-long v2, v0, v12

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_5

    :cond_6
    const/4 v2, 0x0

    :goto_5
    or-int/2addr v8, v2

    invoke-static {v7, v14, v15, v0, v1}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processCandidate(IJJ)J

    move-result-wide v4

    add-int/lit8 v3, v17, 0x1

    const/4 v6, 0x2

    const/4 v14, 0x0

    const/4 v15, 0x1

    goto :goto_4

    :cond_7
    move-wide v14, v4

    invoke-static {v14, v15}, Lorg/jcodec/codecs/vpx/vp9/MVList;->size(J)I

    move-result v0

    const/4 v12, 0x2

    if-ge v0, v12, :cond_8

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isUsePrevFrameMvs()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getPrevFrameMv()[[J

    move-result-object v0

    aget-object v0, v0, p0

    aget-wide v1, v0, p1

    invoke-static {v7, v14, v15, v1, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processCandidate(IJJ)J

    move-result-wide v4

    goto :goto_6

    :cond_8
    move-wide v4, v14

    :goto_6
    invoke-static {v4, v5}, Lorg/jcodec/codecs/vpx/vp9/MVList;->size(J)I

    move-result v0

    if-ge v0, v12, :cond_a

    if-eqz v8, :cond_a

    move-wide v13, v4

    const/4 v8, 0x0

    :goto_7
    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks:[[I

    aget-object v0, v0, p2

    array-length v0, v0

    if-ge v8, v0, :cond_9

    invoke-static {v13, v14}, Lorg/jcodec/codecs/vpx/vp9/MVList;->size(J)I

    move-result v0

    if-ge v0, v12, :cond_9

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks:[[I

    aget-object v0, v0, p2

    aget v3, v0, v8

    move-object v0, v9

    move-object v1, v10

    move-object v2, v11

    move/from16 v4, p1

    move/from16 v5, p0

    move-object/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->getMV([[J[[J[[JIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)J

    move-result-wide v4

    move/from16 v0, p3

    move-object/from16 v1, p5

    move-wide v2, v13

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processNECandidate(ILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)J

    move-result-wide v13

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_9
    move-wide v2, v13

    goto :goto_8

    :cond_a
    move-wide v2, v4

    :goto_8
    invoke-static {v2, v3}, Lorg/jcodec/codecs/vpx/vp9/MVList;->size(J)I

    move-result v0

    if-ge v0, v12, :cond_b

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isUsePrevFrameMvs()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getPrevFrameMv()[[J

    move-result-object v0

    aget-object v0, v0, p0

    aget-wide v4, v0, p1

    move/from16 v0, p3

    move-object/from16 v1, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processNECandidate(ILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)J

    move-result-wide v0

    move-wide v4, v0

    goto :goto_9

    :cond_b
    move-wide v4, v2

    :goto_9
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clampMvs(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;J)J

    move-result-wide v0

    if-eqz p6, :cond_c

    move-object/from16 v2, p5

    invoke-static {v2, v0, v1}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->clearHp(Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)J

    move-result-wide v0

    :cond_c
    return-wide v0
.end method

.method private static getMV([[J[[J[[JIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)J
    .locals 7

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v0

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v1

    invoke-virtual {p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result p6

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0x0

    packed-switch p3, :pswitch_data_0

    return-wide v5

    :pswitch_0
    add-int/2addr v0, v2

    if-lt p5, v0, :cond_0

    if-le p4, v2, :cond_0

    aget-object p0, p2, v2

    aget-wide v5, p0, v2

    :cond_0
    return-wide v5

    :pswitch_1
    add-int/2addr v0, v4

    if-lt p5, v0, :cond_1

    if-le p4, v4, :cond_1

    aget-object p0, p2, v4

    aget-wide v5, p0, v4

    :cond_1
    return-wide v5

    :pswitch_2
    if-lt p5, v0, :cond_2

    if-le p4, v4, :cond_2

    aget-object p0, p2, v4

    aget-wide v5, p0, v3

    :cond_2
    return-wide v5

    :pswitch_3
    add-int/2addr v0, v4

    if-lt p5, v0, :cond_3

    if-lez p4, :cond_3

    aget-object p0, p2, v3

    aget-wide v5, p0, v4

    :cond_3
    return-wide v5

    :pswitch_4
    if-le p4, v2, :cond_4

    aget-object p0, p1, v2

    aget-wide v5, p0, p5

    :cond_4
    return-wide v5

    :pswitch_5
    add-int/2addr v0, v2

    if-lt p5, v0, :cond_5

    aget-object p0, p0, v2

    rem-int/lit8 p4, p4, 0x8

    aget-wide v5, p0, p4

    :cond_5
    return-wide v5

    :pswitch_6
    if-le p4, v4, :cond_6

    aget-object p0, p1, v4

    aget-wide v5, p0, p5

    :cond_6
    return-wide v5

    :pswitch_7
    add-int/2addr v0, v4

    if-lt p5, v0, :cond_7

    aget-object p0, p0, v4

    rem-int/lit8 p4, p4, 0x8

    aget-wide v5, p0, p4

    :cond_7
    return-wide v5

    :pswitch_8
    if-lt p5, v0, :cond_8

    if-lez p4, :cond_8

    aget-object p0, p2, v3

    aget-wide v5, p0, v3

    :cond_8
    return-wide v5

    :pswitch_9
    if-lt p5, v0, :cond_9

    add-int/lit8 v1, v1, -0x6

    if-ge p4, v1, :cond_9

    aget-object p0, p0, v3

    rem-int/lit8 p4, p4, 0x8

    add-int/lit8 p4, p4, 0x6

    aget-wide v5, p0, p4

    :cond_9
    return-wide v5

    :pswitch_a
    if-lez p4, :cond_a

    add-int/lit8 p6, p6, -0x4

    if-ge p5, p6, :cond_a

    aget-object p0, p1, v3

    add-int/lit8 p5, p5, 0x4

    aget-wide v5, p0, p5

    :cond_a
    return-wide v5

    :pswitch_b
    if-lt p5, v0, :cond_b

    add-int/lit8 v1, v1, -0x4

    if-ge p4, v1, :cond_b

    aget-object p0, p0, v3

    rem-int/lit8 p4, p4, 0x8

    add-int/lit8 p4, p4, 0x4

    aget-wide v5, p0, p4

    :cond_b
    return-wide v5

    :pswitch_c
    if-lez p4, :cond_c

    sub-int/2addr p6, v2

    if-ge p5, p6, :cond_c

    aget-object p0, p1, v3

    add-int/2addr p5, v2

    aget-wide v5, p0, p5

    :cond_c
    return-wide v5

    :pswitch_d
    if-lt p5, v0, :cond_d

    sub-int/2addr v1, v2

    if-ge p4, v1, :cond_d

    aget-object p0, p0, v3

    rem-int/lit8 p4, p4, 0x8

    add-int/2addr p4, v2

    aget-wide v5, p0, p4

    :cond_d
    return-wide v5

    :pswitch_e
    if-lez p4, :cond_e

    add-int/lit8 p6, p6, -0x3

    if-ge p5, p6, :cond_e

    aget-object p0, p1, v3

    add-int/lit8 p5, p5, 0x3

    aget-wide v5, p0, p5

    :cond_e
    return-wide v5

    :pswitch_f
    if-lt p5, v0, :cond_f

    add-int/lit8 v1, v1, -0x3

    if-ge p4, v1, :cond_f

    aget-object p0, p0, v3

    rem-int/lit8 p4, p4, 0x8

    add-int/lit8 p4, p4, 0x3

    aget-wide v5, p0, p4

    :cond_f
    return-wide v5

    :pswitch_10
    if-lez p4, :cond_10

    sub-int/2addr p6, v4

    if-ge p5, p6, :cond_10

    aget-object p0, p1, v3

    add-int/2addr p5, v4

    aget-wide v5, p0, p5

    :cond_10
    return-wide v5

    :pswitch_11
    if-lt p5, v0, :cond_11

    sub-int/2addr v1, v4

    if-ge p4, v1, :cond_11

    aget-object p0, p0, v3

    rem-int/lit8 p4, p4, 0x8

    add-int/2addr p4, v4

    aget-wide v5, p0, p4

    :cond_11
    return-wide v5

    :pswitch_12
    if-lez p4, :cond_12

    aget-object p0, p1, v3

    aget-wide v5, p0, p5

    :cond_12
    return-wide v5

    :pswitch_13
    if-lt p5, v0, :cond_13

    aget-object p0, p0, v3

    rem-int/lit8 p4, p4, 0x8

    aget-wide v5, p0, p4

    :cond_13
    return-wide v5

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getMode([I[IIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 3

    const/4 v0, -0x1

    if-eqz p2, :cond_a

    const/4 v1, 0x1

    if-eq p2, v1, :cond_8

    const/4 v2, 0x2

    if-eq p2, v2, :cond_6

    const/4 v2, 0x3

    if-eq p2, v2, :cond_4

    const/4 v1, 0x4

    if-eq p2, v1, :cond_2

    const/4 p0, 0x5

    if-eq p2, p0, :cond_0

    return v0

    :cond_0
    if-lez p3, :cond_1

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result p0

    sub-int/2addr p0, v2

    if-ge p4, p0, :cond_1

    add-int/2addr p4, v2

    aget v0, p1, p4

    :cond_1
    return v0

    :cond_2
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result p1

    if-lt p4, p1, :cond_3

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result p1

    sub-int/2addr p1, v2

    if-ge p3, p1, :cond_3

    rem-int/lit8 p3, p3, 0x8

    add-int/2addr p3, v2

    aget v0, p0, p3

    :cond_3
    return v0

    :cond_4
    if-lez p3, :cond_5

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result p0

    sub-int/2addr p0, v1

    if-ge p4, p0, :cond_5

    add-int/2addr p4, v1

    aget v0, p1, p4

    :cond_5
    return v0

    :cond_6
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result p1

    if-lt p4, p1, :cond_7

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result p1

    sub-int/2addr p1, v1

    if-ge p3, p1, :cond_7

    rem-int/lit8 p3, p3, 0x8

    add-int/2addr p3, v1

    aget v0, p0, p3

    :cond_7
    return v0

    :cond_8
    if-lez p3, :cond_9

    aget v0, p1, p4

    :cond_9
    return v0

    :cond_a
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result p1

    if-lt p4, p1, :cond_b

    rem-int/lit8 p3, p3, 0x8

    aget v0, p0, p3

    :cond_b
    return v0
.end method

.method private static largeMv(I)Z
    .locals 3

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result v0

    const/16 v1, -0x40

    const/16 v2, 0x40

    if-ge v0, v2, :cond_0

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result v0

    if-gt v0, v1, :cond_1

    :cond_0
    invoke-static {p0}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result v0

    if-ge v0, v2, :cond_2

    invoke-static {p0}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result p0

    if-gt p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static predicSegmentId(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 7

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileWidth()I

    move-result v0

    sub-int/2addr v0, p0

    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v1, v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileHeight()I

    move-result v1

    sub-int/2addr v1, p1

    sget-object v2, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget p2, v2, p2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getPrevSegmentIds()[[I

    move-result-object p3

    const/4 v1, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v0, :cond_0

    add-int v5, p1, v3

    aget-object v5, p3, v5

    add-int v6, p0, v4

    aget v5, v5, v6

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static prepandSubMvBlk12(JI)J
    .locals 3

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->add(JI)J

    move-result-wide v0

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide v0

    invoke-static {p0, p1, p2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p0

    invoke-static {v0, v1, p0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p0

    return-wide p0
.end method

.method private static prepandSubMvBlk3(JIII)J
    .locals 2

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p4}, Lorg/jcodec/codecs/vpx/vp9/MVList;->add(JI)J

    move-result-wide v0

    invoke-static {v0, v1, p3}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p3

    invoke-static {p3, p4, p2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p2

    const/4 p4, 0x0

    invoke-static {p0, p1, p4}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    invoke-static {p2, p3, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p2

    invoke-static {p0, p1, p4}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p0

    invoke-static {p2, p3, p0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p0

    return-wide p0
.end method

.method private static processCandidate(IJJ)J
    .locals 2

    const/4 v0, 0x0

    invoke-static {p3, p4, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {p3, p4, v1}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p3

    invoke-static {v0}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result p4

    if-ne p4, p0, :cond_0

    invoke-static {p1, p2, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p1

    goto :goto_0

    :cond_0
    invoke-static {p3}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result p4

    if-ne p4, p0, :cond_1

    invoke-static {p1, p2, p3}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p1

    :cond_1
    :goto_0
    return-wide p1
.end method

.method private static processNECandidate(ILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)J
    .locals 4

    const/4 v0, 0x0

    invoke-static {p4, p5, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {p4, p5, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p4

    invoke-static {v1}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result p5

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result v3

    if-ne p5, v3, :cond_0

    invoke-static {v1}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result p5

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result v3

    if-ne p5, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-static {p0, p1, p2, p3, v1}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processNEComponent(ILorg/jcodec/codecs/vpx/vp9/DecodingContext;JI)J

    move-result-wide p2

    if-nez v0, :cond_1

    invoke-static {p0, p1, p2, p3, p4}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->processNEComponent(ILorg/jcodec/codecs/vpx/vp9/DecodingContext;JI)J

    move-result-wide p2

    :cond_1
    return-wide p2
.end method

.method private static processNEComponent(ILorg/jcodec/codecs/vpx/vp9/DecodingContext;JI)J
    .locals 2

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    if-eq v0, p0, :cond_0

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias(I)I

    move-result v0

    invoke-virtual {p1, p0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias(I)I

    move-result p1

    mul-int v0, v0, p1

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result p1

    mul-int p1, p1, v0

    invoke-static {p4}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result p4

    invoke-static {p1, p4, p0}, Lorg/jcodec/codecs/vpx/vp9/MV;->create(III)I

    move-result p0

    invoke-static {p2, p3, p0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->addUniq(JI)J

    move-result-wide p2

    :cond_0
    return-wide p2
.end method

.method public static read(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
    .locals 15

    move-object/from16 v7, p5

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentationEnabled()Z

    move-result v0

    const/4 v1, 0x0

    move v8, p0

    move/from16 v9, p1

    move/from16 v10, p2

    if-eqz v0, :cond_2

    invoke-static {p0, v9, v10, v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->predicSegmentId(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isUpdateSegmentMap()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentMapConditionalUpdate()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSegIdPredicted(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    invoke-static/range {p3 .. p4}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSegmentId(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;)I

    move-result v0

    :cond_1
    move v11, v0

    goto :goto_0

    :cond_2
    const/4 v11, 0x0

    :goto_0
    const/4 v0, 0x3

    invoke-virtual {v7, v11, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentFeatureActive(II)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_3

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSkipFlag(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v2

    move v12, v2

    goto :goto_1

    :cond_3
    const/4 v12, 0x1

    :goto_1
    const/4 v2, 0x2

    invoke-virtual {v7, v11, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSegmentFeature(II)I

    move-result v4

    if-eq v4, v0, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v7, v11, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentFeatureActive(II)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readIsInter(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v0

    :cond_5
    move v13, v0

    if-eqz v12, :cond_7

    if-nez v13, :cond_6

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    :cond_7
    :goto_3
    move v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readTxSize(IIIZLorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v14

    if-nez v13, :cond_8

    move v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move v6, v11

    move v7, v12

    move v8, v14

    invoke-static/range {v0 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readIntraSpecificMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZI)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-result-object v0

    return-object v0

    :cond_8
    move v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move v6, v11

    move v7, v12

    move v8, v14

    invoke-static/range {v0 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readInterSpecificMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZI)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-result-object v0

    return-object v0
.end method

.method private static readCompMode(IILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v3

    if-le p0, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveCompound()[Z

    move-result-object v4

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftCompound()[Z

    move-result-object v5

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefs()[[[I

    move-result-object v6

    add-int/lit8 v7, p1, -0x1

    aget-object v7, v6, v7

    aget-object v7, v7, p0

    aget v7, v7, v0

    aget-object v6, v6, p1

    add-int/lit8 v8, p0, -0x1

    aget-object v6, v6, v8

    aget v6, v6, v0

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getCompFixedRef()I

    move-result p4

    aget-boolean p0, v4, p0

    xor-int/2addr p0, v1

    rem-int/lit8 p1, p1, 0x8

    aget-boolean p1, v5, p1

    xor-int/2addr p1, v1

    const/4 v4, 0x3

    if-gt v7, v4, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    if-gt v6, v4, :cond_3

    const/4 v8, 0x1

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    :goto_3
    if-eqz v2, :cond_b

    if-eqz v3, :cond_b

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    if-ne v7, p4, :cond_4

    const/4 p0, 0x1

    goto :goto_4

    :cond_4
    const/4 p0, 0x0

    :goto_4
    if-ne v6, p4, :cond_5

    const/4 p1, 0x1

    goto :goto_5

    :cond_5
    const/4 p1, 0x0

    :goto_5
    xor-int v4, p0, p1

    goto :goto_9

    :cond_6
    const/4 v2, 0x2

    if-eqz p0, :cond_9

    if-eq v7, p4, :cond_8

    if-eqz v5, :cond_7

    goto :goto_6

    :cond_7
    const/4 p0, 0x0

    goto :goto_7

    :cond_8
    :goto_6
    const/4 p0, 0x1

    :goto_7
    add-int v4, v2, p0

    goto :goto_9

    :cond_9
    if-eqz p1, :cond_a

    if-eq v6, p4, :cond_8

    if-eqz v8, :cond_7

    goto :goto_6

    :cond_a
    const/4 v4, 0x4

    goto :goto_9

    :cond_b
    if-eqz v2, :cond_d

    if-eqz p0, :cond_f

    if-ne v7, p4, :cond_c

    goto :goto_8

    :cond_c
    const/4 v4, 0x0

    goto :goto_9

    :cond_d
    if-eqz v3, :cond_e

    if-eqz p1, :cond_f

    if-ne v6, p4, :cond_c

    :cond_e
    :goto_8
    const/4 v4, 0x1

    :cond_f
    :goto_9
    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getCompModeProbs()[I

    move-result-object p0

    aget p0, p0, v4

    invoke-virtual {p2, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    if-ne p0, v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0
.end method

.method private static readCompRef(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 18

    move/from16 v0, p0

    move-object/from16 v1, p5

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getCompFixedRef()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias(I)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-lez p1, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v7

    if-le v0, v7, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveCompound()[Z

    move-result-object v8

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftCompound()[Z

    move-result-object v9

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefs()[[[I

    move-result-object v10

    add-int/lit8 v11, p1, -0x1

    aget-object v11, v10, v11

    aget-object v11, v11, v0

    aget v12, v11, v4

    aget-object v10, v10, p1

    add-int/lit8 v13, v0, -0x1

    aget-object v10, v10, v13

    aget v13, v10, v4

    aget v11, v11, v5

    aget v10, v10, v5

    const/4 v14, 0x3

    if-gt v12, v14, :cond_2

    const/4 v15, 0x1

    goto :goto_2

    :cond_2
    const/4 v15, 0x0

    :goto_2
    if-gt v13, v14, :cond_3

    const/16 v16, 0x1

    goto :goto_3

    :cond_3
    const/16 v16, 0x0

    :goto_3
    aget-boolean v0, v8, v0

    xor-int/2addr v0, v5

    rem-int/lit8 v8, p1, 0x8

    aget-boolean v8, v9, v8

    xor-int/2addr v8, v5

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    move v11, v12

    move v10, v13

    :goto_4
    invoke-virtual {v1, v4}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getCompVarRef(I)I

    move-result v3

    invoke-virtual {v1, v5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getCompVarRef(I)I

    move-result v1

    const/4 v9, 0x4

    const/16 v17, 0x2

    if-eqz v6, :cond_19

    if-eqz v7, :cond_19

    if-eqz v15, :cond_5

    if-eqz v16, :cond_5

    goto/16 :goto_11

    :cond_5
    if-eqz v16, :cond_8

    if-eqz v0, :cond_6

    if-eq v12, v1, :cond_7

    goto :goto_5

    :cond_6
    if-eq v11, v1, :cond_7

    :goto_5
    const/4 v4, 0x1

    :cond_7
    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v17, v4, 0x1

    goto/16 :goto_11

    :cond_8
    if-eqz v15, :cond_a

    if-eqz v8, :cond_9

    if-eq v13, v1, :cond_7

    goto :goto_5

    :cond_9
    if-eq v10, v1, :cond_7

    goto :goto_5

    :cond_a
    if-eqz v0, :cond_b

    goto :goto_6

    :cond_b
    move v12, v11

    :goto_6
    if-eqz v8, :cond_c

    goto :goto_7

    :cond_c
    move v13, v10

    :goto_7
    if-ne v12, v13, :cond_d

    if-ne v1, v12, :cond_d

    goto :goto_e

    :cond_d
    if-eqz v8, :cond_11

    if-eqz v0, :cond_11

    if-ne v12, v2, :cond_e

    if-eq v13, v3, :cond_13

    :cond_e
    if-ne v13, v2, :cond_f

    if-ne v12, v3, :cond_f

    goto :goto_9

    :cond_f
    if-ne v12, v13, :cond_10

    const/4 v4, 0x3

    goto :goto_e

    :cond_10
    :goto_8
    const/4 v4, 0x1

    goto :goto_e

    :cond_11
    if-nez v8, :cond_15

    if-eqz v0, :cond_12

    goto :goto_b

    :cond_12
    if-ne v12, v13, :cond_14

    :cond_13
    :goto_9
    const/4 v4, 0x4

    goto :goto_e

    :cond_14
    :goto_a
    const/4 v4, 0x2

    goto :goto_e

    :cond_15
    :goto_b
    if-eqz v8, :cond_16

    move v2, v12

    goto :goto_c

    :cond_16
    move v2, v13

    :goto_c
    if-eqz v0, :cond_17

    goto :goto_d

    :cond_17
    move v12, v13

    :goto_d
    if-ne v2, v1, :cond_18

    if-eq v12, v1, :cond_18

    goto :goto_8

    :cond_18
    if-ne v12, v1, :cond_13

    if-eq v2, v1, :cond_13

    goto :goto_a

    :goto_e
    move/from16 v17, v4

    goto :goto_11

    :cond_19
    if-eqz v6, :cond_1e

    if-eqz v15, :cond_1a

    goto :goto_11

    :cond_1a
    if-eqz v0, :cond_1c

    if-eq v12, v1, :cond_1b

    :goto_f
    const/4 v4, 0x1

    :cond_1b
    mul-int/lit8 v17, v4, 0x3

    goto :goto_11

    :cond_1c
    if-eq v11, v1, :cond_1d

    :goto_10
    const/4 v4, 0x1

    :cond_1d
    mul-int/lit8 v17, v4, 0x4

    goto :goto_11

    :cond_1e
    if-eqz v7, :cond_21

    if-eqz v16, :cond_1f

    goto :goto_11

    :cond_1f
    if-eqz v8, :cond_20

    if-eq v13, v1, :cond_1b

    goto :goto_f

    :cond_20
    if-eq v10, v1, :cond_1d

    goto :goto_10

    :cond_21
    :goto_11
    invoke-virtual/range {p4 .. p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getCompRefProbs()[I

    move-result-object v0

    aget v0, v0, v17

    move-object/from16 v1, p3

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v0

    return v0
.end method

.method private static readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I
    .locals 4

    const/4 v0, 0x0

    invoke-static {p3, p4, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result p3

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isAllowHpMv()Z

    move-result p2

    const/4 p4, 0x1

    if-eqz p2, :cond_0

    invoke-static {p3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->largeMv(I)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    sget-object v1, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_MV_JOINT:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvJointProbs()[I

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x3

    if-eq v1, v2, :cond_2

    if-ne v1, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    invoke-static {p0, p1, v0, p2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readMvComponent(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;IZ)I

    move-result v2

    :goto_2
    if-eq v1, p4, :cond_3

    if-ne v1, v3, :cond_4

    :cond_3
    invoke-static {p0, p1, p4, p2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readMvComponent(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;IZ)I

    move-result v0

    :cond_4
    invoke-static {p3}, Lorg/jcodec/codecs/vpx/vp9/MV;->x(I)I

    move-result p0

    add-int/2addr p0, v2

    invoke-static {p3}, Lorg/jcodec/codecs/vpx/vp9/MV;->y(I)I

    move-result p1

    add-int/2addr p1, v0

    invoke-static {p3}, Lorg/jcodec/codecs/vpx/vp9/MV;->ref(I)I

    move-result p2

    invoke-static {p0, p1, p2}, Lorg/jcodec/codecs/vpx/vp9/MV;->create(III)I

    move-result p0

    return p0
.end method

.method private static readInterSpecificMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZI)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
    .locals 11

    move v7, p2

    move v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p6

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readRefFrames(IIIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v9

    const/4 v0, 0x3

    move-object/from16 v5, p5

    move/from16 v6, p6

    invoke-virtual {v5, v6, v0}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentFeatureActive(II)Z

    move-result v1

    if-nez v1, :cond_0

    if-lt v7, v0, :cond_0

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v1

    move v10, v1

    goto :goto_0

    :cond_0
    const/16 v1, 0xc

    const/16 v10, 0xc

    :goto_0
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getInterpFilter()I

    move-result v1

    if-ne v1, v0, :cond_1

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readInterpFilter(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    :cond_1
    if-ge v7, v0, :cond_3

    if-nez v7, :cond_2

    move v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readMV4x4(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZII)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-result-object v0

    return-object v0

    :cond_2
    move v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static/range {v0 .. v9}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readMvSub8x8(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZII)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-result-object v0

    return-object v0

    :cond_3
    move v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readMV8x8(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZIII)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-result-object v0

    return-object v0
.end method

.method private static readInterpFilter(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v3

    if-le p0, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefs()[[[I

    move-result-object v3

    add-int/lit8 v4, p1, -0x1

    aget-object v4, v3, v4

    aget-object v4, v4, p0

    aget v4, v4, v1

    aget-object v3, v3, p1

    add-int/lit8 v5, p0, -0x1

    aget-object v3, v3, v5

    aget v3, v3, v1

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftInterpFilters()[I

    move-result-object v5

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveInterpFilters()[I

    move-result-object p5

    const/4 v6, 0x3

    if-eqz v0, :cond_2

    if-le v3, v6, :cond_2

    rem-int/lit8 v0, p1, 0x8

    aget v0, v5, v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x3

    :goto_2
    if-eqz v2, :cond_3

    if-le v4, v6, :cond_3

    aget v2, p5, p0

    goto :goto_3

    :cond_3
    const/4 v2, 0x3

    :goto_3
    if-ne v0, v2, :cond_4

    goto :goto_4

    :cond_4
    if-ne v0, v6, :cond_5

    if-eq v2, v6, :cond_5

    move v6, v2

    goto :goto_5

    :cond_5
    if-eq v0, v6, :cond_6

    if-ne v2, v6, :cond_6

    :goto_4
    move v6, v0

    :cond_6
    :goto_5
    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getInterpFilterProbs()[[I

    move-result-object p4

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTERP_FILTER:[I

    aget-object p4, p4, v6

    invoke-virtual {p3, v0, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p3

    const/4 p4, 0x0

    :goto_6
    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v0, v0, p2

    if-ge p4, v0, :cond_7

    add-int v0, p0, p4

    aput p3, p5, v0

    add-int/lit8 p4, p4, 0x1

    goto :goto_6

    :cond_7
    :goto_7
    sget-object p0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget p0, p0, p2

    if-ge v1, p0, :cond_8

    add-int p0, p1, v1

    rem-int/lit8 p0, p0, 0x8

    aput p3, v5, p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_8
    return p3
.end method

.method private static readIntraMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 0

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getYModeProbs()[[I

    move-result-object p0

    sget-object p1, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    sget-object p4, Lorg/jcodec/codecs/vpx/vp9/Consts;->size_group_lookup:[I

    aget p2, p4, p2

    aget-object p0, p0, p2

    invoke-virtual {p3, p1, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p0

    return p0
.end method

.method private static readIntraSpecificMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZI)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
    .locals 7

    const/4 v0, 0x3

    if-lt p2, v0, :cond_0

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readIntraMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result p0

    const/4 p1, 0x0

    const/4 v5, 0x0

    move v4, p0

    goto :goto_0

    :cond_0
    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSubIntraMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result p1

    and-int/lit16 p0, p1, 0xff

    move v4, p0

    move v5, p1

    :goto_0
    invoke-static {v4, p3, p4, p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readUVMode(ILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v6

    new-instance p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    move-object v0, p0

    move v1, p6

    move v2, p7

    move v3, p8

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;-><init>(IZIIII)V

    return-object p0
.end method

.method private static readIsInter(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z
    .locals 6

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-lez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v2

    if-le p0, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefs()[[[I

    move-result-object p5

    const/4 v3, 0x3

    if-eqz v2, :cond_3

    aget-object v4, p5, p1

    add-int/lit8 v5, p0, -0x1

    aget-object v4, v4, v5

    aget v4, v4, p2

    if-gt v4, v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v4, 0x1

    :goto_3
    if-eqz v1, :cond_5

    sub-int/2addr p1, v0

    aget-object p1, p5, p1

    aget-object p0, p1, p0

    aget p0, p0, p2

    if-gt p0, v3, :cond_4

    goto :goto_4

    :cond_4
    const/4 p0, 0x0

    goto :goto_5

    :cond_5
    :goto_4
    const/4 p0, 0x1

    :goto_5
    if-eqz v1, :cond_8

    if-eqz v2, :cond_8

    if-eqz v4, :cond_6

    if-eqz p0, :cond_6

    goto :goto_9

    :cond_6
    if-nez v4, :cond_7

    if-eqz p0, :cond_9

    :cond_7
    const/4 v3, 0x1

    goto :goto_9

    :cond_8
    if-nez v1, :cond_a

    if-eqz v2, :cond_9

    goto :goto_6

    :cond_9
    const/4 v3, 0x0

    goto :goto_9

    :cond_a
    :goto_6
    if-eqz v1, :cond_b

    if-eqz p0, :cond_c

    goto :goto_7

    :cond_b
    if-eqz v4, :cond_c

    :goto_7
    const/4 p0, 0x1

    goto :goto_8

    :cond_c
    const/4 p0, 0x0

    :goto_8
    mul-int/lit8 v3, p0, 0x2

    :goto_9
    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getIsInterProbs()[I

    move-result-object p0

    aget p0, p0, v3

    invoke-virtual {p3, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    if-ne p0, v0, :cond_d

    const/4 p2, 0x1

    :cond_d
    return p2
.end method

.method private static readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 16

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks_sm:[[I

    aget-object v0, v0, p2

    const/4 v1, 0x0

    aget v4, v0, v1

    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->mv_ref_blocks_sm:[[I

    aget-object v0, v0, p2

    const/4 v8, 0x1

    aget v11, v0, v8

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftLumaModes()[I

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveLumaModes()[I

    move-result-object v15

    move-object v2, v0

    move-object v3, v15

    move/from16 v5, p1

    move/from16 v6, p0

    move-object/from16 v7, p5

    invoke-static/range {v2 .. v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->getMode([I[IIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v2

    move-object v9, v0

    move-object v10, v15

    move/from16 v12, p1

    move/from16 v13, p0

    move-object/from16 v14, p5

    invoke-static/range {v9 .. v14}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->getMode([I[IIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v3

    const/4 v4, 0x5

    const/16 v5, 0xd

    const/16 v6, 0xc

    const/4 v7, 0x3

    const/16 v9, 0xa

    const/16 v10, 0xb

    if-eq v2, v10, :cond_7

    if-ne v2, v9, :cond_0

    goto :goto_0

    :cond_0
    if-ne v2, v6, :cond_3

    if-eq v3, v10, :cond_d

    if-ne v3, v9, :cond_1

    goto :goto_4

    :cond_1
    if-ne v3, v5, :cond_2

    goto :goto_1

    :cond_2
    if-ne v3, v6, :cond_b

    const/4 v8, 0x0

    goto :goto_4

    :cond_3
    if-ne v2, v5, :cond_5

    if-eq v3, v10, :cond_9

    if-ne v3, v9, :cond_4

    goto :goto_1

    :cond_4
    if-ne v3, v5, :cond_9

    const/4 v8, 0x4

    goto :goto_4

    :cond_5
    if-lt v3, v9, :cond_6

    goto :goto_2

    :cond_6
    const/4 v2, 0x6

    const/4 v8, 0x6

    goto :goto_4

    :cond_7
    :goto_0
    if-eq v3, v10, :cond_c

    if-ne v3, v9, :cond_8

    goto :goto_3

    :cond_8
    if-ne v3, v5, :cond_a

    :cond_9
    :goto_1
    const/4 v8, 0x3

    goto :goto_4

    :cond_a
    if-ne v3, v6, :cond_b

    goto :goto_4

    :cond_b
    :goto_2
    const/4 v8, 0x5

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v8, 0x2

    :cond_d
    :goto_4
    invoke-virtual/range {p4 .. p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getInterModeProbs()[[I

    move-result-object v2

    sget-object v3, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTER_MODE:[I

    aget-object v2, v2, v8

    move-object/from16 v4, p3

    invoke-virtual {v4, v3, v2}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v2

    add-int/2addr v2, v9

    const/4 v3, 0x0

    :goto_5
    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v4, v4, p2

    if-ge v3, v4, :cond_e

    add-int v4, p0, v3

    aput v2, v15, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_e
    :goto_6
    sget-object v3, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v3, v3, p2

    if-ge v1, v3, :cond_f

    add-int v3, p1, v1

    rem-int/lit8 v3, v3, 0x8

    aput v2, v0, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_f
    return v2
.end method

.method private static readMV4x4(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZII)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
    .locals 26

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v8

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move v6, v8

    move/from16 v7, p9

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSub0(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;II)J

    move-result-wide v0

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v2

    const/16 v18, 0x1

    move/from16 v9, p0

    move/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move-object/from16 v14, p5

    move-wide v15, v0

    move/from16 v17, v2

    move/from16 v19, p9

    invoke-static/range {v9 .. v19}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSub12(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;JIII)J

    move-result-wide v3

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v5

    const/16 v18, 0x2

    move/from16 v17, v5

    invoke-static/range {v9 .. v19}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSub12(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;JIII)J

    move-result-wide v6

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v23

    move-wide/from16 v17, v3

    move-wide/from16 v19, v6

    move/from16 v21, v23

    move/from16 v22, p9

    invoke-static/range {v9 .. v22}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readMvSub3(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;JJJII)J

    move-result-wide v24

    move-object/from16 v12, p5

    move-wide/from16 v13, v24

    invoke-static/range {v9 .. v14}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;J)V

    move-wide v13, v3

    move-wide v15, v6

    invoke-static/range {v9 .. v16}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers4x4(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)V

    shl-int/lit8 v8, v8, 0x18

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v2, v8

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v2, v5

    or-int v14, v2, v23

    new-instance v2, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    const/4 v13, -0x1

    const/4 v15, -0x1

    move-object v9, v2

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move-wide/from16 v16, v0

    move-wide/from16 v18, v3

    move-wide/from16 v20, v6

    move-wide/from16 v22, v24

    invoke-direct/range {v9 .. v23}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;-><init>(IZIIIIJJJJ)V

    return-object v2
.end method

.method private static readMV8x8(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZIII)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
    .locals 17

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p10

    move/from16 v7, p9

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSub0(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;II)J

    move-result-wide v9

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p5

    move-wide v5, v9

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;J)V

    move-wide v7, v9

    invoke-static/range {v1 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers4x4(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)V

    new-instance v0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    const/4 v6, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    move-object v1, v0

    move/from16 v2, p6

    move/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p10

    move/from16 v7, p10

    move-wide v8, v9

    move-wide v10, v11

    move-wide v12, v13

    move-wide v14, v15

    invoke-direct/range {v1 .. v15}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;-><init>(IZIIIIJJJJ)V

    return-object v0
.end method

.method private static readMvComponent(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;IZ)I
    .locals 6

    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBitEq()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v3, Lorg/jcodec/codecs/vpx/vp9/Consts;->MV_CLASS_TREE:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvClassProbs()[[I

    move-result-object v4

    aget-object v4, v4, p2

    invoke-virtual {p0, v3, v4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvClass0bitProbs()[I

    move-result-object v1

    aget v1, v1, p2

    invoke-virtual {p0, v1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v1

    sget-object v3, Lorg/jcodec/codecs/vpx/vp9/Consts;->MV_FR_TREE:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvClassFrProbs()[[[I

    move-result-object v4

    aget-object v4, v4, p2

    aget-object v4, v4, v1

    invoke-virtual {p0, v3, v4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v3

    if-eqz p3, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvClass0HpProbs()[I

    move-result-object p1

    aget p1, p1, p2

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x1

    :goto_1
    shl-int/lit8 p1, v1, 0x3

    shl-int/lit8 p2, v3, 0x1

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    add-int/2addr p0, v2

    goto :goto_4

    :cond_2
    const/4 v4, 0x0

    :goto_2
    if-ge v1, v3, :cond_3

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvBitsProb()[[I

    move-result-object v5

    aget-object v5, v5, p2

    aget v5, v5, v1

    invoke-virtual {p0, v5}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v5

    shl-int/2addr v5, v1

    or-int/2addr v4, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x2

    add-int/2addr v3, v1

    shl-int/2addr v1, v3

    sget-object v3, Lorg/jcodec/codecs/vpx/vp9/Consts;->MV_FR_TREE:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvFrProbs()[[I

    move-result-object v5

    aget-object v5, v5, p2

    invoke-virtual {p0, v3, v5}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result v3

    if-eqz p3, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getMvHpProbs()[I

    move-result-object p1

    aget p1, p1, p2

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p0

    goto :goto_3

    :cond_4
    const/4 p0, 0x1

    :goto_3
    shl-int/lit8 p1, v4, 0x3

    shl-int/lit8 p2, v3, 0x1

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    add-int/2addr p0, v2

    add-int/2addr p0, v1

    :goto_4
    if-eqz v0, :cond_5

    neg-int p0, p0

    :cond_5
    return p0
.end method

.method private static readMvSub3(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;JJJII)J
    .locals 21

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move-object/from16 v9, p5

    move-wide/from16 v10, p6

    move-wide/from16 v12, p8

    move-wide/from16 v14, p10

    move/from16 v8, p12

    move/from16 v2, p13

    const/4 v7, 0x0

    invoke-static {v2, v7}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v16

    const/4 v6, 0x1

    invoke-static {v2, v6}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v17

    const/4 v3, 0x2

    invoke-static {v2, v3}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v2

    if-ne v2, v6, :cond_0

    const/16 v18, 0x1

    goto :goto_0

    :cond_0
    const/16 v18, 0x0

    :goto_0
    const/16 v19, 0x0

    const/16 v20, 0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, v16

    move/from16 v6, v19

    move-object/from16 v7, p5

    move v14, v8

    move/from16 v8, v20

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v7

    const-wide/16 v19, 0x0

    if-eqz v18, :cond_1

    const/4 v6, 0x0

    const/4 v15, 0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, v17

    move-wide v12, v7

    move-object/from16 v7, p5

    move v8, v15

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v2

    goto :goto_1

    :cond_1
    move-wide v12, v7

    move-wide/from16 v2, v19

    :goto_1
    const/16 v4, 0xd

    if-ne v14, v4, :cond_3

    invoke-static {v0, v1, v9, v12, v13}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I

    move-result v7

    if-eqz v18, :cond_2

    invoke-static {v0, v1, v9, v2, v3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I

    move-result v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    const/16 v0, 0xc

    if-eq v14, v0, :cond_5

    const/4 v4, 0x3

    const/4 v6, 0x0

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v16

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-static {v10, v11, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v3

    move-wide/from16 v7, p8

    invoke-static {v7, v8, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v4

    move-wide/from16 v12, p10

    invoke-static {v12, v13, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v2

    invoke-static {v0, v1, v3, v4, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->prepandSubMvBlk3(JIII)J

    move-result-wide v14

    if-eqz v18, :cond_4

    const/4 v4, 0x3

    const/4 v6, 0x0

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v17

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-static {v10, v11, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v3

    invoke-static {v7, v8, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v4

    invoke-static {v12, v13, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v2

    invoke-static {v0, v1, v3, v4, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->prepandSubMvBlk3(JIII)J

    move-result-wide v19

    :cond_4
    move-wide/from16 v0, v19

    add-int/lit8 v2, p12, -0xa

    invoke-static {v14, v15, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v7

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_2
    invoke-static {v7, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->create(II)J

    move-result-wide v0

    return-wide v0
.end method

.method private static readMvSub8x8(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;IZII)Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;
    .locals 28

    move/from16 v11, p2

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v12

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move v6, v12

    move/from16 v7, p9

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSub0(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;II)J

    move-result-wide v20

    invoke-static/range {p0 .. p5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readLumaMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v13

    const/4 v14, 0x1

    if-ne v11, v14, :cond_0

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    const/4 v9, 0x2

    :goto_0
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, v20

    move v8, v13

    move/from16 v10, p9

    invoke-static/range {v0 .. v10}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSub12(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;JIII)J

    move-result-wide v22

    if-ne v11, v14, :cond_1

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    move-wide/from16 v4, v22

    move-wide/from16 v6, v20

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers4x4(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)V

    goto :goto_1

    :cond_1
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    move-wide/from16 v4, v20

    move-wide/from16 v6, v22

    invoke-static/range {v0 .. v7}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers4x4(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)V

    :goto_1
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    move-wide/from16 v4, v22

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateMVLineBuffers(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;J)V

    shl-int/lit8 v0, v12, 0x8

    or-int v18, v0, v13

    new-instance v0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;

    const/16 v17, 0x0

    const/16 v19, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    move-object v13, v0

    move/from16 v14, p6

    move/from16 v15, p7

    move/from16 v16, p8

    invoke-direct/range {v13 .. v27}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;-><init>(IZIIIIJJJJ)V

    return-object v0
.end method

.method private static readRefFrames(IIIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 12

    move v6, p0

    move v7, p1

    move v0, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v8, p6

    const/4 v1, 0x2

    invoke-virtual {v8, p3, v1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getSegmentFeature(II)I

    move-result v2

    invoke-virtual {v8, p3, v1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->isSegmentFeatureActive(II)Z

    move-result v0

    const/4 v5, 0x3

    const/4 v9, 0x0

    if-nez v0, :cond_4

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefMode()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v9, 0x1

    :cond_0
    if-ne v0, v1, :cond_1

    invoke-static {p0, p1, v3, v4, v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readCompMode(IILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v0

    move v9, v0

    :cond_1
    if-eqz v9, :cond_3

    move v0, p0

    move v1, p1

    move v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readCompRef(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v0

    invoke-virtual/range {p6 .. p6}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getCompFixedRef()I

    move-result v1

    invoke-virtual {v8, v1}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->refFrameSignBias(I)I

    move-result v2

    if-nez v2, :cond_2

    move v5, v0

    move v2, v1

    goto :goto_0

    :cond_2
    move v2, v0

    move v5, v1

    :goto_0
    move v10, v5

    move v11, v9

    goto :goto_1

    :cond_3
    invoke-static {p0, p1, v3, v4, v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSingleRef(IILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I

    move-result v2

    move v11, v9

    const/4 v10, 0x3

    :goto_1
    move v9, v2

    goto :goto_2

    :cond_4
    move v9, v2

    const/4 v10, 0x3

    const/4 v11, 0x0

    :goto_2
    move v0, p0

    move v1, p1

    move v2, p2

    move-object/from16 v3, p6

    move v4, v9

    move v5, v10

    move v6, v11

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->updateRefFrameLineBuffers(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;IIZ)V

    invoke-static {v9, v10, v11}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->_3(III)I

    move-result v0

    return v0
.end method

.method private static readSegIdPredicted(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z
    .locals 3

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveSegIdPredicted()[Z

    move-result-object v0

    invoke-virtual {p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftSegIdPredicted()[Z

    move-result-object p5

    aget-boolean v1, v0, p1

    aget-boolean v2, p5, p0

    add-int/2addr v1, v2

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getSegmentationPredProb()[I

    move-result-object p4

    aget p4, p4, v1

    invoke-virtual {p3, p4}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result p3

    const/4 p4, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 p3, 0x0

    :goto_1
    sget-object v2, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v2, v2, p2

    if-ge p3, v2, :cond_1

    add-int v2, p0, p3

    aput-boolean v1, v0, v2

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_2
    sget-object p3, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget p3, p3, p2

    if-ge p0, p3, :cond_2

    add-int p3, p1, p0

    aput-boolean v1, p5, p3

    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_2
    return p4
.end method

.method private static readSingRef(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z
    .locals 15

    move v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez p2, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getTileStart()I

    move-result v5

    if-le v1, v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveCompound()[Z

    move-result-object v6

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftCompound()[Z

    move-result-object v7

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefs()[[[I

    move-result-object v8

    add-int/lit8 v9, p2, -0x1

    aget-object v9, v8, v9

    aget-object v9, v9, v1

    aget v10, v9, v2

    aget-object v8, v8, p2

    add-int/lit8 v11, v1, -0x1

    aget-object v8, v8, v11

    aget v11, v8, v2

    aget v9, v9, v3

    aget v8, v8, v3

    const/4 v12, 0x3

    if-gt v10, v12, :cond_2

    const/4 v13, 0x1

    goto :goto_2

    :cond_2
    const/4 v13, 0x0

    :goto_2
    if-gt v11, v12, :cond_3

    const/4 v14, 0x1

    goto :goto_3

    :cond_3
    const/4 v14, 0x0

    :goto_3
    aget-boolean v1, v6, v1

    xor-int/2addr v1, v3

    rem-int/lit8 v6, p2, 0x8

    aget-boolean v6, v7, v6

    xor-int/2addr v6, v3

    const/4 v7, 0x2

    if-eqz v4, :cond_28

    if-eqz v5, :cond_28

    if-eqz v13, :cond_4

    if-eqz v14, :cond_4

    goto/16 :goto_17

    :cond_4
    if-eqz v14, :cond_b

    if-eqz v1, :cond_7

    if-nez v0, :cond_5

    if-nez v10, :cond_2b

    goto/16 :goto_11

    :cond_5
    if-nez v10, :cond_6

    goto/16 :goto_18

    :cond_6
    if-ne v10, v7, :cond_2b

    goto/16 :goto_11

    :cond_7
    if-nez v0, :cond_8

    if-eqz v10, :cond_2e

    if-nez v9, :cond_2d

    goto/16 :goto_13

    :cond_8
    if-eq v10, v7, :cond_a

    if-ne v9, v7, :cond_9

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    goto :goto_5

    :cond_a
    :goto_4
    const/4 v1, 0x1

    :goto_5
    mul-int v7, v7, v1

    add-int v12, v3, v7

    goto/16 :goto_18

    :cond_b
    if-eqz v13, :cond_10

    if-eqz v6, :cond_e

    if-nez v0, :cond_c

    if-nez v11, :cond_2b

    goto/16 :goto_11

    :cond_c
    if-nez v11, :cond_d

    goto/16 :goto_18

    :cond_d
    if-ne v11, v7, :cond_2b

    goto/16 :goto_11

    :cond_e
    if-nez v0, :cond_f

    if-eqz v11, :cond_2e

    if-nez v8, :cond_2d

    goto/16 :goto_13

    :cond_f
    if-eq v11, v7, :cond_a

    if-ne v8, v7, :cond_9

    goto :goto_4

    :cond_10
    if-eqz v1, :cond_18

    if-eqz v6, :cond_18

    if-nez v0, :cond_13

    if-nez v10, :cond_11

    const/4 v1, 0x1

    goto :goto_6

    :cond_11
    const/4 v1, 0x0

    :goto_6
    mul-int/lit8 v1, v1, 0x2

    if-nez v11, :cond_12

    :goto_7
    const/4 v4, 0x1

    goto :goto_8

    :cond_12
    const/4 v4, 0x0

    :goto_8
    mul-int/lit8 v4, v4, 0x2

    add-int v12, v1, v4

    goto/16 :goto_18

    :cond_13
    if-nez v10, :cond_14

    if-nez v11, :cond_14

    goto/16 :goto_18

    :cond_14
    if-nez v10, :cond_15

    if-ne v11, v7, :cond_2b

    goto/16 :goto_11

    :cond_15
    if-nez v11, :cond_16

    if-ne v10, v7, :cond_2b

    goto/16 :goto_11

    :cond_16
    if-ne v10, v7, :cond_17

    const/4 v1, 0x1

    goto :goto_9

    :cond_17
    const/4 v1, 0x0

    :goto_9
    mul-int/lit8 v1, v1, 0x2

    if-ne v11, v7, :cond_12

    goto :goto_7

    :cond_18
    if-nez v1, :cond_1a

    if-nez v6, :cond_1a

    if-nez v0, :cond_19

    if-eqz v10, :cond_2e

    if-eqz v9, :cond_2e

    if-eqz v11, :cond_2e

    if-nez v8, :cond_2d

    goto/16 :goto_13

    :cond_19
    if-ne v10, v11, :cond_37

    if-ne v9, v8, :cond_37

    if-eq v10, v7, :cond_31

    if-ne v9, v7, :cond_30

    goto/16 :goto_15

    :cond_1a
    if-eqz v1, :cond_1b

    move v4, v10

    goto :goto_a

    :cond_1b
    move v4, v11

    :goto_a
    if-eqz v1, :cond_1c

    move v10, v11

    :cond_1c
    if-eqz v1, :cond_1d

    move v9, v8

    :cond_1d
    if-nez v0, :cond_21

    if-nez v4, :cond_1e

    if-eqz v10, :cond_23

    if-nez v9, :cond_22

    goto :goto_d

    :cond_1e
    if-eqz v10, :cond_20

    if-nez v9, :cond_1f

    goto :goto_b

    :cond_1f
    const/4 v1, 0x0

    goto :goto_c

    :cond_20
    :goto_b
    const/4 v1, 0x1

    :goto_c
    move v12, v1

    goto/16 :goto_18

    :cond_21
    if-ne v4, v7, :cond_24

    if-eq v10, v7, :cond_23

    if-ne v9, v7, :cond_22

    goto :goto_d

    :cond_22
    const/4 v1, 0x0

    goto :goto_e

    :cond_23
    :goto_d
    const/4 v1, 0x1

    :goto_e
    add-int/2addr v12, v1

    goto/16 :goto_18

    :cond_24
    if-ne v4, v3, :cond_25

    if-eq v10, v7, :cond_20

    if-ne v9, v7, :cond_1f

    goto :goto_b

    :cond_25
    if-eq v10, v7, :cond_27

    if-ne v9, v7, :cond_26

    goto :goto_f

    :cond_26
    const/4 v1, 0x0

    goto :goto_10

    :cond_27
    :goto_f
    const/4 v1, 0x1

    :goto_10
    mul-int v7, v7, v1

    add-int/2addr v7, v3

    move v12, v7

    goto/16 :goto_18

    :cond_28
    if-eqz v4, :cond_32

    if-nez v13, :cond_37

    if-ne v0, v3, :cond_29

    if-nez v10, :cond_29

    if-eqz v1, :cond_29

    goto :goto_17

    :cond_29
    if-eqz v1, :cond_2c

    if-nez v0, :cond_2a

    if-nez v10, :cond_2b

    goto :goto_11

    :cond_2a
    if-ne v10, v7, :cond_2b

    :goto_11
    const/4 v1, 0x1

    goto :goto_12

    :cond_2b
    const/4 v1, 0x0

    :goto_12
    mul-int/lit8 v12, v1, 0x4

    goto :goto_18

    :cond_2c
    if-nez v0, :cond_2f

    if-eqz v10, :cond_2e

    if-nez v9, :cond_2d

    goto :goto_13

    :cond_2d
    const/4 v1, 0x0

    goto :goto_14

    :cond_2e
    :goto_13
    const/4 v1, 0x1

    :goto_14
    add-int v12, v3, v1

    goto :goto_18

    :cond_2f
    if-eq v10, v7, :cond_31

    if-ne v9, v7, :cond_30

    goto :goto_15

    :cond_30
    const/4 v1, 0x0

    goto :goto_16

    :cond_31
    :goto_15
    const/4 v1, 0x1

    :goto_16
    mul-int v12, v12, v1

    goto :goto_18

    :cond_32
    if-eqz v5, :cond_37

    if-nez v14, :cond_37

    if-ne v0, v3, :cond_33

    if-nez v11, :cond_33

    if-eqz v6, :cond_33

    goto :goto_17

    :cond_33
    if-eqz v6, :cond_35

    if-nez v0, :cond_34

    if-nez v11, :cond_2b

    goto :goto_11

    :cond_34
    if-ne v11, v7, :cond_2b

    goto :goto_11

    :cond_35
    if-nez v0, :cond_36

    if-eqz v11, :cond_2e

    if-nez v8, :cond_2d

    goto :goto_13

    :cond_36
    if-eq v11, v7, :cond_31

    if-ne v8, v7, :cond_30

    goto :goto_15

    :cond_37
    :goto_17
    const/4 v12, 0x2

    :goto_18
    invoke-virtual/range {p4 .. p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getSingleRefProbs()[[I

    move-result-object v1

    aget-object v1, v1, v12

    aget v0, v1, v0

    move-object/from16 v1, p3

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readBit(I)I

    move-result v0

    if-ne v0, v3, :cond_38

    const/4 v2, 0x1

    :cond_38
    return v2
.end method

.method private static readSingleRef(IILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 7

    const/4 v0, 0x0

    move v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSingRef(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    move v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-static/range {v1 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readSingRef(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    :goto_0
    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static readSub0(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;II)J
    .locals 16

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move-object/from16 v9, p5

    move/from16 v10, p6

    move/from16 v2, p7

    const/4 v11, 0x0

    invoke-static {v2, v11}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v5

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v12

    const/4 v4, 0x2

    invoke-static {v2, v4}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v2

    if-ne v2, v3, :cond_0

    const/4 v13, 0x1

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    :goto_0
    const/4 v6, 0x0

    const/4 v8, 0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v7, p5

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v14

    if-eqz v13, :cond_1

    const/4 v6, 0x0

    const/4 v8, 0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move v5, v12

    move-object/from16 v7, p5

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v2

    goto :goto_1

    :cond_1
    const-wide/16 v2, 0x0

    :goto_1
    const/16 v4, 0xd

    if-ne v10, v4, :cond_3

    invoke-static {v0, v1, v9, v14, v15}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I

    move-result v4

    if-eqz v13, :cond_2

    invoke-static {v0, v1, v9, v2, v3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I

    move-result v11

    move v0, v11

    move v11, v4

    goto :goto_3

    :cond_2
    move v11, v4

    goto :goto_2

    :cond_3
    const/16 v0, 0xc

    if-eq v10, v0, :cond_4

    add-int/lit8 v0, v10, -0xa

    invoke-static {v14, v15, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v11

    invoke-static {v2, v3, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v0, 0x0

    :goto_3
    invoke-static {v11, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->create(II)J

    move-result-wide v0

    return-wide v0
.end method

.method private static readSub12(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;JIII)J
    .locals 22

    move-object/from16 v0, p3

    move-object/from16 v1, p4

    move-object/from16 v9, p5

    move-wide/from16 v10, p6

    move/from16 v12, p8

    move/from16 v2, p10

    const/4 v13, 0x0

    invoke-static {v2, v13}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v14

    const/4 v15, 0x1

    invoke-static {v2, v15}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v16

    const/4 v3, 0x2

    invoke-static {v2, v3}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->get(II)I

    move-result v2

    if-ne v2, v15, :cond_0

    const/16 v17, 0x1

    goto :goto_0

    :cond_0
    const/16 v17, 0x0

    :goto_0
    const/4 v6, 0x0

    const/4 v8, 0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move v5, v14

    move-object/from16 v7, p5

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v7

    const-wide/16 v18, 0x0

    if-eqz v17, :cond_1

    const/4 v6, 0x0

    const/16 v20, 0x1

    move/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, v16

    move/from16 v21, v14

    move-wide v13, v7

    move-object/from16 v7, p5

    move/from16 v8, v20

    invoke-static/range {v2 .. v8}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v2

    goto :goto_1

    :cond_1
    move/from16 v21, v14

    move-wide v13, v7

    move-wide/from16 v2, v18

    :goto_1
    const/16 v4, 0xd

    if-ne v12, v4, :cond_3

    invoke-static {v0, v1, v9, v13, v14}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I

    move-result v4

    if-eqz v17, :cond_2

    invoke-static {v0, v1, v9, v2, v3}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->readDiffMv(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;J)I

    move-result v13

    move v0, v13

    move v13, v4

    goto :goto_2

    :cond_2
    move v13, v4

    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    const/16 v0, 0xc

    if-eq v12, v0, :cond_5

    const/4 v6, 0x0

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v21

    move/from16 v4, p9

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v0

    const/4 v2, 0x0

    invoke-static {v10, v11, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->prepandSubMvBlk12(JI)J

    move-result-wide v7

    if-eqz v17, :cond_4

    const/4 v6, 0x0

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, v16

    move/from16 v4, p9

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->findBestMv(IIIIILorg/jcodec/codecs/vpx/vp9/DecodingContext;Z)J

    move-result-wide v0

    invoke-static {v10, v11, v15}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v2

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->prepandSubMvBlk12(JI)J

    move-result-wide v18

    :cond_4
    move-wide/from16 v0, v18

    add-int/lit8 v2, v12, -0xa

    invoke-static {v7, v8, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v13

    invoke-static {v0, v1, v2}, Lorg/jcodec/codecs/vpx/vp9/MVList;->get(JI)I

    move-result v0

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    const/4 v0, 0x0

    const/4 v13, 0x0

    :goto_2
    invoke-static {v13, v0}, Lorg/jcodec/codecs/vpx/vp9/MVList;->create(II)J

    move-result-wide v0

    return-wide v0
.end method

.method private static readSubIntraMode(IIILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 0

    invoke-virtual {p4}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getYModeProbs()[[I

    move-result-object p0

    sget-object p1, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    const/4 p2, 0x0

    aget-object p0, p0, p2

    invoke-virtual {p3, p1, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p0

    return p0
.end method

.method private static readUVMode(ILorg/jcodec/codecs/vpx/VPXBooleanDecoder;Lorg/jcodec/codecs/vpx/vp9/Probabilities;Lorg/jcodec/codecs/vpx/vp9/DecodingContext;)I
    .locals 0

    invoke-virtual {p2}, Lorg/jcodec/codecs/vpx/vp9/Probabilities;->getUVModeProbs()[[I

    move-result-object p2

    sget-object p3, Lorg/jcodec/codecs/vpx/vp9/Consts;->TREE_INTRA_MODE:[I

    aget-object p0, p2, p0

    invoke-virtual {p1, p3, p0}, Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;->readTree([I[I)I

    move-result p0

    return p0
.end method

.method private static updateMVLineBuffers(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;J)V
    .locals 13

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftMVs()[[J

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveMVs()[[J

    move-result-object v1

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveLeftMVs()[[J

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v5, v5, p2

    const/4 v6, 0x3

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-ge v4, v5, :cond_0

    aget-object v5, v2, v7

    aget-object v6, v2, v8

    aget-wide v7, v6, v4

    aput-wide v7, v5, v4

    aget-object v5, v2, v3

    aget-wide v7, v5, v4

    aput-wide v7, v6, v4

    aget-object v6, v1, v4

    add-int v7, p0, v4

    aget-wide v7, v6, v7

    aput-wide v7, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_1
    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v5, v5, p2

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-ge v4, v5, :cond_1

    add-int v5, p1, v4

    rem-int/lit8 v5, v5, 0x8

    aget-object v9, v2, v4

    aget-wide v10, v9, v8

    aput-wide v10, v9, v7

    aget-wide v10, v9, v3

    aput-wide v10, v9, v8

    aget-object v10, v0, v4

    aget-wide v11, v10, v5

    aput-wide v11, v9, v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_2
    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v4, v4, p2

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-ge v2, v4, :cond_3

    const/4 v4, 0x0

    :goto_3
    sget-object v5, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v5, v5, p2

    if-ge v4, v5, :cond_2

    add-int v5, p0, v4

    aget-object v9, v1, v7

    aget-object v10, v1, v8

    aget-wide v11, v10, v5

    aput-wide v11, v9, v5

    aget-object v9, v1, v3

    aget-wide v11, v9, v5

    aput-wide v11, v10, v5

    aput-wide p4, v9, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_4
    sget-object v2, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v2, v2, p2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v1, v2, :cond_5

    const/4 v2, 0x0

    :goto_5
    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v4, v4, p2

    if-ge v2, v4, :cond_4

    add-int v4, p1, v2

    rem-int/lit8 v4, v4, 0x8

    aget-object v5, v0, v7

    aget-object v9, v0, v8

    aget-wide v10, v9, v4

    aput-wide v10, v5, v4

    aget-object v5, v0, v3

    aget-wide v10, v5, v4

    aput-wide v10, v9, v4

    aput-wide p4, v5, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5
    return-void
.end method

.method private static updateMVLineBuffers4x4(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;JJ)V
    .locals 0

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeft4x4MVs()[J

    move-result-object p2

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAbove4x4MVs()[J

    move-result-object p3

    aput-wide p6, p3, p0

    rem-int/lit8 p1, p1, 0x8

    aput-wide p4, p2, p1

    return-void
.end method

.method private static updateRefFrameLineBuffers(IIILorg/jcodec/codecs/vpx/vp9/DecodingContext;IIZ)V
    .locals 5

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getAboveCompound()[Z

    move-result-object v0

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getLeftCompound()[Z

    move-result-object v1

    invoke-virtual {p3}, Lorg/jcodec/codecs/vpx/vp9/DecodingContext;->getRefs()[[[I

    move-result-object p3

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    sget-object v4, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget v4, v4, p2

    if-ge v3, v4, :cond_0

    add-int v4, v3, p0

    aput-boolean p6, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_1
    sget-object v0, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget v0, v0, p2

    if-ge p0, v0, :cond_1

    add-int v0, p1, p0

    rem-int/lit8 v0, v0, 0x8

    aput-boolean p6, v1, v0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_2
    sget-object p1, Lorg/jcodec/codecs/vpx/vp9/Consts;->blH:[I

    aget p1, p1, p2

    if-ge p0, p1, :cond_3

    const/4 p1, 0x0

    :goto_3
    sget-object p6, Lorg/jcodec/codecs/vpx/vp9/Consts;->blW:[I

    aget p6, p6, p2

    if-ge p1, p6, :cond_2

    aget-object p6, p3, p1

    aget-object p6, p6, p0

    aput p4, p6, v2

    const/4 v0, 0x1

    aput p5, p6, v0

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 p0, p0, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method


# virtual methods
.method public getMvl0()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl0:J

    return-wide v0
.end method

.method public getMvl1()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl1:J

    return-wide v0
.end method

.method public getMvl2()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl2:J

    return-wide v0
.end method

.method public getMvl3()J
    .locals 2

    iget-wide v0, p0, Lorg/jcodec/codecs/vpx/vp9/InterModeInfo;->mvl3:J

    return-wide v0
.end method

.method public isInter()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
