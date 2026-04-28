.class public Lorg/jcodec/codecs/vpx/Macroblock;
.super Ljava/lang/Object;
.source "Macroblock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/vpx/Macroblock$Subblock;
    }
.end annotation


# instance fields
.field public final Rrow:I

.field public chromaMode:I

.field public final column:I

.field public debug:Z

.field public filterLevel:I

.field public lumaMode:I

.field public quants:Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;

.field public segment:I

.field public skipCoeff:I

.field skipFilter:Z

.field public final uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

.field public final vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

.field public final y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

.field public final ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;


# direct methods
.method public constructor <init>(II)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->segment:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->debug:Z

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const-class v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-instance v2, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    sget-object v3, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-direct {v2, p0, v0, v0, v3}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;-><init>(Lorg/jcodec/codecs/vpx/Macroblock;IILorg/jcodec/codecs/vpx/VP8Util$PLANE;)V

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const-class v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const-class v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iput-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iput p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    iput p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    const/4 p1, 0x0

    :goto_0
    const/4 p2, 0x4

    if-ge p1, p2, :cond_1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, p2, :cond_0

    iget-object v3, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v3, v3, p1

    new-instance v4, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    sget-object v5, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-direct {v4, p0, p1, v2, v5}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;-><init>(Lorg/jcodec/codecs/vpx/Macroblock;IILorg/jcodec/codecs/vpx/VP8Util$PLANE;)V

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_2
    if-ge p1, v1, :cond_3

    const/4 p2, 0x0

    :goto_3
    if-ge p2, v1, :cond_2

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v2, v2, p1

    new-instance v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    sget-object v4, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-direct {v3, p0, p1, p2, v4}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;-><init>(Lorg/jcodec/codecs/vpx/Macroblock;IILorg/jcodec/codecs/vpx/VP8Util$PLANE;)V

    aput-object v3, v2, p2

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v2, v2, p1

    new-instance v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    sget-object v4, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-direct {v3, p0, p1, p2, v4}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;-><init>(Lorg/jcodec/codecs/vpx/Macroblock;IILorg/jcodec/codecs/vpx/VP8Util$PLANE;)V

    aput-object v3, v2, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    return-void

    nop

    :array_0
    .array-data 4
        0x4
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x2
    .end array-data

    :array_2
    .array-data 4
        0x2
        0x2
    .end array-data
.end method

