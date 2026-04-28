.class public abstract Lorg/jcodec/scale/BaseResampler;
.super Ljava/lang/Object;
.source "BaseResampler.java"


# instance fields
.field private fromSize:Lorg/jcodec/common/model/Size;

.field private scaleFactorX:D

.field private scaleFactorY:D

.field private tempBuffers:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[I>;"
        }
    .end annotation
.end field

.field private toSize:Lorg/jcodec/common/model/Size;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lorg/jcodec/scale/BaseResampler;->tempBuffers:Ljava/lang/ThreadLocal;

    iput-object p2, p0, Lorg/jcodec/scale/BaseResampler;->toSize:Lorg/jcodec/common/model/Size;

    iput-object p1, p0, Lorg/jcodec/scale/BaseResampler;->fromSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p2}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/scale/BaseResampler;->scaleFactorX:D

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    int-to-double v0, p1

    invoke-virtual {p2}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    int-to-double p1, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    iput-wide v0, p0, Lorg/jcodec/scale/BaseResampler;->scaleFactorY:D

    return-void
.end method

.method public static normalizeAndGenerateFixedPrecision([DI[S)V
    .locals 17

    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    array-length v5, v0

    if-ge v4, v5, :cond_0

    aget-wide v5, v0, v4

    add-double/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x1

    shl-int v5, v4, p1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    array-length v8, v0

    if-ge v6, v8, :cond_1

    aget-wide v8, v0, v6

    int-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v10

    div-double/2addr v8, v1

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v8, v10

    double-to-int v10, v8

    int-to-double v11, v10

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v8, v11

    aput-wide v8, v0, v6

    sub-int/2addr v10, v5

    int-to-short v8, v10

    aput-short v8, p2, v6

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    const-wide/16 v1, 0x0

    move-wide v8, v1

    :goto_2
    if-ge v7, v5, :cond_5

    const/4 v6, -0x1

    const/4 v10, 0x0

    const/4 v11, -0x1

    :goto_3
    array-length v12, v0

    if-ge v10, v12, :cond_4

    shl-int v12, v4, v10

    int-to-long v12, v12

    and-long/2addr v12, v8

    cmp-long v14, v12, v1

    if-nez v14, :cond_3

    if-eq v11, v6, :cond_2

    aget-wide v12, v0, v10

    aget-wide v14, v0, v11

    cmpl-double v16, v12, v14

    if-lez v16, :cond_3

    :cond_2
    move v11, v10

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_4
    aget-short v6, p2, v11

    add-int/2addr v6, v4

    int-to-short v6, v6

    aput-short v6, p2, v11

    add-int/lit8 v7, v7, 0x1

    shl-int v6, v4, v11

    int-to-long v10, v6

    or-long/2addr v8, v10

    goto :goto_2

    :cond_5
    :goto_4
    array-length v5, v0

    if-ge v3, v5, :cond_7

    aget-wide v5, v0, v3

    aget-short v7, p2, v3

    int-to-double v10, v7

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v10

    aput-wide v5, v0, v3

    shl-int v7, v4, v3

    int-to-long v10, v7

    and-long/2addr v10, v8

    cmp-long v7, v10, v1

    if-eqz v7, :cond_6

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v5, v10

    aput-wide v5, v0, v3

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_7
    return-void
.end method


# virtual methods
.method getPel(Lorg/jcodec/common/model/Picture;III)B
    .locals 2

    const/4 v0, 0x0

    if-gez p3, :cond_0

    const/4 p3, 0x0

    :cond_0
    if-gez p4, :cond_1

    const/4 p4, 0x0

    :cond_1
    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v0

    add-int/lit8 v1, v0, -0x1

    if-le p3, v1, :cond_2

    move p3, v1

    :cond_2
    invoke-virtual {p1, p2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le p4, v1, :cond_3

    move p4, v1

    :cond_3
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getData()[[B

    move-result-object p1

    aget-object p1, p1, p2

    mul-int p4, p4, v0

    add-int/2addr p3, p4

    aget-byte p1, p1, p3

    return p1
.end method

.method protected abstract getTapsX(I)[S
.end method

.method protected abstract getTapsY(I)[S
.end method

.method protected abstract nTaps()I
.end method

.method public resample(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)V
    .locals 11

    iget-object v0, p0, Lorg/jcodec/scale/BaseResampler;->tempBuffers:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/scale/BaseResampler;->toSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v0}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/scale/BaseResampler;->fromSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lorg/jcodec/scale/BaseResampler;->nTaps()I

    move-result v2

    add-int/2addr v1, v2

    mul-int v0, v0, v1

    new-array v0, v0, [I

    iget-object v1, p0, Lorg/jcodec/scale/BaseResampler;->tempBuffers:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getColor()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v3

    iget v3, v3, Lorg/jcodec/common/model/ColorSpace;->nComp:I

    if-ge v2, v3, :cond_7

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p1, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v4

    invoke-virtual {p0}, Lorg/jcodec/scale/BaseResampler;->nTaps()I

    move-result v5

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_3

    const/4 v4, 0x0

    :goto_2
    invoke-virtual {p2, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    if-ge v4, v5, :cond_2

    invoke-virtual {p0, v4}, Lorg/jcodec/scale/BaseResampler;->getTapsX(I)[S

    move-result-object v5

    iget-wide v6, p0, Lorg/jcodec/scale/BaseResampler;->scaleFactorX:D

    int-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v8

    double-to-int v6, v6

    invoke-virtual {p0}, Lorg/jcodec/scale/BaseResampler;->nTaps()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_3
    invoke-virtual {p0}, Lorg/jcodec/scale/BaseResampler;->nTaps()I

    move-result v9

    if-ge v7, v9, :cond_1

    add-int v9, v6, v7

    invoke-virtual {p0}, Lorg/jcodec/scale/BaseResampler;->nTaps()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    sub-int v10, v3, v10

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {p0, p1, v2, v9, v10}, Lorg/jcodec/scale/BaseResampler;->getPel(Lorg/jcodec/common/model/Picture;III)B

    move-result v9

    add-int/lit16 v9, v9, 0x80

    aget-short v10, v5, v7

    mul-int v9, v9, v10

    add-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_1
    iget-object v5, p0, Lorg/jcodec/scale/BaseResampler;->toSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v5}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v5

    mul-int v5, v5, v3

    add-int/2addr v5, v4

    aput v8, v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_4
    invoke-virtual {p2, v2}, Lorg/jcodec/common/model/Picture;->getPlaneHeight(I)I

    move-result v4

    if-ge v3, v4, :cond_6

    const/4 v4, 0x0

    :goto_5
    invoke-virtual {p2, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v5

    if-ge v4, v5, :cond_5

    invoke-virtual {p0, v3}, Lorg/jcodec/scale/BaseResampler;->getTapsY(I)[S

    move-result-object v5

    iget-wide v6, p0, Lorg/jcodec/scale/BaseResampler;->scaleFactorY:D

    int-to-double v8, v3

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v8

    double-to-int v6, v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_6
    invoke-virtual {p0}, Lorg/jcodec/scale/BaseResampler;->nTaps()I

    move-result v9

    if-ge v7, v9, :cond_4

    add-int v9, v6, v7

    iget-object v10, p0, Lorg/jcodec/scale/BaseResampler;->toSize:Lorg/jcodec/common/model/Size;

    invoke-virtual {v10}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v10

    mul-int v9, v9, v10

    add-int/2addr v9, v4

    aget v9, v0, v9

    aget-short v10, v5, v7

    mul-int v9, v9, v10

    add-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    :cond_4
    invoke-virtual {p2, v2}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v5

    invoke-virtual {p2, v2}, Lorg/jcodec/common/model/Picture;->getPlaneWidth(I)I

    move-result v6

    mul-int v6, v6, v3

    add-int/2addr v6, v4

    add-int/lit16 v8, v8, 0x2000

    shr-int/lit8 v7, v8, 0xe

    const/16 v8, 0xff

    invoke-static {v7, v1, v8}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v7

    add-int/lit8 v7, v7, -0x80

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method
