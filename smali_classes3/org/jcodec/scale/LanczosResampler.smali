.class public Lorg/jcodec/scale/LanczosResampler;
.super Lorg/jcodec/scale/BaseResampler;
.source "LanczosResampler.java"


# instance fields
.field private nTaps:I

.field private precision:I

.field private scaleFactorX:D

.field private scaleFactorY:D

.field private tapsXs:[[S

.field private tapsYs:[[S


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V
    .locals 4

    invoke-direct {p0, p1, p2}, Lorg/jcodec/scale/BaseResampler;-><init>(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V

    const/4 v0, 0x6

    iput v0, p0, Lorg/jcodec/scale/LanczosResampler;->nTaps:I

    const/16 v0, 0x100

    iput v0, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    invoke-virtual {p2}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/scale/LanczosResampler;->scaleFactorX:D

    invoke-virtual {p2}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p2

    int-to-double v0, p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    int-to-double p1, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    iput-wide v0, p0, Lorg/jcodec/scale/LanczosResampler;->scaleFactorY:D

    iget p1, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    iget p2, p0, Lorg/jcodec/scale/LanczosResampler;->nTaps:I

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    aput p2, v1, v2

    const/4 p2, 0x0

    aput p1, v1, p2

    sget-object p1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[S

    iput-object p1, p0, Lorg/jcodec/scale/LanczosResampler;->tapsXs:[[S

    iget p1, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    iget v1, p0, Lorg/jcodec/scale/LanczosResampler;->nTaps:I

    new-array v0, v0, [I

    aput v1, v0, v2

    aput p1, v0, p2

    sget-object p1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[S

    iput-object p1, p0, Lorg/jcodec/scale/LanczosResampler;->tapsYs:[[S

    iget p1, p0, Lorg/jcodec/scale/LanczosResampler;->nTaps:I

    iget p2, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    iget-wide v0, p0, Lorg/jcodec/scale/LanczosResampler;->scaleFactorX:D

    iget-object v2, p0, Lorg/jcodec/scale/LanczosResampler;->tapsXs:[[S

    invoke-static {p1, p2, v0, v1, v2}, Lorg/jcodec/scale/LanczosResampler;->buildTaps(IID[[S)V

    iget p1, p0, Lorg/jcodec/scale/LanczosResampler;->nTaps:I

    iget p2, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    iget-wide v0, p0, Lorg/jcodec/scale/LanczosResampler;->scaleFactorY:D

    iget-object v2, p0, Lorg/jcodec/scale/LanczosResampler;->tapsYs:[[S

    invoke-static {p1, p2, v0, v1, v2}, Lorg/jcodec/scale/LanczosResampler;->buildTaps(IID[[S)V

    return-void
.end method

.method private static buildTaps(IID[[S)V
    .locals 15

    move v0, p0

    move/from16 v1, p1

    new-array v2, v0, [D

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    int-to-double v5, v4

    int-to-double v7, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    neg-int v7, v0

    div-int/lit8 v7, v7, 0x2

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x0

    :goto_1
    div-int/lit8 v9, v0, 0x2

    add-int/lit8 v9, v9, 0x1

    if-ge v7, v9, :cond_0

    neg-double v9, v5

    int-to-double v11, v7

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v9, v11

    mul-double v11, p2, v9

    const-wide v13, 0x400921fb54442d18L    # Math.PI

    mul-double v11, v11, v13

    invoke-static {v11, v12}, Lorg/jcodec/scale/LanczosResampler;->sinc(D)D

    move-result-wide v11

    mul-double v11, v11, p2

    mul-double v9, v9, v13

    add-int/lit8 v13, v0, -0x1

    int-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v9, v13

    const-wide v13, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double/2addr v9, v13

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double v11, v11, v9

    aput-wide v11, v2, v8

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x7

    aget-object v6, p4, v4

    invoke-static {v2, v5, v6}, Lorg/jcodec/scale/LanczosResampler;->normalizeAndGenerateFixedPrecision([DI[S)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static sinc(D)D
    .locals 3

    const-wide/16 v0, 0x0

    cmpl-double v2, p0, v0

    if-nez v2, :cond_0

    const-wide/high16 p0, 0x3ff0000000000000L    # 1.0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    div-double p0, v0, p0

    :goto_0
    return-wide p0
.end method


# virtual methods
.method protected getTapsX(I)[S
    .locals 5

    iget v0, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    mul-int p1, p1, v0

    int-to-float p1, p1

    float-to-double v1, p1

    iget-wide v3, p0, Lorg/jcodec/scale/LanczosResampler;->scaleFactorX:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    double-to-int p1, v1

    rem-int/2addr p1, v0

    iget-object v0, p0, Lorg/jcodec/scale/LanczosResampler;->tapsXs:[[S

    aget-object p1, v0, p1

    return-object p1
.end method

.method protected getTapsY(I)[S
    .locals 5

    iget v0, p0, Lorg/jcodec/scale/LanczosResampler;->precision:I

    mul-int p1, p1, v0

    int-to-float p1, p1

    float-to-double v1, p1

    iget-wide v3, p0, Lorg/jcodec/scale/LanczosResampler;->scaleFactorY:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    double-to-int p1, v1

    rem-int/2addr p1, v0

    iget-object v0, p0, Lorg/jcodec/scale/LanczosResampler;->tapsYs:[[S

    aget-object p1, v0, p1

    return-object p1
.end method

.method protected nTaps()I
    .locals 1

    iget v0, p0, Lorg/jcodec/scale/LanczosResampler;->nTaps:I

    return v0
.end method