.method private decodeMacroBlockTokens(Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)V
    .locals 8

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    if-eqz p1, :cond_0

    const/4 v2, 0x1

    sget-object v3, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    const/4 v4, 0x0

    move-object v1, p0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/codecs/vpx/Macroblock;->decodePlaneTokens(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    :cond_0
    iget-boolean v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    const/4 v2, 0x4

    sget-object v3, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/codecs/vpx/Macroblock;->decodePlaneTokens(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)Z

    move-result p1

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    const/4 v1, 0x2

    sget-object v2, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    const/4 v3, 0x0

    move-object v0, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/Macroblock;->decodePlaneTokens(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)Z

    move-result v0

    or-int/2addr p1, v0

    iput-boolean p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    sget-object v2, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/vpx/Macroblock;->decodePlaneTokens(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)Z

    move-result p2

    or-int/2addr p1, p2

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    return-void
.end method

.method private decodePlaneTokens(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)Z
    .locals 15

    move-object v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v5, v1, :cond_5

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v1, :cond_4

    sget-object v8, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v8, v2}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    iget-object v8, v0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v8, v8, v5

    aget-object v8, v8, v7

    goto :goto_2

    :cond_0
    sget-object v8, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v8, v2}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    iget-object v8, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v8, v8, v5

    aget-object v8, v8, v7

    goto :goto_2

    :cond_1
    sget-object v8, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v8, v2}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v8, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v8, v8, v5

    aget-object v8, v8, v7

    goto :goto_2

    :cond_2
    sget-object v8, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    invoke-virtual {v8, v2}, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    iget-object v8, v0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    :goto_2
    invoke-virtual {v8, v2, v3}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getLeft(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v9

    invoke-virtual {v8, v2, v3}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->getAbove(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;[[Lorg/jcodec/codecs/vpx/Macroblock;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    move-result-object v10

    iget-boolean v9, v9, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->someValuePresent:Z

    iget-boolean v10, v10, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->someValuePresent:Z

    add-int v12, v9, v10

    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v2, v9}, Lorg/jcodec/codecs/vpx/VP8Util;->planeToType(Lorg/jcodec/codecs/vpx/VP8Util$PLANE;Ljava/lang/Boolean;)I

    move-result v13

    move-object v9, v8

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move/from16 v14, p3

    invoke-virtual/range {v9 .. v14}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->decodeSubBlock(Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[IIIZ)V

    iget-boolean v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->someValuePresent:Z

    or-int/2addr v6, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "unknown plane type "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    return v6
.end method

.method private predictLumaDC(Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 12

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    if-le v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    const/4 v4, 0x4

    if-nez v0, :cond_3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const/16 p1, 0x80

    goto :goto_7

    :cond_3
    :goto_2
    const/4 v5, 0x3

    if-eqz v0, :cond_5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_3
    if-ge v6, v4, :cond_6

    iget-object v8, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v8, v8, v5

    aget-object v8, v8, v6

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v4, :cond_4

    iget-object v10, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v11, v9, 0xc

    aget v10, v10, v11

    add-int/2addr v7, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_5
    const/4 v7, 0x0

    :cond_6
    if-eqz v3, :cond_8

    const/4 p1, 0x0

    :goto_5
    if-ge p1, v4, :cond_8

    iget-object v6, p2, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v6, v6, p1

    aget-object v6, v6, v5

    const/4 v8, 0x0

    :goto_6
    if-ge v8, v4, :cond_7

    iget-object v9, v6, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    mul-int/lit8 v10, v8, 0x4

    add-int/2addr v10, v5

    aget v9, v9, v10

    add-int/2addr v7, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_8
    if-eqz v0, :cond_9

    const/4 v5, 0x4

    :cond_9
    if-eqz v3, :cond_a

    add-int/lit8 v5, v5, 0x1

    :cond_a
    add-int/lit8 p1, v5, -0x1

    shl-int p1, v2, p1

    add-int/2addr v7, p1

    shr-int p1, v7, v5

    :goto_7
    const/16 p2, 0x10

    new-array v0, p2, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, p2, :cond_b

    aput p1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_b
    const/4 p1, 0x0

    :goto_9
    if-ge p1, v4, :cond_d

    const/4 p2, 0x0

    :goto_a
    if-ge p2, v4, :cond_c

    iget-object v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v2, v2, p1

    aget-object v2, v2, p2

    iput-object v0, v2, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    add-int/lit8 p2, p2, 0x1

    goto :goto_a

    :cond_c
    add-int/lit8 p1, p1, 0x1

    goto :goto_9

    :cond_d
    return-void
.end method

.method private predictLumaH(Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 11

    const/4 v0, 0x4

    new-array v1, v0, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    iget-object v4, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, v3

    const/4 v5, 0x3

    aget-object v4, v4, v5

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, v0, :cond_5

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_4

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, p1

    aget-object v4, v4, v3

    const/16 v5, 0x10

    new-array v5, v5, [I

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v0, :cond_3

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v0, :cond_2

    mul-int/lit8 v8, v6, 0x4

    add-int v9, v8, v7

    aget-object v10, v1, p1

    iget-object v10, v10, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v10, :cond_1

    aget-object v10, v1, p1

    iget-object v10, v10, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v8, v8, 0x3

    aget v8, v10, v8

    goto :goto_5

    :cond_1
    const/16 v8, 0x81

    :goto_5
    aput v8, v5, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    iput-object v5, v4, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private predictLumaTM(Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/Macroblock;I)V
    .locals 10

    const/4 v0, 0x4

    new-array v1, v0, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v2, v0, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v0, :cond_0

    iget-object v6, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v6, v5

    aget-object v5, v5, v4

    aput-object v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, v0, :cond_1

    iget-object v4, p2, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, p1

    aget-object v4, v4, v5

    aput-object v4, v2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_2
    if-ge p1, v0, :cond_6

    const/4 p2, 0x0

    :goto_3
    if-ge p2, v0, :cond_5

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v0, :cond_4

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, p1

    aget-object v5, v5, v4

    iget-object v5, v5, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-nez v5, :cond_2

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, p1

    aget-object v5, v5, v4

    const/16 v6, 0x10

    new-array v6, v6, [I

    iput-object v6, v5, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    :cond_2
    const/4 v5, 0x0

    :goto_5
    if-ge v5, v0, :cond_3

    aget-object v6, v2, p1

    iget-object v6, v6, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    mul-int/lit8 v7, p2, 0x4

    add-int/lit8 v8, v7, 0x3

    aget v6, v6, v8

    aget-object v8, v1, v4

    iget-object v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v9, v5, 0xc

    aget v8, v8, v9

    add-int/2addr v6, v8

    sub-int/2addr v6, p3

    iget-object v8, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v8, v8, p1

    aget-object v8, v8, v4

    iget-object v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/2addr v7, v5

    invoke-static {v6}, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->clip255(I)I

    move-result v6

    aput v6, v8, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method

.method private predictLumaV(Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 11

    const/4 v0, 0x4

    new-array v1, v0, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    iget-object v4, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v5, 0x3

    aget-object v4, v4, v5

    aget-object v4, v4, v3

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, v0, :cond_5

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_4

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, p1

    aget-object v4, v4, v3

    const/16 v5, 0x10

    new-array v5, v5, [I

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v0, :cond_3

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v0, :cond_2

    mul-int/lit8 v8, v6, 0x4

    add-int/2addr v8, v7

    aget-object v9, v1, v3

    iget-object v9, v9, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v9, :cond_1

    aget-object v9, v1, v3

    iget-object v9, v9, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v10, v7, 0xc

    aget v9, v9, v10

    goto :goto_5

    :cond_1
    const/16 v9, 0x7f

    :goto_5
    aput v9, v5, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_3
    iput-object v5, v4, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private predictY([[Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 7

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    add-int/lit8 v1, v0, -0x1

    aget-object v1, p1, v1

    iget v2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object v1, v1, v2

    aget-object v3, p1, v0

    add-int/lit8 v4, v2, -0x1

    aget-object v3, v3, v4

    iget v4, p0, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    if-eqz v4, :cond_3

    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v6, 0x2

    if-eq v4, v6, :cond_1

    const/4 v6, 0x3

    if-eq v4, v6, :cond_0

    sget-object p1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TODO predict_mb_y: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    goto :goto_0

    :cond_0
    sub-int/2addr v0, v5

    aget-object p1, p1, v0

    sub-int/2addr v2, v5

    aget-object p1, p1, v2

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p1, v6

    aget-object p1, p1, v6

    iget-object p1, p1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    const/16 v0, 0xf

    aget p1, p1, v0

    invoke-direct {p0, v1, v3, p1}, Lorg/jcodec/codecs/vpx/Macroblock;->predictLumaTM(Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/Macroblock;I)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v3}, Lorg/jcodec/codecs/vpx/Macroblock;->predictLumaH(Lorg/jcodec/codecs/vpx/Macroblock;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, v1}, Lorg/jcodec/codecs/vpx/Macroblock;->predictLumaV(Lorg/jcodec/codecs/vpx/Macroblock;)V

    goto :goto_0

    :cond_3
    invoke-direct {p0, v1, v3}, Lorg/jcodec/codecs/vpx/Macroblock;->predictLumaDC(Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/Macroblock;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public decodeMacroBlock([[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)V
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipCoeff:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-lez v0, :cond_1

    iget p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    if-eq p1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->skipFilter:Z

    goto :goto_1

    :cond_1
    iget v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    if-eq v0, v3, :cond_2

    invoke-direct {p0, v1, p1, p2, p3}, Lorg/jcodec/codecs/vpx/Macroblock;->decodeMacroBlockTokens(Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)V

    goto :goto_1

    :cond_2
    invoke-direct {p0, v2, p1, p2, p3}, Lorg/jcodec/codecs/vpx/Macroblock;->decodeMacroBlockTokens(Z[[Lorg/jcodec/codecs/vpx/Macroblock;Lorg/jcodec/codecs/vpx/VPXBooleanDecoder;[[[[I)V

    :goto_1
    return-void
.end method

.method public dequantMacroBlock([[Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 12

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/Macroblock;->quants:Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;

    iget v1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x4

    if-eq v1, v5, :cond_5

    iget v1, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->y2AC:I

    iget v6, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->y2DC:I

    const/16 v7, 0x10

    new-array v8, v7, [I

    iget-object v9, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    invoke-static {v9}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->access$000(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;)[I

    move-result-object v9

    aget v9, v9, v4

    mul-int v9, v9, v6

    aput v9, v8, v4

    const/4 v6, 0x1

    :goto_0
    if-ge v6, v7, :cond_0

    iget-object v9, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    invoke-static {v9}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->access$000(Lorg/jcodec/codecs/vpx/Macroblock$Subblock;)[I

    move-result-object v9

    aget v9, v9, v6

    mul-int v9, v9, v1

    aput v9, v8, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    invoke-static {v8}, Lorg/jcodec/codecs/vpx/VP8DCT;->decodeWHT([I)[I

    move-result-object v6

    iput-object v6, v1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->residue:[I

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v5, :cond_2

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_1

    iget-object v7, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v7, v7, v1

    aget-object v7, v7, v6

    iget v8, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->yDC:I

    iget v9, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->yAC:I

    iget-object v10, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    iget-object v10, v10, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->residue:[I

    mul-int/lit8 v11, v1, 0x4

    add-int/2addr v11, v6

    aget v10, v10, v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v8, v9, v10}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->dequantSubblock(IILjava/lang/Integer;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    invoke-direct {p0, p1}, Lorg/jcodec/codecs/vpx/Macroblock;->predictY([[Lorg/jcodec/codecs/vpx/Macroblock;)V

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/vpx/Macroblock;->predictUV([[Lorg/jcodec/codecs/vpx/Macroblock;)V

    const/4 p1, 0x0

    :goto_3
    if-ge p1, v3, :cond_4

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v3, :cond_3

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, p1

    aget-object v5, v5, v1

    iget v6, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaDC:I

    iget v7, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaAC:I

    invoke-virtual {v5, v6, v7, v2}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->dequantSubblock(IILjava/lang/Integer;)V

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, p1

    aget-object v5, v5, v1

    iget v6, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaDC:I

    iget v7, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaAC:I

    invoke-virtual {v5, v6, v7, v2}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->dequantSubblock(IILjava/lang/Integer;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lorg/jcodec/codecs/vpx/Macroblock;->reconstruct()V

    goto :goto_b

    :cond_5
    const/4 v1, 0x0

    :goto_5
    if-ge v1, v5, :cond_7

    const/4 v6, 0x0

    :goto_6
    if-ge v6, v5, :cond_6

    iget-object v7, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v7, v7, v1

    aget-object v7, v7, v6

    iget v8, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->yDC:I

    iget v9, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->yAC:I

    invoke-virtual {v7, v8, v9, v2}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->dequantSubblock(IILjava/lang/Integer;)V

    invoke-virtual {v7, p1}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->predict([[Lorg/jcodec/codecs/vpx/Macroblock;)V

    invoke-virtual {v7}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->reconstruct()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_7
    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/vpx/Macroblock;->predictUV([[Lorg/jcodec/codecs/vpx/Macroblock;)V

    const/4 p1, 0x0

    :goto_7
    if-ge p1, v3, :cond_9

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v3, :cond_8

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, p1

    aget-object v5, v5, v1

    iget v6, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaDC:I

    iget v7, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaAC:I

    invoke-virtual {v5, v6, v7, v2}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->dequantSubblock(IILjava/lang/Integer;)V

    invoke-virtual {v5}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->reconstruct()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_8
    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_9
    const/4 p1, 0x0

    :goto_9
    if-ge p1, v3, :cond_b

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v3, :cond_a

    iget-object v5, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, p1

    aget-object v5, v5, v1

    iget v6, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaDC:I

    iget v7, v0, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->chromaAC:I

    invoke-virtual {v5, v6, v7, v2}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->dequantSubblock(IILjava/lang/Integer;)V

    invoke-virtual {v5}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->reconstruct()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_a
    add-int/lit8 p1, p1, 0x1

    goto :goto_9

    :cond_b
    :goto_b
    return-void
.end method

.method public getBottomSubblock(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v0, 0x3

    aget-object p2, p2, v0

    aget-object p1, p2, p1

    return-object p1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p2, p2, v1

    aget-object p1, p2, p1

    return-object p1

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p2, v0, :cond_2

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p2, p2, v1

    aget-object p1, p2, p1

    return-object p1

    :cond_2
    sget-object p1, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p2, p1, :cond_3

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public getRightSubBlock(ILorg/jcodec/codecs/vpx/VP8Util$PLANE;)Lorg/jcodec/codecs/vpx/Macroblock$Subblock;
    .locals 2

    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y1:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p2, p1

    const/4 p2, 0x3

    aget-object p1, p1, p2

    return-object p1

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->U:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p2, p1

    aget-object p1, p1, v1

    return-object p1

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->V:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p2, v0, :cond_2

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object p1, p2, p1

    aget-object p1, p1, v1

    return-object p1

    :cond_2
    sget-object p1, Lorg/jcodec/codecs/vpx/VP8Util$PLANE;->Y2:Lorg/jcodec/codecs/vpx/VP8Util$PLANE;

    if-ne p2, p1, :cond_3

    iget-object p1, p0, Lorg/jcodec/codecs/vpx/Macroblock;->y2:Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public predictUV([[Lorg/jcodec/codecs/vpx/Macroblock;)V
    .locals 20

    move-object/from16 v0, p0

    iget v1, v0, Lorg/jcodec/codecs/vpx/Macroblock;->Rrow:I

    add-int/lit8 v2, v1, -0x1

    aget-object v2, p1, v2

    iget v3, v0, Lorg/jcodec/codecs/vpx/Macroblock;->column:I

    aget-object v2, v2, v3

    aget-object v4, p1, v1

    add-int/lit8 v5, v3, -0x1

    aget-object v4, v4, v5

    iget v5, v0, Lorg/jcodec/codecs/vpx/Macroblock;->chromaMode:I

    const/4 v6, 0x3

    const/16 v7, 0x10

    const/4 v8, 0x4

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v5, :cond_15

    if-eq v5, v11, :cond_e

    if-eq v5, v9, :cond_7

    if-eq v5, v6, :cond_0

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TODO predict_mb_uv: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lorg/jcodec/codecs/vpx/Macroblock;->lumaMode:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {v10}, Ljava/lang/System;->exit(I)V

    goto/16 :goto_20

    :cond_0
    sub-int/2addr v1, v11

    aget-object v1, p1, v1

    sub-int/2addr v3, v11

    aget-object v1, v1, v3

    iget-object v3, v1, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v3, v3, v11

    aget-object v3, v3, v11

    iget-object v3, v3, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    const/16 v5, 0xf

    aget v3, v3, v5

    iget-object v1, v1, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v1, v1, v11

    aget-object v1, v1, v11

    iget-object v1, v1, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget v1, v1, v5

    new-array v5, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v6, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v12, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v13, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v9, :cond_1

    iget-object v15, v2, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v11

    aget-object v15, v15, v14

    aput-object v15, v5, v14

    iget-object v15, v4, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v14

    aget-object v15, v15, v11

    aput-object v15, v6, v14

    iget-object v15, v2, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v11

    aget-object v15, v15, v14

    aput-object v15, v12, v14

    iget-object v15, v4, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v14

    aget-object v15, v15, v11

    aput-object v15, v13, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v9, :cond_26

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v8, :cond_6

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v9, :cond_5

    iget-object v14, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v14, v14, v2

    aget-object v14, v14, v11

    iget-object v14, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-nez v14, :cond_2

    iget-object v14, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v14, v14, v2

    aget-object v14, v14, v11

    new-array v15, v7, [I

    iput-object v15, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    :cond_2
    iget-object v14, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v14, v14, v2

    aget-object v14, v14, v11

    iget-object v14, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-nez v14, :cond_3

    iget-object v14, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v14, v14, v2

    aget-object v14, v14, v11

    new-array v15, v7, [I

    iput-object v15, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    :cond_3
    const/4 v14, 0x0

    :goto_4
    if-ge v14, v8, :cond_4

    aget-object v15, v6, v2

    iget-object v15, v15, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    mul-int/lit8 v16, v4, 0x4

    add-int/lit8 v17, v16, 0x3

    aget v15, v15, v17

    aget-object v10, v5, v11

    iget-object v10, v10, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v18, v14, 0xc

    aget v10, v10, v18

    add-int/2addr v15, v10

    sub-int/2addr v15, v3

    invoke-static {v15}, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->clip255(I)I

    move-result v10

    iget-object v15, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v2

    aget-object v15, v15, v11

    iget-object v15, v15, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int v16, v16, v14

    aput v10, v15, v16

    aget-object v10, v13, v2

    iget-object v10, v10, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget v10, v10, v17

    aget-object v15, v12, v11

    iget-object v15, v15, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget v15, v15, v18

    add-int/2addr v10, v15

    sub-int/2addr v10, v1

    invoke-static {v10}, Lorg/jcodec/codecs/vpx/VP8Util$QuantizationParams;->clip255(I)I

    move-result v10

    iget-object v15, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v2

    aget-object v15, v15, v11

    iget-object v15, v15, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aput v10, v15, v16

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x0

    goto :goto_4

    :cond_4
    add-int/lit8 v11, v11, 0x1

    const/4 v10, 0x0

    goto :goto_3

    :cond_5
    add-int/lit8 v4, v4, 0x1

    const/4 v10, 0x0

    goto :goto_2

    :cond_6
    add-int/lit8 v2, v2, 0x1

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_7
    new-array v1, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v2, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v9, :cond_8

    iget-object v5, v4, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v3

    aget-object v5, v5, v11

    aput-object v5, v1, v3

    iget-object v5, v4, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v3

    aget-object v5, v5, v11

    aput-object v5, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    :goto_6
    if-ge v3, v9, :cond_26

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v9, :cond_d

    iget-object v5, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v3

    aget-object v5, v5, v4

    iget-object v6, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v6, v6, v3

    aget-object v6, v6, v4

    new-array v10, v7, [I

    new-array v11, v7, [I

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v8, :cond_c

    const/4 v13, 0x0

    :goto_9
    if-ge v13, v8, :cond_b

    mul-int/lit8 v14, v12, 0x4

    add-int v15, v14, v13

    aget-object v8, v1, v3

    iget-object v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    const/16 v17, 0x81

    if-eqz v8, :cond_9

    aget-object v8, v1, v3

    iget-object v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v18, v14, 0x3

    aget v8, v8, v18

    goto :goto_a

    :cond_9
    const/16 v8, 0x81

    :goto_a
    aput v8, v10, v15

    aget-object v8, v2, v3

    iget-object v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v8, :cond_a

    aget-object v8, v2, v3

    iget-object v8, v8, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v14, v14, 0x3

    aget v17, v8, v14

    :cond_a
    aput v17, v11, v15

    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x4

    goto :goto_9

    :cond_b
    add-int/lit8 v12, v12, 0x1

    const/4 v8, 0x4

    goto :goto_8

    :cond_c
    iput-object v10, v5, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    iput-object v11, v6, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    add-int/lit8 v4, v4, 0x1

    const/4 v8, 0x4

    goto :goto_7

    :cond_d
    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x4

    goto :goto_6

    :cond_e
    new-array v1, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    new-array v3, v9, [Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    const/4 v4, 0x0

    :goto_b
    if-ge v4, v9, :cond_f

    iget-object v5, v2, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v11

    aget-object v5, v5, v4

    aput-object v5, v1, v4

    iget-object v5, v2, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v11

    aget-object v5, v5, v4

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_f
    const/4 v2, 0x0

    :goto_c
    if-ge v2, v9, :cond_26

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v9, :cond_14

    iget-object v5, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v2

    aget-object v5, v5, v4

    iget-object v6, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v6, v6, v2

    aget-object v6, v6, v4

    new-array v8, v7, [I

    new-array v10, v7, [I

    const/4 v11, 0x0

    :goto_e
    const/4 v12, 0x4

    if-ge v11, v12, :cond_13

    const/4 v13, 0x0

    :goto_f
    if-ge v13, v12, :cond_12

    mul-int/lit8 v12, v11, 0x4

    add-int/2addr v12, v13

    aget-object v14, v1, v4

    iget-object v14, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    const/16 v15, 0x7f

    if-eqz v14, :cond_10

    aget-object v14, v1, v4

    iget-object v14, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v17, v13, 0xc

    aget v14, v14, v17

    goto :goto_10

    :cond_10
    const/16 v14, 0x7f

    :goto_10
    aput v14, v8, v12

    aget-object v14, v3, v4

    iget-object v14, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    if-eqz v14, :cond_11

    aget-object v14, v3, v4

    iget-object v14, v14, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v15, v13, 0xc

    aget v15, v14, v15

    :cond_11
    aput v15, v10, v12

    add-int/lit8 v13, v13, 0x1

    const/4 v12, 0x4

    goto :goto_f

    :cond_12
    add-int/lit8 v11, v11, 0x1

    goto :goto_e

    :cond_13
    iput-object v8, v5, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    iput-object v10, v6, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_15
    if-le v3, v11, :cond_16

    const/4 v3, 0x1

    goto :goto_11

    :cond_16
    const/4 v3, 0x0

    :goto_11
    if-le v1, v11, :cond_17

    const/4 v1, 0x1

    goto :goto_12

    :cond_17
    const/4 v1, 0x0

    :goto_12
    if-nez v1, :cond_19

    if-eqz v3, :cond_18

    goto :goto_13

    :cond_18
    const/16 v1, 0x80

    const/16 v2, 0x80

    goto/16 :goto_19

    :cond_19
    :goto_13
    if-eqz v1, :cond_1b

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    :goto_14
    if-ge v5, v9, :cond_1c

    iget-object v12, v2, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v11

    aget-object v12, v12, v5

    iget-object v13, v2, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v13, v13, v11

    aget-object v13, v13, v5

    const/4 v14, 0x0

    :goto_15
    const/4 v15, 0x4

    if-ge v14, v15, :cond_1a

    iget-object v15, v12, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    add-int/lit8 v17, v14, 0xc

    aget v15, v15, v17

    add-int/2addr v8, v15

    iget-object v15, v13, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget v15, v15, v17

    add-int/2addr v10, v15

    add-int/lit8 v14, v14, 0x1

    goto :goto_15

    :cond_1a
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_1b
    const/4 v8, 0x0

    const/4 v10, 0x0

    :cond_1c
    if-eqz v3, :cond_1e

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v9, :cond_1e

    iget-object v5, v4, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v2

    aget-object v5, v5, v11

    iget-object v12, v4, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v12, v12, v2

    aget-object v12, v12, v11

    const/4 v13, 0x0

    :goto_17
    const/4 v14, 0x4

    if-ge v13, v14, :cond_1d

    iget-object v14, v5, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    mul-int/lit8 v15, v13, 0x4

    add-int/2addr v15, v6

    aget v14, v14, v15

    add-int/2addr v8, v14

    iget-object v14, v12, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget v14, v14, v15

    add-int/2addr v10, v14

    add-int/lit8 v13, v13, 0x1

    goto :goto_17

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_1e
    if-eqz v1, :cond_1f

    goto :goto_18

    :cond_1f
    const/4 v6, 0x2

    :goto_18
    if-eqz v3, :cond_20

    add-int/lit8 v6, v6, 0x1

    :cond_20
    add-int/lit8 v1, v6, -0x1

    shl-int v1, v11, v1

    add-int/2addr v8, v1

    shr-int v2, v8, v6

    add-int/2addr v10, v1

    shr-int v1, v10, v6

    move/from16 v19, v2

    move v2, v1

    move/from16 v1, v19

    :goto_19
    new-array v3, v7, [I

    const/4 v4, 0x0

    :goto_1a
    const/4 v5, 0x4

    if-ge v4, v5, :cond_22

    const/4 v6, 0x0

    :goto_1b
    if-ge v6, v5, :cond_21

    mul-int/lit8 v5, v4, 0x4

    add-int/2addr v5, v6

    aput v1, v3, v5

    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x4

    goto :goto_1b

    :cond_21
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_22
    new-array v1, v7, [I

    const/4 v4, 0x0

    const/4 v5, 0x4

    :goto_1c
    if-ge v4, v5, :cond_24

    const/4 v6, 0x0

    :goto_1d
    if-ge v6, v5, :cond_23

    mul-int/lit8 v7, v4, 0x4

    add-int/2addr v7, v6

    aput v2, v1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1d

    :cond_23
    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_24
    const/4 v2, 0x0

    :goto_1e
    if-ge v2, v9, :cond_26

    const/4 v4, 0x0

    :goto_1f
    if-ge v4, v9, :cond_25

    iget-object v5, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v5, v5, v2

    aget-object v5, v5, v4

    iget-object v6, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v6, v6, v2

    aget-object v6, v6, v4

    iput-object v3, v5, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    iput-object v1, v6, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->_predict:[I

    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_26
    :goto_20
    return-void
.end method

.method public put(IILorg/jcodec/common/model/Picture;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v1, v6}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v7

    invoke-virtual {v1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v8

    invoke-virtual {v1, v4}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v1

    const/4 v4, 0x0

    :goto_0
    const/4 v9, 0x4

    if-ge v4, v9, :cond_5

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_4

    const/4 v11, 0x0

    :goto_2
    if-ge v11, v9, :cond_3

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v9, :cond_2

    shl-int/lit8 v13, p1, 0x4

    shl-int/lit8 v14, v4, 0x2

    add-int/2addr v13, v14

    add-int/2addr v13, v11

    shl-int/lit8 v14, p2, 0x4

    shl-int/lit8 v15, v10, 0x2

    add-int/2addr v14, v15

    add-int/2addr v14, v12

    if-ge v14, v8, :cond_1

    array-length v15, v3

    div-int/2addr v15, v8

    if-lt v13, v15, :cond_0

    goto :goto_4

    :cond_0
    iget-object v15, v0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v4

    aget-object v15, v15, v10

    iget-object v15, v15, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    mul-int/lit8 v16, v11, 0x4

    add-int v16, v16, v12

    aget v15, v15, v16

    mul-int v13, v13, v8

    add-int/2addr v13, v14

    add-int/lit8 v15, v15, -0x80

    int-to-byte v14, v15

    aput-byte v14, v3, v13

    :cond_1
    :goto_4
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_5
    if-ge v3, v6, :cond_b

    const/4 v4, 0x0

    :goto_6
    if-ge v4, v6, :cond_a

    const/4 v8, 0x0

    :goto_7
    if-ge v8, v9, :cond_9

    const/4 v10, 0x0

    :goto_8
    if-ge v10, v9, :cond_8

    shl-int/lit8 v11, p1, 0x3

    shl-int/lit8 v12, v3, 0x2

    add-int/2addr v11, v12

    add-int/2addr v11, v8

    shl-int/lit8 v12, p2, 0x3

    shl-int/lit8 v13, v4, 0x2

    add-int/2addr v12, v13

    add-int/2addr v12, v10

    if-ge v12, v1, :cond_7

    array-length v13, v5

    div-int/2addr v13, v1

    if-lt v11, v13, :cond_6

    goto :goto_9

    :cond_6
    iget-object v13, v0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v13, v13, v3

    aget-object v13, v13, v4

    iget-object v13, v13, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    mul-int/lit8 v14, v8, 0x4

    add-int/2addr v14, v10

    aget v13, v13, v14

    iget-object v15, v0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v15, v15, v3

    aget-object v15, v15, v4

    iget-object v15, v15, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->val:[I

    aget v14, v15, v14

    mul-int v11, v11, v1

    add-int/2addr v11, v12

    add-int/lit8 v13, v13, -0x80

    int-to-byte v12, v13

    aput-byte v12, v5, v11

    add-int/lit8 v14, v14, -0x80

    int-to-byte v12, v14

    aput-byte v12, v7, v11

    :cond_7
    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_8

    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_b
    return-void
.end method

.method public reconstruct()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_0

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/Macroblock;->ySubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->reconstruct()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x2

    if-ge v1, v2, :cond_3

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v2, :cond_2

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/Macroblock;->uSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->reconstruct()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_4
    if-ge v1, v2, :cond_5

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v2, :cond_4

    iget-object v4, p0, Lorg/jcodec/codecs/vpx/Macroblock;->vSubblocks:[[Lorg/jcodec/codecs/vpx/Macroblock$Subblock;

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lorg/jcodec/codecs/vpx/Macroblock$Subblock;->reconstruct()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5
    return-void
.end method
