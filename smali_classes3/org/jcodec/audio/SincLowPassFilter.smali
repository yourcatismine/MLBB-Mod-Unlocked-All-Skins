.class public Lorg/jcodec/audio/SincLowPassFilter;
.super Lorg/jcodec/audio/ConvolutionFilter;
.source "SincLowPassFilter.java"


# instance fields
.field private cutoffFreq:D

.field private kernelSize:I


# direct methods
.method public constructor <init>(ID)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/audio/ConvolutionFilter;-><init>()V

    iput p1, p0, Lorg/jcodec/audio/SincLowPassFilter;->kernelSize:I

    iput-wide p2, p0, Lorg/jcodec/audio/SincLowPassFilter;->cutoffFreq:D

    return-void
.end method

.method public static createSincLowPassFilter(D)Lorg/jcodec/audio/SincLowPassFilter;
    .locals 2

    new-instance v0, Lorg/jcodec/audio/SincLowPassFilter;

    const/16 v1, 0x28

    invoke-direct {v0, v1, p0, p1}, Lorg/jcodec/audio/SincLowPassFilter;-><init>(ID)V

    return-object v0
.end method

.method public static createSincLowPassFilter2(II)Lorg/jcodec/audio/SincLowPassFilter;
    .locals 3

    new-instance v0, Lorg/jcodec/audio/SincLowPassFilter;

    int-to-double v1, p0

    int-to-double p0, p1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, p0

    const/16 p0, 0x28

    invoke-direct {v0, p0, v1, v2}, Lorg/jcodec/audio/SincLowPassFilter;-><init>(ID)V

    return-object v0
.end method


# virtual methods
.method protected buildKernel()[D
    .locals 12

    iget v0, p0, Lorg/jcodec/audio/SincLowPassFilter;->kernelSize:I

    new-array v0, v0, [D

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    iget v5, p0, Lorg/jcodec/audio/SincLowPassFilter;->kernelSize:I

    if-ge v4, v5, :cond_1

    div-int/lit8 v6, v5, 0x2

    sub-int v6, v4, v6

    const-wide v7, 0x401921fb54442d18L    # 6.283185307179586

    if-eqz v6, :cond_0

    iget-wide v9, p0, Lorg/jcodec/audio/SincLowPassFilter;->cutoffFreq:D

    mul-double v9, v9, v7

    div-int/lit8 v5, v5, 0x2

    sub-int v5, v4, v5

    int-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    iget v9, p0, Lorg/jcodec/audio/SincLowPassFilter;->kernelSize:I

    div-int/lit8 v10, v9, 0x2

    sub-int v10, v4, v10

    int-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v10

    int-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v7

    int-to-double v7, v9

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v10, v7

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    const-wide v9, 0x3fdd70a3d70a3d71L    # 0.46

    mul-double v7, v7, v9

    const-wide v9, 0x3fe147ae147ae148L    # 0.54

    sub-double/2addr v9, v7

    mul-double v5, v5, v9

    aput-wide v5, v0, v4

    goto :goto_1

    :cond_0
    iget-wide v5, p0, Lorg/jcodec/audio/SincLowPassFilter;->cutoffFreq:D

    mul-double v5, v5, v7

    aput-wide v5, v0, v4

    :goto_1
    aget-wide v5, v0, v4

    add-double/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_2
    iget v4, p0, Lorg/jcodec/audio/SincLowPassFilter;->kernelSize:I

    if-ge v3, v4, :cond_2

    aget-wide v4, v0, v3

    div-double/2addr v4, v1

    aput-wide v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-object v0
.end method
