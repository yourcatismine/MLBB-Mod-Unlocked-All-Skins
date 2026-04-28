.class Lnet/sourceforge/jaad/aac/gain/IMDCT;
.super Ljava/lang/Object;
.source "IMDCT.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/gain/GCConstants;
.implements Lnet/sourceforge/jaad/aac/gain/IMDCTTables;
.implements Lnet/sourceforge/jaad/aac/gain/Windows;


# static fields
.field private static final LONG_WINDOWS:[[F

.field private static final SHORT_WINDOWS:[[F


# instance fields
.field private final frameLen:I

.field private final lbLong:I

.field private final lbMid:I

.field private final lbShort:I

.field private final shortFrameLen:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    new-array v1, v0, [[F

    sget-object v2, Lnet/sourceforge/jaad/aac/gain/IMDCT;->SINE_256:[F

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lnet/sourceforge/jaad/aac/gain/IMDCT;->KBD_256:[F

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sput-object v1, Lnet/sourceforge/jaad/aac/gain/IMDCT;->LONG_WINDOWS:[[F

    new-array v0, v0, [[F

    sget-object v1, Lnet/sourceforge/jaad/aac/gain/IMDCT;->SINE_32:[F

    aput-object v1, v0, v3

    sget-object v1, Lnet/sourceforge/jaad/aac/gain/IMDCT;->KBD_32:[F

    aput-object v1, v0, v4

    sput-object v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->SHORT_WINDOWS:[[F

    return-void
.end method

.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->frameLen:I

    div-int/lit8 v0, p1, 0x4

    iput v0, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    div-int/lit8 p1, p1, 0x8

    iput p1, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->shortFrameLen:I

    div-int/lit8 p1, p1, 0x4

    iput p1, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    return-void
.end method

.method private imdct([F[F[FI)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v0, p2

    move/from16 v1, p4

    div-int/lit8 v2, v1, 0x2

    const/16 v3, 0x100

    if-ne v1, v3, :cond_0

    sget-object v3, Lnet/sourceforge/jaad/aac/gain/IMDCT;->IMDCT_TABLE_256:[[F

    sget-object v4, Lnet/sourceforge/jaad/aac/gain/IMDCT;->IMDCT_POST_TABLE_256:[[F

    goto :goto_0

    :cond_0
    const/16 v3, 0x20

    if-ne v1, v3, :cond_8

    sget-object v3, Lnet/sourceforge/jaad/aac/gain/IMDCT;->IMDCT_TABLE_32:[[F

    sget-object v4, Lnet/sourceforge/jaad/aac/gain/IMDCT;->IMDCT_POST_TABLE_32:[[F

    :goto_0
    new-array v5, v1, [F

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v2, :cond_1

    mul-int/lit8 v8, v7, 0x2

    aget v8, p1, v8

    aput v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    move v7, v2

    :goto_2
    const/4 v8, 0x1

    if-ge v7, v1, :cond_2

    mul-int/lit8 v9, v1, 0x2

    sub-int/2addr v9, v8

    mul-int/lit8 v8, v7, 0x2

    sub-int/2addr v9, v8

    aget v8, p1, v9

    neg-float v8, v8

    aput v8, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, 0x2

    new-array v9, v7, [I

    aput v7, v9, v8

    aput v2, v9, v6

    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v9}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [[F

    const/4 v10, 0x0

    :goto_3
    if-ge v10, v2, :cond_3

    aget-object v11, v9, v10

    aget-object v12, v3, v10

    aget v13, v12, v6

    mul-int/lit8 v14, v10, 0x2

    aget v15, v5, v14

    mul-float v13, v13, v15

    aget v15, v12, v8

    add-int/lit8 v16, v14, 0x1

    aget v17, v5, v16

    mul-float v17, v17, v15

    sub-float v13, v13, v17

    aput v13, v11, v6

    aget v12, v12, v6

    aget v13, v5, v16

    mul-float v12, v12, v13

    aget v13, v5, v14

    mul-float v15, v15, v13

    add-float/2addr v12, v15

    aput v12, v11, v8

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_3
    invoke-static {v9, v2}, Lnet/sourceforge/jaad/aac/gain/FFT;->process([[FI)V

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_4

    aget-object v10, v4, v3

    aget v11, v10, v6

    aget-object v12, v9, v3

    aget v13, v12, v6

    mul-float v11, v11, v13

    aget v13, v10, v8

    add-int/lit8 v14, v2, -0x1

    sub-int/2addr v14, v3

    aget-object v14, v9, v14

    aget v15, v14, v6

    mul-float v13, v13, v15

    add-float/2addr v11, v13

    aget v13, v10, v7

    aget v15, v12, v8

    mul-float v13, v13, v15

    add-float/2addr v11, v13

    const/4 v13, 0x3

    aget v15, v10, v13

    aget v16, v14, v8

    mul-float v15, v15, v16

    add-float/2addr v11, v15

    aput v11, v5, v3

    add-int/lit8 v11, v1, -0x1

    sub-int/2addr v11, v3

    aget v15, v10, v7

    aget v16, v12, v6

    mul-float v15, v15, v16

    aget v13, v10, v13

    aget v16, v14, v6

    mul-float v13, v13, v16

    sub-float/2addr v15, v13

    aget v13, v10, v6

    aget v12, v12, v8

    mul-float v13, v13, v12

    sub-float/2addr v15, v13

    aget v10, v10, v8

    aget v12, v14, v8

    mul-float v10, v10, v12

    add-float/2addr v15, v10

    aput v15, v5, v11

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_4
    invoke-static {v5, v2, v0, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_5
    mul-int/lit8 v3, v1, 0x3

    div-int/2addr v3, v7

    if-ge v2, v3, :cond_5

    add-int/lit8 v3, v3, -0x1

    sub-int/2addr v3, v2

    aget v3, v5, v3

    neg-float v3, v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_5
    move v2, v3

    :goto_6
    mul-int/lit8 v4, v1, 0x2

    if-ge v2, v4, :cond_6

    sub-int v4, v2, v3

    aget v4, v5, v4

    neg-float v4, v4

    aput v4, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_6
    :goto_7
    if-ge v6, v1, :cond_7

    aget v2, v0, v6

    aget v3, p3, v6

    mul-float v2, v2, v3

    aput v2, v0, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_7
    return-void

    :cond_8
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    const-string v1, "gain control: unexpected IMDCT length"

    invoke-direct {v0, v1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_9

    :goto_8
    throw v0

    :goto_9
    goto :goto_8
.end method

.method private process2([F[FLnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;III)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object v0, p0

    iget v1, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    new-array v2, v1, [F

    mul-int/lit8 v3, v1, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x2

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [F

    iget v5, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    mul-int/lit8 v6, v5, 0x2

    new-array v6, v6, [F

    mul-int/lit8 v5, v5, 0x2

    new-array v5, v5, [F

    sget-object v7, Lnet/sourceforge/jaad/aac/gain/IMDCT$1;->$SwitchMap$net$sourceforge$jaad$aac$syntax$ICSInfo$WindowSequence:[I

    invoke-virtual/range {p3 .. p3}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->ordinal()I

    move-result v8

    aget v7, v7, v8

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eq v7, v9, :cond_9

    if-eq v7, v4, :cond_8

    const/4 v9, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    if-eq v7, v9, :cond_4

    const/4 v9, 0x4

    if-eq v7, v9, :cond_0

    goto/16 :goto_a

    :cond_0
    const/4 v7, 0x0

    :goto_0
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    if-ge v7, v9, :cond_1

    aput v11, v1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_1
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    if-ge v7, v9, :cond_2

    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    add-int/2addr v9, v7

    sget-object v11, Lnet/sourceforge/jaad/aac/gain/IMDCT;->SHORT_WINDOWS:[[F

    aget-object v11, v11, p5

    aget v11, v11, v7

    aput v11, v1, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_2
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    if-ge v7, v9, :cond_3

    add-int/2addr v9, v7

    iget v11, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    add-int/2addr v9, v11

    aput v10, v1, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    :goto_3
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    if-ge v7, v9, :cond_a

    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    add-int v11, v7, v10

    iget v12, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    add-int/2addr v11, v12

    add-int/2addr v11, v10

    sget-object v10, Lnet/sourceforge/jaad/aac/gain/IMDCT;->LONG_WINDOWS:[[F

    aget-object v10, v10, p4

    add-int/lit8 v9, v9, -0x1

    sub-int/2addr v9, v7

    aget v9, v10, v9

    aput v9, v1, v11

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    :goto_4
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    if-ge v7, v9, :cond_5

    sget-object v9, Lnet/sourceforge/jaad/aac/gain/IMDCT;->LONG_WINDOWS:[[F

    aget-object v9, v9, p5

    aget v9, v9, v7

    aput v9, v1, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_5
    const/4 v7, 0x0

    :goto_5
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    if-ge v7, v9, :cond_6

    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    add-int/2addr v9, v7

    aput v10, v1, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_6
    const/4 v7, 0x0

    :goto_6
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    if-ge v7, v9, :cond_7

    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    add-int/2addr v10, v7

    iget v12, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    add-int/2addr v10, v12

    sget-object v12, Lnet/sourceforge/jaad/aac/gain/IMDCT;->SHORT_WINDOWS:[[F

    aget-object v12, v12, p4

    add-int/lit8 v9, v9, -0x1

    sub-int/2addr v9, v7

    aget v9, v12, v9

    aput v9, v1, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_7
    const/4 v7, 0x0

    :goto_7
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbMid:I

    if-ge v7, v9, :cond_a

    add-int/2addr v9, v7

    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    add-int/2addr v9, v10

    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    add-int/2addr v9, v10

    aput v11, v1, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_8
    const/4 v7, 0x0

    :goto_8
    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    if-ge v7, v10, :cond_a

    sget-object v11, Lnet/sourceforge/jaad/aac/gain/IMDCT;->SHORT_WINDOWS:[[F

    aget-object v12, v11, p5

    aget v12, v12, v7

    aput v12, v6, v7

    mul-int/lit8 v12, v10, 0x2

    sub-int/2addr v12, v9

    sub-int/2addr v12, v7

    aget-object v11, v11, p4

    aget v13, v11, v7

    aput v13, v6, v12

    aget v12, v11, v7

    aput v12, v5, v7

    mul-int/lit8 v10, v10, 0x2

    sub-int/2addr v10, v9

    sub-int/2addr v10, v7

    aget v11, v11, v7

    aput v11, v5, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_8

    :cond_9
    const/4 v7, 0x0

    :goto_9
    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    if-ge v7, v10, :cond_a

    sget-object v11, Lnet/sourceforge/jaad/aac/gain/IMDCT;->LONG_WINDOWS:[[F

    aget-object v12, v11, p5

    aget v12, v12, v7

    aput v12, v1, v7

    mul-int/lit8 v10, v10, 0x2

    sub-int/2addr v10, v9

    sub-int/2addr v10, v7

    aget-object v11, v11, p4

    aget v11, v11, v7

    aput v11, v1, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    :cond_a
    :goto_a
    sget-object v7, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    move-object/from16 v9, p3

    invoke-virtual {v9, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    const/4 v7, 0x0

    :goto_b
    const/16 v9, 0x8

    if-ge v7, v9, :cond_10

    const/4 v9, 0x0

    :goto_c
    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    if-ge v9, v10, :cond_b

    iget v11, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    mul-int v11, v11, p6

    mul-int v10, v10, v7

    add-int/2addr v11, v10

    add-int/2addr v11, v9

    aget v10, p1, v11

    aput v10, v2, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_c

    :cond_b
    if-nez v7, :cond_c

    mul-int/lit8 v10, v10, 0x2

    invoke-static {v6, v8, v1, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_d

    :cond_c
    mul-int/lit8 v10, v10, 0x2

    invoke-static {v5, v8, v1, v8, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_d
    iget v9, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    invoke-direct {p0, v2, v3, v1, v9}, Lnet/sourceforge/jaad/aac/gain/IMDCT;->imdct([F[F[FI)V

    const/4 v9, 0x0

    :goto_e
    iget v10, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    mul-int/lit8 v11, v10, 0x2

    if-ge v9, v11, :cond_d

    iget v11, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    mul-int v11, v11, p6

    mul-int/lit8 v11, v11, 0x2

    mul-int v10, v10, v7

    mul-int/lit8 v10, v10, 0x2

    add-int/2addr v11, v10

    add-int/2addr v11, v9

    aget v10, v3, v9

    const/high16 v12, 0x42000000    # 32.0f

    div-float/2addr v10, v12

    aput v10, p2, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_e

    :cond_d
    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_e
    const/4 v5, 0x0

    :goto_f
    iget v6, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    if-ge v5, v6, :cond_f

    mul-int v6, v6, p6

    add-int/2addr v6, v5

    aget v6, p1, v6

    aput v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_f

    :cond_f
    invoke-direct {p0, v2, v3, v1, v6}, Lnet/sourceforge/jaad/aac/gain/IMDCT;->imdct([F[F[FI)V

    :goto_10
    iget v1, v0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    mul-int/lit8 v2, v1, 0x2

    if-ge v8, v2, :cond_10

    mul-int v1, v1, p6

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v8

    aget v2, v3, v8

    const/high16 v5, 0x43800000    # 256.0f

    div-float/2addr v2, v5

    aput v2, p2, v1

    add-int/lit8 v8, v8, 0x1

    goto :goto_10

    :cond_10
    return-void
.end method


# virtual methods
.method process([F[FIILnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->frameLen:I

    new-array v0, v0, [F

    sget-object v1, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->EIGHT_SHORT_SEQUENCE:Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;

    invoke-virtual {p5, v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v8, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v8, :cond_6

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_2

    const/4 v4, 0x0

    :goto_2
    iget v5, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbShort:I

    if-ge v4, v5, :cond_1

    rem-int/lit8 v6, v1, 0x2

    if-nez v6, :cond_0

    iget v6, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    mul-int v6, v6, v1

    mul-int v7, v5, v3

    add-int/2addr v6, v7

    add-int/2addr v6, v4

    iget v7, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->shortFrameLen:I

    mul-int v7, v7, v3

    mul-int v5, v5, v1

    add-int/2addr v7, v5

    add-int/2addr v7, v4

    aget v5, p1, v7

    aput v5, v0, v6

    goto :goto_3

    :cond_0
    iget v6, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    mul-int v6, v6, v1

    mul-int v7, v5, v3

    add-int/2addr v6, v7

    add-int/2addr v6, v4

    iget v7, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->shortFrameLen:I

    mul-int v7, v7, v3

    mul-int v9, v5, v1

    add-int/2addr v7, v9

    add-int/2addr v7, v5

    add-int/lit8 v7, v7, -0x1

    sub-int/2addr v7, v4

    aget v5, p1, v7

    aput v5, v0, v6

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_4
    if-ge v1, v8, :cond_6

    const/4 v3, 0x0

    :goto_5
    iget v4, p0, Lnet/sourceforge/jaad/aac/gain/IMDCT;->lbLong:I

    if-ge v3, v4, :cond_5

    rem-int/lit8 v5, v1, 0x2

    if-nez v5, :cond_4

    mul-int v5, v4, v1

    add-int/2addr v5, v3

    mul-int v4, v4, v1

    add-int/2addr v4, v3

    aget v4, p1, v4

    aput v4, v0, v5

    goto :goto_6

    :cond_4
    mul-int v5, v4, v1

    add-int/2addr v5, v3

    mul-int v6, v4, v1

    add-int/2addr v6, v4

    add-int/lit8 v6, v6, -0x1

    sub-int/2addr v6, v3

    aget v4, p1, v6

    aput v4, v0, v5

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_6
    const/4 p1, 0x0

    :goto_7
    if-ge p1, v8, :cond_7

    move-object v1, p0

    move-object v2, v0

    move-object v3, p2

    move-object v4, p5

    move v5, p3

    move v6, p4

    move v7, p1

    invoke-direct/range {v1 .. v7}, Lnet/sourceforge/jaad/aac/gain/IMDCT;->process2([F[FLnet/sourceforge/jaad/aac/syntax/ICSInfo$WindowSequence;III)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_7
    return-void
.end method
