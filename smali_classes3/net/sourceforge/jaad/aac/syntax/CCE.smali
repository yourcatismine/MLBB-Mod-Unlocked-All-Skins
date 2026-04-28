.class Lnet/sourceforge/jaad/aac/syntax/CCE;
.super Lnet/sourceforge/jaad/aac/syntax/Element;
.source "CCE.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;


# static fields
.field public static final AFTER_IMDCT:I = 0x2

.field public static final AFTER_TNS:I = 0x1

.field public static final BEFORE_TNS:I

.field private static final CCE_SCALE:[F


# instance fields
.field private final chSelect:[I

.field private final channelPair:[Z

.field private coupledCount:I

.field private couplingPoint:I

.field private final gain:[[F

.field private final ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

.field private final idSelect:[I

.field private iqData:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->CCE_SCALE:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f8b95c2
        0x3f9837f0
        0x3fb504f3
        0x40000000    # 2.0f
    .end array-data
.end method

.method constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/syntax/Element;-><init>()V

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-direct {v0, p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;-><init>(I)V

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    const/16 p1, 0x8

    new-array v0, p1, [Z

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->channelPair:[Z

    new-array v0, p1, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->idSelect:[I

    new-array p1, p1, [I

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->chSelect:[I

    const/4 p1, 0x2

    new-array p1, p1, [I

    fill-array-data p1, :array_0

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->gain:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x10
        0x78
    .end array-data
.end method


# virtual methods
.method applyDependentCoupling(I[F)V
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v1

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object v2

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v3

    invoke-virtual {v1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v4

    const/4 v5, 0x1

    new-array v5, v5, [[I

    const/4 v6, 0x0

    new-array v7, v6, [I

    aput-object v7, v5, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v7, v3, :cond_3

    invoke-virtual {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupLength(I)I

    move-result v11

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v4, :cond_2

    aget-object v13, v5, v7

    aget v13, v13, v12

    if-eqz v13, :cond_1

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->gain:[[F

    aget-object v13, v13, p1

    aget v13, v13, v10

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v11, :cond_1

    aget v15, v2, v12

    :goto_3
    add-int/lit8 v16, v12, 0x1

    aget v6, v2, v16

    if-ge v15, v6, :cond_0

    mul-int/lit16 v6, v14, 0x80

    add-int v16, v9, v6

    add-int v16, v16, v15

    aget v17, p2, v16

    move-object/from16 v18, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->iqData:[F

    add-int/2addr v6, v8

    add-int/2addr v6, v15

    aget v1, v1, v6

    mul-float v1, v1, v13

    add-float v17, v17, v1

    aput v17, p2, v16

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, v18

    const/4 v6, 0x0

    goto :goto_3

    :cond_0
    move-object/from16 v18, v1

    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    goto :goto_2

    :cond_1
    move-object/from16 v18, v1

    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, v18

    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    move-object/from16 v18, v1

    mul-int/lit16 v11, v11, 0x80

    add-int/2addr v9, v11

    add-int/2addr v8, v11

    add-int/lit8 v7, v7, 0x1

    const/4 v6, 0x0

    goto :goto_0

    :cond_3
    return-void
.end method

.method applyIndependentCoupling(I[F)V
    .locals 7

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->gain:[[F

    aget-object p1, v0, p1

    const/4 v0, 0x0

    aget p1, p1, v0

    float-to-double v1, p1

    :goto_0
    array-length p1, p2

    if-ge v0, p1, :cond_0

    aget p1, p2, v0

    float-to-double v3, p1

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->iqData:[F

    aget p1, p1, v0

    float-to-double v5, p1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v5

    double-to-float p1, v3

    aput p1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;Lnet/sourceforge/jaad/aac/DecoderConfig;)V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v2

    const/4 v3, 0x2

    mul-int/lit8 v2, v2, 0x2

    iput v2, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->couplingPoint:I

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v4

    iput v4, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->coupledCount:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    iget v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->coupledCount:I

    if-gt v5, v7, :cond_2

    add-int/lit8 v6, v6, 0x1

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->channelPair:[Z

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v8

    aput-boolean v8, v7, v5

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->idSelect:[I

    const/4 v8, 0x4

    invoke-interface {v1, v8}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v8

    aput v8, v7, v5

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->channelPair:[Z

    aget-boolean v7, v7, v5

    if-eqz v7, :cond_0

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->chSelect:[I

    invoke-interface {v1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v8

    aput v8, v7, v5

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->chSelect:[I

    aget v7, v7, v5

    if-ne v7, v2, :cond_1

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    iget-object v7, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->chSelect:[I

    aput v3, v7, v5

    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    iget v2, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->couplingPoint:I

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v5

    add-int/2addr v2, v5

    shr-int/lit8 v5, v2, 0x1

    or-int/2addr v2, v5

    iput v2, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->couplingPoint:I

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    sget-object v5, Lnet/sourceforge/jaad/aac/syntax/CCE;->CCE_SCALE:[F

    invoke-interface {v1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    aget v5, v5, v7

    float-to-double v7, v5

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    move-object/from16 v9, p2

    invoke-virtual {v5, v1, v4, v9}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZLnet/sourceforge/jaad/aac/DecoderConfig;)V

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-virtual {v5}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object v5

    invoke-virtual {v5}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getWindowGroupCount()I

    move-result v9

    invoke-virtual {v5}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v5

    const/4 v10, 0x1

    new-array v11, v10, [[I

    new-array v12, v4, [I

    aput-object v12, v11, v4

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v6, :cond_c

    if-lez v12, :cond_5

    iget v13, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->couplingPoint:I

    if-ne v13, v3, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v13

    :goto_3
    if-nez v13, :cond_4

    const/4 v14, 0x0

    goto :goto_4

    :cond_4
    invoke-static/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->decodeScaleFactor(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v14

    add-int/lit8 v14, v14, -0x3c

    :goto_4
    neg-int v15, v14

    move-object/from16 v16, v11

    int-to-double v10, v15

    invoke-static {v7, v8, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    double-to-float v10, v10

    goto :goto_5

    :cond_5
    move-object/from16 v16, v11

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v13, 0x1

    const/4 v14, 0x0

    :goto_5
    iget v11, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->couplingPoint:I

    if-ne v11, v3, :cond_7

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->gain:[[F

    aget-object v11, v11, v12

    aput v10, v11, v4

    :cond_6
    move/from16 v19, v2

    move/from16 p2, v5

    move v3, v6

    const/16 v17, 0x1

    goto/16 :goto_b

    :cond_7
    const/4 v11, 0x0

    const/4 v15, 0x0

    :goto_6
    if-ge v11, v9, :cond_6

    :goto_7
    if-ge v4, v5, :cond_b

    aget-object v17, v16, v11

    aget v17, v17, v4

    if-eqz v17, :cond_a

    if-nez v13, :cond_9

    invoke-static/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/huffman/Huffman;->decodeScaleFactor(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v17

    add-int/lit8 v17, v17, -0x3c

    if-eqz v17, :cond_9

    add-int v14, v14, v17

    if-nez v2, :cond_8

    and-int/lit8 v10, v14, 0x1

    mul-int/lit8 v10, v10, 0x2

    const/16 v17, 0x1

    rsub-int/lit8 v10, v10, 0x1

    shr-int/lit8 v18, v14, 0x1

    move/from16 v3, v18

    goto :goto_8

    :cond_8
    const/16 v17, 0x1

    move v3, v14

    const/4 v10, 0x1

    :goto_8
    neg-int v3, v3

    move/from16 v19, v2

    int-to-double v1, v3

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    move/from16 p2, v5

    move v3, v6

    int-to-double v5, v10

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v5

    double-to-float v1, v1

    move v10, v1

    goto :goto_9

    :cond_9
    move/from16 v19, v2

    move/from16 p2, v5

    move v3, v6

    const/16 v17, 0x1

    :goto_9
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/syntax/CCE;->gain:[[F

    aget-object v1, v1, v12

    aput v10, v1, v15

    goto :goto_a

    :cond_a
    move/from16 v19, v2

    move/from16 p2, v5

    move v3, v6

    const/16 v17, 0x1

    :goto_a
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p1

    move/from16 v5, p2

    move v6, v3

    move/from16 v2, v19

    const/4 v3, 0x2

    goto :goto_7

    :cond_b
    move/from16 v19, v2

    move/from16 p2, v5

    move v3, v6

    const/16 v17, 0x1

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p1

    const/4 v3, 0x2

    const/4 v4, 0x0

    goto :goto_6

    :goto_b
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p1

    move/from16 v5, p2

    move v6, v3

    move-object/from16 v11, v16

    move/from16 v2, v19

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2

    :cond_c
    return-void
.end method

.method getCHSelect(I)I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->chSelect:[I

    aget p1, v0, p1

    return p1
.end method

.method getCoupledCount()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->coupledCount:I

    return v0
.end method

.method getCouplingPoint()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->couplingPoint:I

    return v0
.end method

.method getIDSelect(I)I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->idSelect:[I

    aget p1, v0, p1

    return p1
.end method

.method isChannelPair(I)Z
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->channelPair:[Z

    aget-boolean p1, v0, p1

    return p1
.end method

.method process()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->ics:Lnet/sourceforge/jaad/aac/syntax/ICStream;

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInvQuantData()[F

    move-result-object v0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/CCE;->iqData:[F

    return-void
.end method
