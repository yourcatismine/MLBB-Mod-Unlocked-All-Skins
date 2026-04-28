.class public Lnet/sourceforge/jaad/aac/gain/GainControl;
.super Ljava/lang/Object;
.source "GainControl.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/gain/GCConstants;


# instance fields
.field private final _function:[F

.field private final buffer1:[F

.field private final buffer2:[[F

.field private final frameLen:I

.field private final imdct:Lnet/sourceforge/jaad/aac/gain/IMDCT;

.field private final ipqf:Lnet/sourceforge/jaad/aac/gain/IPQF;

.field private final lbLong:I

.field private final lbShort:I

.field private level:[[[I

.field private levelPrev:[[[I

.field private location:[[[I

.field private locationPrev:[[[I

.field private maxBand:I

.field private final overlap:[[F


# direct methods
.method public constructor <init>(I)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->frameLen:I

    div-int/lit8 v0, p1, 0x4

    iput v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    div-int/lit8 v1, v0, 0x8

    iput v1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbShort:I

    new-instance v1, Lnet/sourceforge/jaad/aac/gain/IMDCT;

    invoke-direct {v1, p1}, Lnet/sourceforge/jaad/aac/gain/IMDCT;-><init>(I)V

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->imdct:Lnet/sourceforge/jaad/aac/gain/IMDCT;

    new-instance v1, Lnet/sourceforge/jaad/aac/gain/IPQF;

    invoke-direct {v1}, Lnet/sourceforge/jaad/aac/gain/IPQF;-><init>()V

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->ipqf:Lnet/sourceforge/jaad/aac/gain/IPQF;

    const/4 v1, 0x0

    new-array v2, v1, [[[I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->levelPrev:[[[I

    new-array v2, v1, [[[I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->locationPrev:[[[I

    const/4 v2, 0x2

    div-int/2addr p1, v2

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->buffer1:[F

    new-array p1, v2, [I

    const/4 v3, 0x1

    aput v0, p1, v3

    const/4 v4, 0x4

    aput v4, p1, v1

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->buffer2:[[F

    mul-int/lit8 p1, v0, 0x2

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->_function:[F

    mul-int/lit8 v0, v0, 0x2

    new-array p1, v2, [I

    aput v0, p1, v3

    aput v4, p1, v1

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    return-void
.end method

.method private calculateFMD(IIZII[I[F[F)F
    .locals 14

    move-object v0, p0

    move/from16 v1, p4

    div-int/lit8 v2, p5, 0x2

    new-array v2, v2, [I

    if-eqz p3, :cond_0

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/gain/GainControl;->locationPrev:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, p2

    goto :goto_0

    :cond_0
    iget-object v3, v0, Lnet/sourceforge/jaad/aac/gain/GainControl;->location:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, p2

    :goto_0
    if-eqz p3, :cond_1

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/gain/GainControl;->levelPrev:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, p2

    goto :goto_1

    :cond_1
    iget-object v4, v0, Lnet/sourceforge/jaad/aac/gain/GainControl;->level:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, p2

    :goto_1
    array-length v5, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2
    const/high16 v8, 0x3f800000    # 1.0f

    if-ge v7, v5, :cond_3

    add-int/lit8 v9, v7, 0x1

    aget v10, v3, v7

    mul-int/lit8 v10, v10, 0x8

    aput v10, p6, v9

    aget v7, v4, v7

    invoke-direct {p0, v7}, Lnet/sourceforge/jaad/aac/gain/GainControl;->getGainChangePointID(I)I

    move-result v7

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    if-gez v7, :cond_2

    neg-int v7, v7

    int-to-double v12, v7

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-float v7, v10

    div-float/2addr v8, v7

    aput v8, p7, v9

    goto :goto_3

    :cond_2
    int-to-double v7, v7

    invoke-static {v10, v11, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v7, v7

    aput v7, p7, v9

    :goto_3
    move v7, v9

    goto :goto_2

    :cond_3
    aput v6, p6, v6

    const/4 v3, 0x1

    if-nez v5, :cond_4

    aput v8, p7, v6

    goto :goto_4

    :cond_4
    aget v4, p7, v3

    aput v4, p7, v6

    :goto_4
    aget v4, p7, v6

    add-int/2addr v5, v3

    aput v1, p6, v5

    aput v8, p7, v5

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_7

    aput v6, v2, v3

    const/4 v7, 0x0

    :goto_6
    if-gt v7, v5, :cond_6

    aget v8, p6, v7

    if-gt v8, v3, :cond_5

    aput v7, v2, v3

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_7
    :goto_7
    if-ge v6, v1, :cond_9

    aget v3, v2, v6

    aget v5, p6, v3

    if-lt v6, v5, :cond_8

    add-int/lit8 v7, v5, 0x7

    if-gt v6, v7, :cond_8

    aget v7, p7, v3

    add-int/lit8 v3, v3, 0x1

    aget v3, p7, v3

    sub-int v5, v6, v5

    invoke-direct {p0, v7, v3, v5}, Lnet/sourceforge/jaad/aac/gain/GainControl;->interpolateGain(FFI)F

    move-result v3

    aput v3, p8, v6

    goto :goto_8

    :cond_8
    add-int/lit8 v3, v3, 0x1

    aget v3, p7, v3

    aput v3, p8, v6

    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_9
    return v4
.end method

.method private calculateFunctionData(IILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;I)V
    .locals 23

    move/from16 v9, p1

    move-object/from16 v10, p3

    const/16 v0, 0xa

    new-array v11, v0, [I

    new-array v12, v0, [F

    new-array v13, v9, [F

    div-int/lit8 v14, v9, 0x2

    new-array v15, v14, [F

    new-array v8, v14, [F

    new-array v7, v14, [F

    sget-object v0, Lnet/sourceforge/jaad/aac/gain/GainControl$1;->$SwitchMap$net$sourceforge$jaad$aac$syntax$ICSInfo$WindowSequence:[I

    invoke-virtual/range {p3 .. p3}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/16 v16, 0x0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    goto :goto_0

    :cond_0
    div-int/lit8 v0, v9, 0x10

    mul-int/lit8 v1, v9, 0x7

    div-int/lit8 v1, v1, 0x20

    move v6, v0

    move v4, v1

    move v5, v14

    goto :goto_0

    :cond_1
    mul-int/lit8 v0, v9, 0x7

    div-int/lit8 v1, v0, 0x20

    div-int/lit8 v0, v9, 0x10

    move v5, v0

    move v4, v1

    move v6, v14

    goto :goto_0

    :cond_2
    move v4, v14

    move v6, v4

    const/4 v5, 0x0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v17, v4

    move v4, v6

    move/from16 v18, v5

    move/from16 v5, p1

    move/from16 v19, v6

    move-object v6, v11

    move-object/from16 v20, v7

    move-object v7, v12

    move-object/from16 v21, v8

    move-object v8, v15

    invoke-direct/range {v0 .. v8}, Lnet/sourceforge/jaad/aac/gain/GainControl;->calculateFMD(IIZII[I[F[F)F

    sget-object v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move/from16 v2, p4

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v4, v17

    move/from16 v5, p1

    move-object v6, v11

    move-object v7, v12

    move-object/from16 v8, v21

    invoke-direct/range {v0 .. v8}, Lnet/sourceforge/jaad/aac/gain/GainControl;->calculateFMD(IIZII[I[F[F)F

    move-result v22

    sget-object v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->LONG_START_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->LONG_STOP_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v4, v18

    move/from16 v5, p1

    move-object v6, v11

    move-object v7, v12

    move-object/from16 v8, v20

    invoke-direct/range {v0 .. v8}, Lnet/sourceforge/jaad/aac/gain/GainControl;->calculateFMD(IIZII[I[F[F)F

    :cond_5
    sget-object v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->LONG_STOP_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_6

    move/from16 v0, v19

    sub-int v2, v14, v0

    move/from16 v3, v17

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v2, :cond_7

    aput v1, v13, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_6
    move/from16 v3, v17

    move/from16 v0, v19

    const/4 v2, 0x0

    :cond_7
    sget-object v4, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ONLY_LONG_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    sget-object v4, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    :cond_8
    aput v1, v12, v16

    :cond_9
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v0, :cond_a

    add-int v5, v4, v2

    aget v6, v12, v16

    mul-float v6, v6, v22

    aget v7, v15, v4

    mul-float v6, v6, v7

    aput v6, v13, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_a
    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_b

    add-int v5, v4, v2

    add-int/2addr v5, v0

    aget v6, v12, v16

    aget v7, v21, v4

    mul-float v6, v6, v7

    aput v6, v13, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_b
    sget-object v4, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->LONG_START_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v4}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    move/from16 v4, v18

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v4, :cond_c

    add-int v6, v2, v0

    add-int/2addr v6, v3

    aget v5, v20, v2

    aput v5, v13, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_c
    sub-int/2addr v14, v3

    sub-int/2addr v14, v4

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v14, :cond_e

    add-int v6, v2, v0

    add-int/2addr v6, v3

    add-int/2addr v6, v4

    aput v1, v13, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_d
    move/from16 v4, v18

    sget-object v5, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->LONG_STOP_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {v10, v5}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    const/4 v5, 0x0

    :goto_7
    if-ge v5, v4, :cond_e

    add-int v6, v5, v2

    add-int/2addr v6, v0

    add-int/2addr v6, v3

    aget v7, v20, v5

    aput v7, v13, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_e
    const/4 v0, 0x0

    :goto_8
    if-ge v0, v9, :cond_f

    move-object/from16 v2, p0

    iget-object v3, v2, Lnet/sourceforge/jaad/aac/gain/GainControl;->_function:[F

    aget v4, v13, v0

    div-float v4, v1, v4

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_f
    move-object/from16 v2, p0

    return-void
.end method

.method private compensate([F[[FLnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;I)V
    .locals 7

    sget-object v0, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {p3, v0}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v0, v2, :cond_3

    iget v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbShort:I

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {p0, v2, p4, p3, v0}, Lnet/sourceforge/jaad/aac/gain/GainControl;->calculateFunctionData(IILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;I)V

    const/4 v2, 0x0

    :goto_1
    iget v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbShort:I

    mul-int/lit8 v4, v3, 0x2

    if-ge v2, v4, :cond_0

    iget v4, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    mul-int v4, v4, p4

    mul-int/lit8 v4, v4, 0x2

    mul-int v3, v3, v0

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v4, v3

    add-int/2addr v4, v2

    aget v3, p1, v4

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->_function:[F

    aget v5, v5, v2

    mul-float v3, v3, v5

    aput v3, p1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_2
    iget v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbShort:I

    if-ge v2, v3, :cond_1

    iget v4, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    mul-int/lit8 v5, v4, 0x7

    div-int/lit8 v5, v5, 0x10

    add-int/2addr v5, v2

    mul-int v6, v3, v0

    add-int/2addr v5, v6

    mul-int v4, v4, p4

    mul-int/lit8 v4, v4, 0x2

    mul-int v3, v3, v0

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v4, v3

    add-int/2addr v4, v2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    aget-object v3, v3, p4

    aget v6, v3, v5

    aget v4, p1, v4

    add-float/2addr v6, v4

    aput v6, v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_3
    iget v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbShort:I

    if-ge v2, v3, :cond_2

    iget v4, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    mul-int/lit8 v5, v4, 0x7

    div-int/lit8 v5, v5, 0x10

    add-int/2addr v5, v2

    add-int/lit8 v6, v0, 0x1

    mul-int v6, v6, v3

    add-int/2addr v5, v6

    mul-int v4, v4, p4

    mul-int/lit8 v4, v4, 0x2

    mul-int v6, v0, v3

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v4, v6

    add-int/2addr v4, v3

    add-int/2addr v4, v2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    aget-object v3, v3, p4

    aget v4, p1, v4

    aput v4, v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->locationPrev:[[[I

    aget-object v2, v2, p4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->location:[[[I

    aget-object v3, v3, p4

    aget-object v3, v3, v0

    array-length v4, v3

    invoke-static {v3, v4}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object v3

    aput-object v3, v2, v1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->levelPrev:[[[I

    aget-object v2, v2, p4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->level:[[[I

    aget-object v3, v3, p4

    aget-object v3, v3, v0

    array-length v4, v3

    invoke-static {v3, v4}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_3
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    aget-object p1, p1, p4

    aget-object p2, p2, p4

    iget p3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    invoke-static {p1, v1, p2, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    aget-object p1, p1, p4

    iget p2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    invoke-static {p1, p2, p1, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_7

    :cond_4
    iget v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0, p4, p3, v1}, Lnet/sourceforge/jaad/aac/gain/GainControl;->calculateFunctionData(IILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;I)V

    const/4 v0, 0x0

    :goto_4
    iget v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    mul-int/lit8 v3, v2, 0x2

    if-ge v0, v3, :cond_5

    mul-int v2, v2, p4

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v0

    aget v3, p1, v2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->_function:[F

    aget v4, v4, v0

    mul-float v3, v3, v4

    aput v3, p1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_5
    iget v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    if-ge v0, v2, :cond_6

    aget-object v3, p2, p4

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    aget-object v4, v4, p4

    aget v4, v4, v0

    mul-int v2, v2, p4

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v0

    aget v2, p1, v2

    add-float/2addr v4, v2

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_6
    const/4 p2, 0x0

    :goto_6
    iget v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->lbLong:I

    if-ge p2, v0, :cond_7

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->overlap:[[F

    aget-object v2, v2, p4

    mul-int v3, p4, v0

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v0

    add-int/2addr v3, p2

    aget v0, p1, v3

    aput v0, v2, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_6

    :cond_7
    sget-object p1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ONLY_LONG_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {p3, p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result p1

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->locationPrev:[[[I

    aget-object p2, p2, p4

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->location:[[[I

    aget-object p3, p3, p4

    aget-object p3, p3, p1

    array-length v0, p3

    invoke-static {p3, v0}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object p3

    aput-object p3, p2, v1

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->levelPrev:[[[I

    aget-object p2, p2, p4

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->level:[[[I

    aget-object p3, p3, p4

    aget-object p1, p3, p1

    array-length p3, p1

    invoke-static {p1, p3}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object p1

    aput-object p1, p2, v1

    :goto_7
    return-void
.end method

.method private getGainChangePointID(I)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_1

    sget-object v2, Lnet/sourceforge/jaad/aac/gain/GainControl;->LN_GAIN:[I

    aget v2, v2, v1

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private interpolateGain(FFI)F
    .locals 6

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v0, v4

    double-to-float p1, v0

    float-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v0, v4

    double-to-float p2, v0

    rsub-int/lit8 v0, p3, 0x8

    int-to-float v0, v0

    mul-float v0, v0, p1

    int-to-float p1, p3

    mul-float p1, p1, p2

    add-float/2addr v0, p1

    const/high16 p1, 0x41000000    # 8.0f

    div-float/2addr v0, p1

    float-to-double p1, v0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->maxBand:I

    sget-object v1, Lnet/sourceforge/jaad/aac/gain/GainControl$1;->$SwitchMap$net$sourceforge$jaad$aac$syntax$ICSInfo$WindowSequence:[I

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ordinal()I

    move-result p2

    aget p2, v1, p2

    const/4 v1, 0x3

    const/4 v3, 0x5

    const/4 v4, 0x4

    if-eq p2, v2, :cond_3

    if-eq p2, v0, :cond_2

    if-eq p2, v1, :cond_1

    if-eq p2, v4, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x2

    const/4 v3, 0x4

    goto :goto_1

    :cond_1
    const/4 p2, 0x2

    const/4 v3, 0x4

    goto :goto_0

    :cond_2
    const/16 p2, 0x8

    const/4 v3, 0x2

    :goto_0
    const/4 v5, 0x2

    goto :goto_2

    :cond_3
    const/4 p2, 0x1

    :goto_1
    const/4 v5, 0x5

    :goto_2
    iget v6, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->maxBand:I

    new-array v7, v0, [I

    aput p2, v7, v2

    const/4 v8, 0x0

    aput v6, v7, v8

    const-class v6, [I

    invoke-static {v6, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[[I

    iput-object v7, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->level:[[[I

    iget v7, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->maxBand:I

    new-array v0, v0, [I

    aput p2, v0, v2

    aput v7, v0, v8

    invoke-static {v6, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->location:[[[I

    :goto_3
    iget v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->maxBand:I

    if-ge v2, v0, :cond_7

    const/4 v0, 0x0

    :goto_4
    if-ge v0, p2, :cond_6

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v6

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->level:[[[I

    aget-object v7, v7, v2

    new-array v9, v6, [I

    aput-object v9, v7, v0

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->location:[[[I

    aget-object v7, v7, v2

    new-array v9, v6, [I

    aput-object v9, v7, v0

    const/4 v7, 0x0

    :goto_5
    if-ge v7, v6, :cond_5

    iget-object v9, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->level:[[[I

    aget-object v9, v9, v2

    aget-object v9, v9, v0

    invoke-interface {p1, v4}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v10

    aput v10, v9, v7

    if-nez v0, :cond_4

    move v9, v3

    goto :goto_6

    :cond_4
    move v9, v5

    :goto_6
    iget-object v10, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->location:[[[I

    aget-object v10, v10, v2

    aget-object v10, v10, v0

    invoke-interface {p1, v9}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v9

    aput v9, v10, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_7
    return-void
.end method

.method public process([FIILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->imdct:Lnet/sourceforge/jaad/aac/gain/IMDCT;

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->buffer1:[F

    move-object v1, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/gain/IMDCT;->process([F[FIILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V

    const/4 p2, 0x0

    :goto_0
    const/4 p3, 0x4

    if-ge p2, p3, :cond_0

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->buffer1:[F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->buffer2:[[F

    invoke-direct {p0, p3, v0, p4, p2}, Lnet/sourceforge/jaad/aac/gain/GainControl;->compensate([F[[FLnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->ipqf:Lnet/sourceforge/jaad/aac/gain/IPQF;

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->buffer2:[[F

    iget p4, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->frameLen:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/gain/GainControl;->maxBand:I

    invoke-virtual {p2, p3, p4, v0, p1}, Lnet/sourceforge/jaad/aac/gain/IPQF;->process([[FII[F)V

    return-void
.end method
