.class public Lorg/jcodec/audio/LanczosInterpolator;
.super Ljava/lang/Object;
.source "LanczosInterpolator.java"

# interfaces
.implements Lorg/jcodec/audio/AudioFilter;


# instance fields
.field private rateStep:D


# direct methods
.method public constructor <init>(II)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    int-to-double v0, p1

    int-to-double p1, p2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    iput-wide v0, p0, Lorg/jcodec/audio/LanczosInterpolator;->rateStep:D

    return-void
.end method

.method public static lanczos(DI)D
    .locals 6

    neg-int v0, p2

    int-to-double v0, v0

    const-wide/16 v2, 0x0

    cmpg-double v4, p0, v0

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    int-to-double v0, p2

    cmpl-double p2, p0, v0

    if-lez p2, :cond_1

    goto :goto_0

    :cond_1
    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double v2, v2, p0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double v4, v4, v0

    const-wide v0, 0x4023bd3cc9be45deL    # 9.869604401089358

    mul-double v0, v0, p0

    mul-double v0, v0, p0

    div-double v2, v4, v0

    :goto_0
    return-wide v2
.end method


# virtual methods
.method public filter([Ljava/nio/FloatBuffer;[J[Ljava/nio/FloatBuffer;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    array-length v3, v1

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    array-length v3, v2

    if-ne v3, v4, :cond_4

    const/4 v3, 0x0

    aget-object v1, v1, v3

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v4

    int-to-double v4, v4

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v6

    const/4 v7, 0x6

    sub-int/2addr v6, v7

    int-to-double v8, v6

    iget-wide v10, v0, Lorg/jcodec/audio/LanczosInterpolator;->rateStep:D

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v8, v10

    cmpg-double v6, v4, v8

    if-ltz v6, :cond_3

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->remaining()I

    move-result v4

    if-le v4, v7, :cond_2

    const/4 v4, 0x0

    :goto_0
    int-to-double v5, v4

    iget-wide v7, v0, Lorg/jcodec/audio/LanczosInterpolator;->rateStep:D

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v7

    const-wide/high16 v9, 0x4008000000000000L    # 3.0

    add-double/2addr v5, v9

    aget-wide v9, p2, v3

    long-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    iget-wide v9, v0, Lorg/jcodec/audio/LanczosInterpolator;->rateStep:D

    mul-double v7, v7, v9

    add-double/2addr v5, v7

    aget-wide v7, p2, v3

    long-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->limit()I

    move-result v9

    const/4 v10, 0x3

    sub-int/2addr v9, v10

    if-lt v7, v9, :cond_0

    sub-int/2addr v7, v10

    invoke-virtual {v1, v7}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    :cond_0
    int-to-double v11, v7

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v11, v5

    const-wide v13, -0x40af9db22d0e5604L    # -0.001

    cmpg-double v9, v11, v13

    if-gez v9, :cond_1

    int-to-double v13, v8

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v13, v5

    invoke-static {v11, v12, v10}, Lorg/jcodec/audio/LanczosInterpolator;->lanczos(DI)D

    move-result-wide v5

    invoke-static {v13, v14, v10}, Lorg/jcodec/audio/LanczosInterpolator;->lanczos(DI)D

    move-result-wide v15

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    move/from16 p1, v4

    sub-double v3, v11, v17

    invoke-static {v3, v4, v10}, Lorg/jcodec/audio/LanczosInterpolator;->lanczos(DI)D

    move-result-wide v3

    move-object/from16 v19, v1

    add-double v0, v13, v17

    invoke-static {v0, v1, v10}, Lorg/jcodec/audio/LanczosInterpolator;->lanczos(DI)D

    move-result-wide v0

    const-wide/high16 v20, 0x4000000000000000L    # 2.0

    sub-double v11, v11, v20

    invoke-static {v11, v12, v10}, Lorg/jcodec/audio/LanczosInterpolator;->lanczos(DI)D

    move-result-wide v11

    add-double v13, v13, v20

    invoke-static {v13, v14, v10}, Lorg/jcodec/audio/LanczosInterpolator;->lanczos(DI)D

    move-result-wide v13

    add-double v20, v5, v3

    add-double v20, v20, v11

    add-double v20, v20, v15

    add-double v20, v20, v0

    add-double v20, v20, v13

    div-double v17, v17, v20

    move-object/from16 v10, v19

    invoke-virtual {v10, v8}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v9

    move-wide/from16 v19, v11

    float-to-double v11, v9

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v11, v15

    add-int/lit8 v9, v8, 0x1

    invoke-virtual {v10, v9}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v9

    move-object v15, v2

    move-wide/from16 v21, v3

    float-to-double v2, v9

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    add-double/2addr v11, v2

    add-int/lit8 v8, v8, 0x2

    invoke-virtual {v10, v8}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v13

    add-double/2addr v11, v0

    invoke-virtual {v10, v7}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v5

    add-double/2addr v11, v0

    add-int/lit8 v0, v7, -0x1

    invoke-virtual {v10, v0}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v21

    add-double/2addr v11, v0

    add-int/lit8 v7, v7, -0x2

    invoke-virtual {v10, v7}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v19

    add-double/2addr v11, v0

    mul-double v11, v11, v17

    double-to-float v0, v11

    move-object v1, v15

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    goto :goto_1

    :cond_1
    move-object v10, v1

    move-object v1, v2

    move/from16 p1, v4

    invoke-virtual {v10, v7}, Ljava/nio/FloatBuffer;->get(I)F

    move-result v0

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    :goto_1
    add-int/lit8 v4, p1, 0x1

    move-object/from16 v0, p0

    move-object v2, v1

    move-object v1, v10

    const/4 v3, 0x0

    goto/16 :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Input buffer should contain > 6 samples."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Output buffer is too small"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " filter is designed to work only on one output"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " filter is designed to work only on one input"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public getDelay()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public getNInputs()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getNOutputs()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
