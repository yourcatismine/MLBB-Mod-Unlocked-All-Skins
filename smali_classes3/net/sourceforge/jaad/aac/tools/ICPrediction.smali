.class public Lnet/sourceforge/jaad/aac/tools/ICPrediction;
.super Ljava/lang/Object;
.source "ICPrediction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;
    }
.end annotation


# static fields
.field private static final A:F = 0.953125f

.field private static final ALPHA:F = 0.90625f

.field private static final INV_SF_SCALE:F = -1024.0f

.field private static final MAX_PREDICTORS:I = 0x2a0

.field private static final SF_SCALE:F = -9.765625E-4f


# instance fields
.field private predictionUsed:[Z

.field private predictorReset:Z

.field private predictorResetGroup:I

.field private states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2a0

    new-array v0, v0, [Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->resetAllPredictors()V

    return-void
.end method

.method private even(F)F
    .locals 1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    add-int/lit16 v0, p1, 0x7fff

    and-int/lit8 p1, p1, 0x1

    add-int/2addr v0, p1

    const/high16 p1, -0x10000

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1
.end method

.method private predict([FIZ)V
    .locals 12

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v1, v0, p2

    if-nez v1, :cond_0

    new-instance v1, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;-><init>(Lnet/sourceforge/jaad/aac/tools/ICPrediction$1;)V

    aput-object v1, v0, p2

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v0, v0, p2

    iget v1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r0:F

    iget v2, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r1:F

    iget v3, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor0:F

    iget v4, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor1:F

    iget v5, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var0:F

    iget v6, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var1:F

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f740000    # 0.953125f

    cmpl-float v10, v5, v8

    if-lez v10, :cond_1

    div-float v10, v9, v5

    invoke-direct {p0, v10}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->even(F)F

    move-result v10

    mul-float v10, v10, v3

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    :goto_0
    cmpl-float v8, v6, v8

    if-lez v8, :cond_2

    div-float v7, v9, v6

    invoke-direct {p0, v7}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->even(F)F

    move-result v7

    mul-float v7, v7, v4

    :cond_2
    mul-float v8, v10, v1

    mul-float v7, v7, v2

    add-float/2addr v7, v8

    invoke-direct {p0, v7}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->round(F)F

    move-result v7

    if-eqz p3, :cond_3

    aget p3, p1, p2

    const/high16 v11, -0x45800000    # -9.765625E-4f

    mul-float v7, v7, v11

    add-float/2addr p3, v7

    aput p3, p1, p2

    :cond_3
    aget p1, p1, p2

    const/high16 p2, -0x3b800000    # -1024.0f

    mul-float p1, p1, p2

    sub-float p2, p1, v8

    const/high16 p3, 0x3f680000    # 0.90625f

    mul-float v4, v4, p3

    mul-float v7, v2, p2

    add-float/2addr v4, v7

    invoke-direct {p0, v4}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->trunc(F)F

    move-result v4

    iput v4, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor1:F

    mul-float v6, v6, p3

    mul-float v2, v2, v2

    mul-float p2, p2, p2

    add-float/2addr v2, p2

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float v2, v2, p2

    add-float/2addr v6, v2

    invoke-direct {p0, v6}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->trunc(F)F

    move-result v2

    iput v2, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var1:F

    mul-float v3, v3, p3

    mul-float v2, v1, p1

    add-float/2addr v3, v2

    invoke-direct {p0, v3}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->trunc(F)F

    move-result v2

    iput v2, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor0:F

    mul-float v5, v5, p3

    mul-float p3, v1, v1

    mul-float v2, p1, p1

    add-float/2addr p3, v2

    mul-float p3, p3, p2

    add-float/2addr v5, p3

    invoke-direct {p0, v5}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->trunc(F)F

    move-result p2

    iput p2, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var0:F

    mul-float v10, v10, p1

    sub-float/2addr v1, v10

    mul-float v1, v1, v9

    invoke-direct {p0, v1}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->trunc(F)F

    move-result p2

    iput p2, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r1:F

    mul-float p1, p1, v9

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->trunc(F)F

    move-result p1

    iput p1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r0:F

    return-void
.end method

.method private resetAllPredictors()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    invoke-direct {p0, v0}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->resetPredictState(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private resetPredictState(I)V
    .locals 3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v1, v0, p1

    if-nez v1, :cond_0

    new-instance v1, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;-><init>(Lnet/sourceforge/jaad/aac/tools/ICPrediction$1;)V

    aput-object v1, v0, p1

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v0, v0, p1

    const/4 v1, 0x0

    iput v1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r0:F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v0, v0, p1

    iput v1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->r1:F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v0, v0, p1

    iput v1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor0:F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v0, v0, p1

    iput v1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->cor1:F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object v0, v0, p1

    const/high16 v1, 0x467e0000    # 16256.0f

    iput v1, v0, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var0:F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    aget-object p1, v0, p1

    iput v1, p1, Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;->var1:F

    return-void
.end method

.method private resetPredictorGroup(I)V
    .locals 1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->states:[Lnet/sourceforge/jaad/aac/tools/ICPrediction$PredictorState;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->resetPredictState(I)V

    add-int/lit8 p1, p1, 0x1e

    goto :goto_0

    :cond_0
    return-void
.end method

.method private round(F)F
    .locals 1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    const v0, 0x8000

    add-int/2addr p1, v0

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1
.end method

.method private trunc(F)F
    .locals 1

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    const/high16 v0, -0x10000

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    return p1
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ILnet/sourceforge/jaad/aac/SampleFrequency;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getPredictorCount()I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictorReset:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictorResetGroup:I

    :cond_0
    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getMaximalPredictionSFB()I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v1, v0, [Z

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictionUsed:[Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictionUsed:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v4

    aput-boolean v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    new-array v0, p1, [Ljava/lang/Object;

    const/4 v2, 0x2

    new-array v2, v2, [I

    aput p2, v2, v1

    aput p3, v2, p1

    aput-object v2, v0, v1

    const-string p1, "ICPrediction: maxSFB={0}, maxPredSFB={1}"

    invoke-static {p1, v0}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public process(Lnet/sourceforge/jaad/aac/syntax/ICStream;[FLnet/sourceforge/jaad/aac/SampleFrequency;)V
    .locals 4

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICStream;->getInfo()Lnet/sourceforge/jaad/aac/syntax/ICSInfo;

    move-result-object p1

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->isEightShortFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->resetAllPredictors()V

    goto :goto_2

    :cond_0
    invoke-virtual {p3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getMaximalPredictionSFB()I

    move-result p3

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getMaxSFB()I

    move-result v0

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/syntax/ICSInfo;->getSWBOffsets()[I

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_2

    aget v1, p1, v0

    :goto_1
    add-int/lit8 v2, v0, 0x1

    aget v3, p1, v2

    if-ge v1, v3, :cond_1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictionUsed:[Z

    aget-boolean v2, v2, v0

    invoke-direct {p0, p2, v1, v2}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predict([FIZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    iget-boolean p1, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictorReset:Z

    if-eqz p1, :cond_3

    iget p1, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictorResetGroup:I

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->resetPredictorGroup(I)V

    :cond_3
    :goto_2
    return-void
.end method

.method public setPredictionUnused(I)V
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/tools/ICPrediction;->predictionUsed:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    return-void
.end method
