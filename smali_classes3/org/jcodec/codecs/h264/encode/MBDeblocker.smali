.class public Lorg/jcodec/codecs/h264/encode/MBDeblocker;
.super Ljava/lang/Object;
.source "MBDeblocker.java"


# static fields
.field private static BS_I:[[I

.field static LOOKUP_IDX_P_H:[[I

.field static LOOKUP_IDX_P_V:[[I

.field static LOOKUP_IDX_Q_H:[[I

.field static LOOKUP_IDX_Q_V:[[I

.field private static P_POS_H:[[I

.field private static P_POS_H_CHR:[[I

.field private static P_POS_V:[[I

.field private static P_POS_V_CHR:[[I

.field private static Q_POS_H:[[I

.field private static Q_POS_H_CHR:[[I

.field private static Q_POS_V:[[I

.field private static Q_POS_V_CHR:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x4

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-array v2, v0, [I

    fill-array-data v2, :array_2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-array v2, v0, [I

    fill-array-data v2, :array_3

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sput-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_P_V:[[I

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_4

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_5

    aput-object v2, v1, v4

    new-array v2, v0, [I

    fill-array-data v2, :array_6

    aput-object v2, v1, v5

    new-array v2, v0, [I

    fill-array-data v2, :array_7

    aput-object v2, v1, v6

    sput-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_Q_V:[[I

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_8

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_9

    aput-object v2, v1, v4

    new-array v2, v0, [I

    fill-array-data v2, :array_a

    aput-object v2, v1, v5

    new-array v2, v0, [I

    fill-array-data v2, :array_b

    aput-object v2, v1, v6

    sput-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_P_H:[[I

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_c

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_d

    aput-object v2, v1, v4

    new-array v2, v0, [I

    fill-array-data v2, :array_e

    aput-object v2, v1, v5

    new-array v2, v0, [I

    fill-array-data v2, :array_f

    aput-object v2, v1, v6

    sput-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_Q_H:[[I

    new-array v1, v0, [[I

    new-array v2, v0, [I

    fill-array-data v2, :array_10

    aput-object v2, v1, v3

    new-array v2, v0, [I

    fill-array-data v2, :array_11

    aput-object v2, v1, v4

    new-array v2, v0, [I

    fill-array-data v2, :array_12

    aput-object v2, v1, v5

    new-array v0, v0, [I

    fill-array-data v0, :array_13

    aput-object v0, v1, v6

    sput-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->BS_I:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildPPosV()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildQPosV()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildPPosH()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildQPosH()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildPPosVChr()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V_CHR:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildQPosVChr()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V_CHR:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildPPosHChr()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H_CHR:[[I

    invoke-static {}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->buildQPosHChr()[[I

    move-result-object v0

    sput-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H_CHR:[[I

    return-void

    :array_0
    .array-data 4
        0x3
        0x7
        0xb
        0xf
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x4
        0x8
        0xc
    .end array-data

    :array_2
    .array-data 4
        0x1
        0x5
        0x9
        0xd
    .end array-data

    :array_3
    .array-data 4
        0x2
        0x6
        0xa
        0xe
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x4
        0x8
        0xc
    .end array-data

    :array_5
    .array-data 4
        0x1
        0x5
        0x9
        0xd
    .end array-data

    :array_6
    .array-data 4
        0x2
        0x6
        0xa
        0xe
    .end array-data

    :array_7
    .array-data 4
        0x3
        0x7
        0xb
        0xf
    .end array-data

    :array_8
    .array-data 4
        0xc
        0xd
        0xe
        0xf
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data

    :array_a
    .array-data 4
        0x4
        0x5
        0x6
        0x7
    .end array-data

    :array_b
    .array-data 4
        0x8
        0x9
        0xa
        0xb
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x1
        0x2
        0x3
    .end array-data

    :array_d
    .array-data 4
        0x4
        0x5
        0x6
        0x7
    .end array-data

    :array_e
    .array-data 4
        0x8
        0x9
        0xa
        0xb
    .end array-data

    :array_f
    .array-data 4
        0xc
        0xd
        0xe
        0xf
    .end array-data

    :array_10
    .array-data 4
        0x4
        0x4
        0x4
        0x4
    .end array-data

    :array_11
    .array-data 4
        0x3
        0x3
        0x3
        0x3
    .end array-data

    :array_12
    .array-data 4
        0x3
        0x3
        0x3
        0x3
    .end array-data

    :array_13
    .array-data 4
        0x3
        0x3
        0x3
        0x3
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildPPosH()[[I
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x10

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v2, 0x6

    add-int/2addr v5, v3

    add-int/lit8 v5, v5, 0x30

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private static buildPPosHChr()[[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    aget-object v5, v0, v2

    shl-int/lit8 v6, v2, 0x4

    add-int/2addr v6, v3

    add-int/2addr v6, v4

    aput v6, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    nop

    :array_0
    .array-data 4
        0x4
        0x8
    .end array-data
.end method

.method private static buildPPosV()[[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x10

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v3, 0x4

    shl-int/lit8 v6, v2, 0x2

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x3

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private static buildPPosVChr()[[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v3, 0x3

    shl-int/lit8 v6, v2, 0x1

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x8
    .end array-data
.end method

.method private static buildQPosH()[[I
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x10

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v2, 0x6

    add-int/2addr v5, v3

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private static buildQPosHChr()[[I
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v2, 0x4

    add-int/2addr v5, v3

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x8
    .end array-data
.end method

.method private static buildQPosV()[[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x10

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v3, 0x4

    shl-int/lit8 v6, v2, 0x2

    add-int/2addr v5, v6

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x10
    .end array-data
.end method

.method private static buildQPosVChr()[[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0x8

    if-ge v3, v4, :cond_0

    aget-object v4, v0, v2

    shl-int/lit8 v5, v3, 0x3

    shl-int/lit8 v6, v2, 0x1

    add-int/2addr v5, v6

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x4
        0x8
    .end array-data
.end method

.method static calcStrengthForBlocks(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;[[I[[I[[I)V
    .locals 9

    const/4 v0, 0x4

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p2, v1

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getType()Lorg/jcodec/codecs/h264/io/model/MBType;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jcodec/codecs/h264/io/model/MBType;->isIntra()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMx()[I

    move-result-object v4

    aget-object v5, p3, v1

    aget v5, v5, v2

    aget v4, v4, v5

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMx()[I

    move-result-object v5

    aget-object v6, p4, v1

    aget v6, v6, v2

    aget v5, v5, v6

    invoke-static {v4, v5}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->strengthMv(II)I

    move-result v4

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMy()[I

    move-result-object v5

    aget-object v6, p3, v1

    aget v6, v6, v2

    aget v5, v5, v6

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMy()[I

    move-result-object v6

    aget-object v7, p4, v1

    aget v7, v7, v2

    aget v6, v6, v7

    invoke-static {v5, v6}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->strengthMv(II)I

    move-result v5

    invoke-virtual {p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getNc()[I

    move-result-object v6

    aget-object v7, p3, v1

    aget v7, v7, v2

    aget v6, v6, v7

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getNc()[I

    move-result-object v7

    aget-object v8, p4, v1

    aget v8, v8, v2

    aget v7, v7, v8

    invoke-static {v6, v7}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->strengthNc(II)I

    move-result v6

    invoke-static {v4, v5, v6}, Lorg/jcodec/common/tools/MathUtil;->max3(III)I

    move-result v4

    :goto_1
    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_2
    if-ge p1, v0, :cond_3

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_2

    aget-object v3, p2, p1

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMx()[I

    move-result-object v4

    aget-object v5, p3, p1

    aget v5, v5, v2

    aget v4, v4, v5

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMx()[I

    move-result-object v5

    aget-object v6, p4, p1

    aget v6, v6, v2

    aget v5, v5, v6

    invoke-static {v4, v5}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->strengthMv(II)I

    move-result v4

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMy()[I

    move-result-object v5

    aget-object v6, p3, p1

    aget v6, v6, v2

    aget v5, v5, v6

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getMy()[I

    move-result-object v6

    aget-object v7, p4, p1

    aget v7, v7, v2

    aget v6, v6, v7

    invoke-static {v5, v6}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->strengthMv(II)I

    move-result v5

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getNc()[I

    move-result-object v6

    aget-object v7, p3, p1

    aget v7, v7, v2

    aget v6, v6, v7

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getNc()[I

    move-result-object v7

    aget-object v8, p4, p1

    aget v8, v8, v2

    aget v7, v7, v8

    invoke-static {v6, v7}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->strengthNc(II)I

    move-result v6

    invoke-static {v4, v5, v6}, Lorg/jcodec/common/tools/MathUtil;->max3(III)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private deblockBorder([II[BI[BI[[I[[IZ)V
    .locals 23

    const/4 v0, 0x1

    if-eqz p9, :cond_0

    const/16 v1, 0x10

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    mul-int/lit8 v2, v1, 0x2

    mul-int/lit8 v3, v1, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x4

    if-ge v5, v6, :cond_3

    aget v7, p1, v5

    if-ne v7, v6, :cond_1

    shl-int/lit8 v7, v5, 0x2

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v6, :cond_2

    aget-object v9, p7, p4

    aget v18, v9, v7

    sub-int v15, v18, v3

    sub-int v16, v18, v2

    sub-int v17, v18, v1

    aget-object v9, p8, p6

    aget v19, v9, v7

    add-int v20, v19, v1

    add-int v21, v19, v2

    add-int v22, v19, v3

    move-object/from16 v10, p0

    move/from16 v11, p2

    move/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p5

    invoke-virtual/range {v10 .. v22}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->filterBs4(II[B[BIIIIIIII)V

    add-int/lit8 v8, v8, 0x1

    add-int/2addr v7, v0

    goto :goto_2

    :cond_1
    if-lez v7, :cond_2

    shl-int/lit8 v7, v5, 0x2

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v6, :cond_2

    aget v10, p1, v5

    aget-object v9, p7, p4

    aget v17, v9, v7

    sub-int v15, v17, v2

    sub-int v16, v17, v1

    aget-object v9, p8, p6

    aget v18, v9, v7

    add-int v19, v18, v1

    add-int v20, v18, v2

    move-object/from16 v9, p0

    move/from16 v11, p2

    move/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v14, p5

    invoke-virtual/range {v9 .. v20}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->filterBs(III[B[BIIIIII)V

    add-int/lit8 v8, v8, 0x1

    add-int/2addr v7, v0

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private deblockBorderChroma([II[BI[BI[[I[[IZ)V
    .locals 17

    const/4 v0, 0x1

    if-eqz p9, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x4

    if-ge v3, v4, :cond_3

    aget v5, p1, v3

    const/4 v6, 0x2

    if-ne v5, v4, :cond_1

    shl-int/lit8 v4, v3, 0x1

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v6, :cond_2

    aget-object v7, p7, p4

    aget v14, v7, v4

    sub-int v13, v14, v1

    aget-object v7, p8, p6

    aget v15, v7, v4

    add-int v16, v15, v1

    move-object/from16 v8, p0

    move/from16 v9, p2

    move/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p5

    invoke-virtual/range {v8 .. v16}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->filterBs4Chr(II[B[BIIII)V

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v0

    goto :goto_2

    :cond_1
    if-lez v5, :cond_2

    shl-int/lit8 v4, v3, 0x1

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v6, :cond_2

    aget v8, p1, v3

    aget-object v7, p7, p4

    aget v14, v7, v4

    sub-int v13, v14, v1

    aget-object v7, p8, p6

    aget v15, v7, v4

    add-int v16, v15, v1

    move-object/from16 v7, p0

    move/from16 v9, p2

    move/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v12, p5

    invoke-virtual/range {v7 .. v16}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->filterBsChr(III[B[BIIII)V

    add-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v0

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static strengthMv(II)I
    .locals 0

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/4 p1, 0x4

    if-lt p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static strengthNc(II)I
    .locals 0

    if-gtz p0, :cond_1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x2

    :goto_1
    return p0
.end method


# virtual methods
.method protected _filterBs(III[B[BIIIIIIZ)V
    .locals 13

    aget-byte v0, p4, p7

    aget-byte v1, p4, p8

    aget-byte v2, p5, p9

    aget-byte v3, p5, p10

    sget-object v4, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;->alphaTab:[I

    aget v4, v4, p2

    sget-object v5, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;->betaTab:[I

    aget v5, v5, p3

    sub-int v6, v1, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v6, v4, :cond_0

    sub-int v4, v0, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-ge v4, v5, :cond_0

    sub-int v4, v3, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-ge v4, v5, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-nez v4, :cond_1

    return-void

    :cond_1
    sget-object v4, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;->tcs:[[I

    add-int/lit8 v6, p1, -0x1

    aget-object v4, v4, v6

    aget v4, v4, p2

    if-nez p12, :cond_6

    aget-byte v6, p4, p6

    sub-int/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    aget-byte v9, p5, p11

    sub-int/2addr v9, v2

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    if-ge v6, v5, :cond_2

    const/4 v10, 0x1

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_1
    add-int/2addr v10, v4

    if-ge v9, v5, :cond_3

    const/4 v11, 0x1

    goto :goto_2

    :cond_3
    const/4 v11, 0x0

    :goto_2
    add-int/2addr v10, v11

    if-ge v6, v5, :cond_4

    const/4 v6, 0x1

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    :goto_3
    if-ge v9, v5, :cond_5

    const/4 v7, 0x1

    :cond_5
    move v5, v7

    move v7, v6

    goto :goto_4

    :cond_6
    add-int/lit8 v10, v4, 0x1

    const/4 v5, 0x0

    :goto_4
    sub-int v6, v2, v1

    shl-int/lit8 v6, v6, 0x2

    sub-int v9, v0, v3

    add-int/2addr v6, v9

    add-int/lit8 v6, v6, 0x4

    shr-int/lit8 v6, v6, 0x3

    neg-int v9, v10

    if-ge v6, v9, :cond_7

    move v10, v9

    goto :goto_5

    :cond_7
    if-le v6, v10, :cond_8

    goto :goto_5

    :cond_8
    move v10, v6

    :goto_5
    add-int v6, v1, v10

    const/16 v9, -0x80

    if-ge v6, v9, :cond_9

    const/16 v6, -0x80

    :cond_9
    sub-int v10, v2, v10

    if-ge v10, v9, :cond_a

    const/16 v10, -0x80

    :cond_a
    const/16 v11, 0x7f

    if-eqz v7, :cond_d

    aget-byte v7, p4, p6

    add-int v12, v1, v2

    add-int/2addr v12, v8

    shr-int/2addr v12, v8

    add-int/2addr v7, v12

    shl-int/lit8 v12, v0, 0x1

    sub-int/2addr v7, v12

    shr-int/2addr v7, v8

    neg-int v12, v4

    if-ge v7, v12, :cond_b

    move v7, v12

    goto :goto_6

    :cond_b
    if-le v7, v4, :cond_c

    move v7, v4

    :cond_c
    :goto_6
    add-int/2addr v0, v7

    invoke-static {v0, v9, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p4, p7

    :cond_d
    if-eqz v5, :cond_10

    aget-byte v0, p5, p11

    add-int/2addr v1, v2

    add-int/2addr v1, v8

    shr-int/2addr v1, v8

    add-int/2addr v0, v1

    shl-int/lit8 v1, v3, 0x1

    sub-int/2addr v0, v1

    shr-int/2addr v0, v8

    neg-int v1, v4

    if-ge v0, v1, :cond_e

    move v4, v1

    goto :goto_7

    :cond_e
    if-le v0, v4, :cond_f

    goto :goto_7

    :cond_f
    move v4, v0

    :goto_7
    add-int/2addr v3, v4

    invoke-static {v3, v9, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p5, p10

    :cond_10
    invoke-static {v10, v9, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p5, p9

    invoke-static {v6, v9, v11}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p4, p8

    return-void
.end method

.method protected _filterBs4(II[B[BIIIIIIIIZ)V
    .locals 12

    aget-byte v0, p3, p8

    aget-byte v1, p4, p9

    aget-byte v2, p3, p7

    aget-byte v3, p4, p10

    sget-object v4, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;->alphaTab:[I

    aget v4, v4, p1

    sget-object v5, Lorg/jcodec/codecs/h264/decode/deblock/DeblockingFilter;->betaTab:[I

    aget v5, v5, p2

    sub-int v6, v0, v1

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ge v7, v4, :cond_0

    sub-int v7, v2, v0

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v5, :cond_0

    sub-int v7, v3, v1

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    if-ge v7, v5, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    if-nez v7, :cond_1

    return-void

    :cond_1
    if-eqz p13, :cond_2

    const/4 v8, 0x0

    goto :goto_3

    :cond_2
    aget-byte v7, p3, p6

    sub-int/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    aget-byte v10, p4, p11

    sub-int/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-ge v7, v5, :cond_3

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v7

    shr-int/lit8 v11, v4, 0x2

    add-int/lit8 v11, v11, 0x2

    if-ge v7, v11, :cond_3

    const/4 v7, 0x1

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    :goto_1
    if-ge v10, v5, :cond_4

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v5

    shr-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x2

    if-ge v5, v4, :cond_4

    goto :goto_2

    :cond_4
    const/4 v8, 0x0

    :goto_2
    move v9, v7

    :goto_3
    const/16 v4, 0x7f

    const/16 v5, -0x80

    if-eqz v9, :cond_5

    aget-byte v6, p3, p5

    aget-byte v7, p3, p6

    mul-int/lit8 v9, v2, 0x2

    add-int/2addr v9, v7

    mul-int/lit8 v10, v0, 0x2

    add-int/2addr v9, v10

    mul-int/lit8 v10, v1, 0x2

    add-int/2addr v9, v10

    add-int/2addr v9, v3

    add-int/lit8 v9, v9, 0x4

    shr-int/lit8 v9, v9, 0x3

    add-int v10, v7, v2

    add-int/2addr v10, v0

    add-int/2addr v10, v1

    add-int/lit8 v10, v10, 0x2

    shr-int/lit8 v10, v10, 0x2

    mul-int/lit8 v6, v6, 0x2

    mul-int/lit8 v7, v7, 0x3

    add-int/2addr v6, v7

    add-int/2addr v6, v2

    add-int/2addr v6, v0

    add-int/2addr v6, v1

    add-int/lit8 v6, v6, 0x4

    shr-int/lit8 v6, v6, 0x3

    invoke-static {v9, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    int-to-byte v7, v7

    aput-byte v7, p3, p8

    invoke-static {v10, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    int-to-byte v7, v7

    aput-byte v7, p3, p7

    invoke-static {v6, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, p3, p6

    goto :goto_4

    :cond_5
    mul-int/lit8 v6, v2, 0x2

    add-int/2addr v6, v0

    add-int/2addr v6, v3

    add-int/lit8 v6, v6, 0x2

    shr-int/lit8 v6, v6, 0x2

    invoke-static {v6, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, p3, p8

    :goto_4
    if-eqz v8, :cond_6

    if-nez p13, :cond_6

    aget-byte v6, p4, p11

    aget-byte v7, p4, p12

    mul-int/lit8 v8, v0, 0x2

    add-int/2addr v2, v8

    mul-int/lit8 v8, v1, 0x2

    add-int/2addr v2, v8

    mul-int/lit8 v8, v3, 0x2

    add-int/2addr v2, v8

    add-int/2addr v2, v6

    add-int/lit8 v2, v2, 0x4

    shr-int/lit8 v2, v2, 0x3

    add-int v8, v0, v1

    add-int/2addr v8, v3

    add-int/2addr v8, v6

    add-int/lit8 v8, v8, 0x2

    shr-int/lit8 v8, v8, 0x2

    mul-int/lit8 v7, v7, 0x2

    mul-int/lit8 v6, v6, 0x3

    add-int/2addr v7, v6

    add-int/2addr v7, v3

    add-int/2addr v7, v1

    add-int/2addr v7, v0

    add-int/lit8 v7, v7, 0x4

    shr-int/lit8 v0, v7, 0x3

    invoke-static {v2, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, p4, p9

    invoke-static {v8, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    int-to-byte v1, v1

    aput-byte v1, p4, p10

    invoke-static {v0, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p4, p11

    goto :goto_5

    :cond_6
    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v1

    add-int/2addr v3, v2

    add-int/lit8 v3, v3, 0x2

    shr-int/lit8 v0, v3, 0x2

    invoke-static {v0, v5, v4}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v0

    int-to-byte v0, v0

    aput-byte v0, p4, p9

    :goto_5
    return-void
.end method

.method public deblockMBGeneric(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;[[I[[I)V
    .locals 28

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v0

    const/16 v1, 0x33

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p2, :cond_0

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v5

    invoke-virtual/range {p2 .. p2}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v7

    add-int/2addr v6, v7

    add-int/2addr v6, v3

    shr-int/2addr v6, v3

    invoke-static {v6, v4, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v6

    aget-object v8, p4, v4

    invoke-virtual {v5, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v10

    const/4 v11, 0x3

    invoke-virtual {v0, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v12

    const/4 v13, 0x0

    sget-object v14, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V:[[I

    sget-object v15, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V:[[I

    const/16 v16, 0x0

    move-object/from16 v7, p0

    move v9, v6

    invoke-direct/range {v7 .. v16}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorder([II[BI[BI[[I[[IZ)V

    aget-object v8, p4, v4

    invoke-virtual {v5, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v10

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v12

    sget-object v14, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V_CHR:[[I

    sget-object v15, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V_CHR:[[I

    invoke-direct/range {v7 .. v16}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    aget-object v8, p4, v4

    invoke-virtual {v5, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v10

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v12

    sget-object v14, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V_CHR:[[I

    sget-object v15, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V_CHR:[[I

    invoke-direct/range {v7 .. v16}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    :cond_0
    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x3

    if-ge v5, v6, :cond_1

    add-int/lit8 v6, v5, 0x1

    aget-object v18, p4, v6

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v19

    invoke-virtual {v0, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v20

    invoke-virtual {v0, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v22

    sget-object v24, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V:[[I

    sget-object v25, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V:[[I

    const/16 v26, 0x0

    move-object/from16 v17, p0

    move/from16 v21, v5

    move/from16 v23, v6

    invoke-direct/range {v17 .. v26}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorder([II[BI[BI[[I[[IZ)V

    aget-object v18, p4, v6

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v19

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v20

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v22

    sget-object v24, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V_CHR:[[I

    sget-object v25, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V_CHR:[[I

    invoke-direct/range {v17 .. v26}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    aget-object v18, p4, v6

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v19

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v20

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v22

    sget-object v24, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_V_CHR:[[I

    sget-object v25, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_V_CHR:[[I

    invoke-direct/range {v17 .. v26}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    move v5, v6

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getPixels()Lorg/jcodec/common/model/Picture;

    move-result-object v5

    invoke-virtual/range {p3 .. p3}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v8

    add-int/2addr v7, v8

    add-int/2addr v7, v3

    shr-int/2addr v7, v3

    invoke-static {v7, v4, v1}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    aget-object v9, p5, v4

    invoke-virtual {v5, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v11

    const/4 v12, 0x3

    invoke-virtual {v0, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v13

    const/4 v14, 0x0

    sget-object v15, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H:[[I

    sget-object v16, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H:[[I

    const/16 v17, 0x1

    move-object/from16 v8, p0

    move v10, v1

    invoke-direct/range {v8 .. v17}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorder([II[BI[BI[[I[[IZ)V

    aget-object v9, p5, v4

    invoke-virtual {v5, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v11

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v13

    sget-object v15, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H_CHR:[[I

    sget-object v16, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H_CHR:[[I

    invoke-direct/range {v8 .. v17}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    aget-object v9, p5, v4

    invoke-virtual {v5, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v11

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v13

    sget-object v15, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H_CHR:[[I

    sget-object v16, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H_CHR:[[I

    invoke-direct/range {v8 .. v17}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    :cond_2
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v6, :cond_3

    add-int/lit8 v5, v1, 0x1

    aget-object v19, p5, v5

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v20

    invoke-virtual {v0, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v21

    invoke-virtual {v0, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v23

    sget-object v25, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H:[[I

    sget-object v26, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H:[[I

    const/16 v27, 0x1

    move-object/from16 v18, p0

    move/from16 v22, v1

    move/from16 v24, v5

    invoke-direct/range {v18 .. v27}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorder([II[BI[BI[[I[[IZ)V

    aget-object v19, p5, v5

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v20

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v21

    invoke-virtual {v0, v3}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v23

    sget-object v25, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H_CHR:[[I

    sget-object v26, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H_CHR:[[I

    invoke-direct/range {v18 .. v27}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    aget-object v19, p5, v5

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/h264/encode/EncodedMB;->getQp()I

    move-result v20

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v21

    invoke-virtual {v0, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v23

    sget-object v25, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->P_POS_H_CHR:[[I

    sget-object v26, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->Q_POS_H_CHR:[[I

    invoke-direct/range {v18 .. v27}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockBorderChroma([II[BI[BI[[I[[IZ)V

    move v1, v5

    goto :goto_1

    :cond_3
    return-void
.end method

.method public deblockMBI(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;)V
    .locals 6

    sget-object v5, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->BS_I:[[I

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, v5

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockMBGeneric(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;[[I[[I)V

    return-void
.end method

.method public deblockMBP(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, [[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [[I

    sget-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_P_V:[[I

    sget-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_Q_V:[[I

    invoke-static {p1, p2, v6, v0, v1}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->calcStrengthForBlocks(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;[[I[[I[[I)V

    sget-object v0, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_P_H:[[I

    sget-object v1, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->LOOKUP_IDX_Q_H:[[I

    invoke-static {p1, p3, v7, v0, v1}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->calcStrengthForBlocks(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;[[I[[I[[I)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v7}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->deblockMBGeneric(Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;Lorg/jcodec/codecs/h264/encode/EncodedMB;[[I[[I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x4
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x4
    .end array-data
.end method

.method protected filterBs(III[B[BIIIIII)V
    .locals 13

    const/4 v12, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->_filterBs(III[B[BIIIIIIZ)V

    return-void
.end method

.method protected filterBs4(II[B[BIIIIIIII)V
    .locals 14

    const/4 v13, 0x0

    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->_filterBs4(II[B[BIIIIIIIIZ)V

    return-void
.end method

.method protected filterBs4Chr(II[B[BIIII)V
    .locals 14

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, 0x1

    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v0 .. v13}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->_filterBs4(II[B[BIIIIIIIIZ)V

    return-void
.end method

.method protected filterBsChr(III[B[BIIII)V
    .locals 13

    const/4 v6, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v0 .. v12}, Lorg/jcodec/codecs/h264/encode/MBDeblocker;->_filterBs(III[B[BIIIIIIZ)V

    return-void
.end method
