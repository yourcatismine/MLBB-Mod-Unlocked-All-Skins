.class public Lorg/jcodec/scale/BicubicResampler;
.super Lorg/jcodec/scale/BaseResampler;
.source "BicubicResampler.java"


# static fields
.field private static alpha:D = 0.6


# instance fields
.field private horizontalTaps:[[S

.field private verticalTaps:[[S


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lorg/jcodec/scale/BaseResampler;-><init>(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/Size;)V

    invoke-virtual {p2}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Lorg/jcodec/scale/BicubicResampler;->buildFilterTaps(II)[[S

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/scale/BicubicResampler;->horizontalTaps:[[S

    invoke-virtual {p2}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p2

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    invoke-static {p2, p1}, Lorg/jcodec/scale/BicubicResampler;->buildFilterTaps(II)[[S

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/scale/BicubicResampler;->verticalTaps:[[S

    return-void
.end method

.method private static buildFilterTaps(II)[[S
    .locals 27

    move/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x4

    new-array v3, v2, [D

    const/4 v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x1

    aput v2, v4, v5

    const/4 v2, 0x0

    aput v0, v4, v2

    sget-object v5, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[S

    int-to-double v5, v1

    int-to-double v7, v0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double v9, v5, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v5

    const-wide/16 v11, 0x0

    :goto_0
    if-ge v2, v0, :cond_5

    double-to-int v13, v11

    int-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v13, v11, v13

    const/4 v15, -0x1

    :goto_1
    const/4 v5, 0x3

    if-ge v15, v5, :cond_4

    int-to-double v5, v15

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v13

    if-ge v0, v1, :cond_0

    mul-double v5, v5, v7

    :cond_0
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v16

    mul-double v18, v16, v16

    mul-double v20, v18, v16

    const-wide/high16 v22, -0x4010000000000000L    # -1.0

    const-wide/high16 v24, 0x4000000000000000L    # 2.0

    cmpl-double v26, v5, v22

    if-ltz v26, :cond_1

    const-wide/high16 v22, 0x3ff0000000000000L    # 1.0

    cmpg-double v26, v5, v22

    if-gtz v26, :cond_1

    add-int/lit8 v5, v15, 0x1

    sget-wide v16, Lorg/jcodec/scale/BicubicResampler;->alpha:D

    sub-double v24, v24, v16

    mul-double v24, v24, v20

    const-wide/high16 v20, -0x3ff8000000000000L    # -3.0

    add-double v16, v16, v20

    mul-double v16, v16, v18

    add-double v24, v24, v16

    add-double v24, v24, v22

    aput-wide v24, v3, v5

    move-wide/from16 v22, v7

    :goto_2
    const-wide/16 v5, 0x0

    goto :goto_4

    :cond_1
    const-wide/high16 v22, -0x4000000000000000L    # -2.0

    cmpg-double v26, v5, v22

    if-ltz v26, :cond_3

    cmpl-double v22, v5, v24

    if-lez v22, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v15, 0x1

    sget-wide v0, Lorg/jcodec/scale/BicubicResampler;->alpha:D

    move-wide/from16 v22, v7

    neg-double v6, v0

    mul-double v6, v6, v20

    const-wide/high16 v20, 0x4014000000000000L    # 5.0

    mul-double v20, v20, v0

    mul-double v20, v20, v18

    add-double v6, v6, v20

    const-wide/high16 v18, 0x4020000000000000L    # 8.0

    mul-double v18, v18, v0

    mul-double v18, v18, v16

    sub-double v6, v6, v18

    const-wide/high16 v16, 0x4010000000000000L    # 4.0

    mul-double v0, v0, v16

    add-double/2addr v6, v0

    aput-wide v6, v3, v5

    goto :goto_2

    :cond_3
    :goto_3
    move-wide/from16 v22, v7

    add-int/lit8 v0, v15, 0x1

    const-wide/16 v5, 0x0

    aput-wide v5, v3, v0

    :goto_4
    add-int/lit8 v15, v15, 0x1

    move/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v7, v22

    goto :goto_1

    :cond_4
    move-wide/from16 v22, v7

    const-wide/16 v5, 0x0

    const/4 v0, 0x7

    aget-object v1, v4, v2

    invoke-static {v3, v0, v1}, Lorg/jcodec/scale/BicubicResampler;->normalizeAndGenerateFixedPrecision([DI[S)V

    add-double/2addr v11, v9

    add-int/lit8 v2, v2, 0x1

    move/from16 v0, p0

    move/from16 v1, p1

    goto/16 :goto_0

    :cond_5
    return-object v4
.end method


# virtual methods
.method protected getTapsX(I)[S
    .locals 1

    iget-object v0, p0, Lorg/jcodec/scale/BicubicResampler;->horizontalTaps:[[S

    aget-object p1, v0, p1

    return-object p1
.end method

.method protected getTapsY(I)[S
    .locals 1

    iget-object v0, p0, Lorg/jcodec/scale/BicubicResampler;->verticalTaps:[[S

    aget-object p1, v0, p1

    return-object p1
.end method

.method protected nTaps()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method
