.class Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;
.super Ljava/lang/Object;
.source "AnalysisFilterbank.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/FilterbankTable;


# instance fields
.field private channels:I

.field private x:[F

.field private x_index:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->channels:I

    mul-int/lit8 p1, p1, 0x2

    mul-int/lit8 p1, p1, 0xa

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    const/4 p1, 0x0

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    return-void
.end method

.method sbr_qmf_analysis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[F[[[FII)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p5

    const/16 v2, 0x40

    new-array v3, v2, [F

    const/16 v4, 0x20

    new-array v5, v4, [F

    new-array v6, v4, [F

    new-array v7, v4, [F

    new-array v8, v4, [F

    move-object/from16 v10, p1

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    iget v13, v10, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    if-ge v11, v13, :cond_7

    const/16 v14, 0x1f

    :goto_1
    if-ltz v14, :cond_0

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    iget v9, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    add-int v17, v9, v14

    add-int/2addr v9, v14

    add-int/lit16 v9, v9, 0x140

    add-int/lit8 v18, v12, 0x1

    aget v12, p2, v12

    aput v12, v15, v9

    aput v12, v15, v17

    add-int/lit8 v14, v14, -0x1

    move/from16 v12, v18

    goto :goto_1

    :cond_0
    const/4 v9, 0x0

    :goto_2
    if-ge v9, v2, :cond_1

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    iget v15, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    add-int/2addr v15, v9

    aget v14, v14, v15

    sget-object v15, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->qmf_c:[F

    mul-int/lit8 v17, v9, 0x2

    aget v15, v15, v17

    mul-float v14, v14, v15

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    add-int/2addr v13, v9

    add-int/2addr v13, v2

    aget v13, v15, v13

    sget-object v15, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->qmf_c:[F

    add-int/lit8 v18, v9, 0x40

    mul-int/lit8 v18, v18, 0x2

    aget v15, v15, v18

    mul-float v13, v13, v15

    add-float/2addr v14, v13

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    iget v15, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    add-int/2addr v15, v9

    add-int/lit16 v15, v15, 0x80

    aget v13, v13, v15

    sget-object v15, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->qmf_c:[F

    add-int/lit16 v2, v9, 0x80

    mul-int/lit8 v2, v2, 0x2

    aget v2, v15, v2

    mul-float v13, v13, v2

    add-float/2addr v14, v13

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    add-int/2addr v13, v9

    add-int/lit16 v13, v13, 0xc0

    aget v2, v2, v13

    sget-object v13, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v9, 0xc0

    mul-int/lit8 v15, v15, 0x2

    aget v13, v13, v15

    mul-float v2, v2, v13

    add-float/2addr v14, v2

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x:[F

    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    add-int/2addr v13, v9

    add-int/lit16 v13, v13, 0x100

    aget v2, v2, v13

    sget-object v13, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v9, 0x100

    mul-int/lit8 v15, v15, 0x2

    aget v13, v13, v15

    mul-float v2, v2, v13

    add-float/2addr v14, v2

    aput v14, v3, v9

    add-int/lit8 v9, v9, 0x1

    const/16 v2, 0x40

    goto :goto_2

    :cond_1
    iget v2, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    sub-int/2addr v2, v4

    iput v2, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    if-gez v2, :cond_2

    const/16 v2, 0x120

    iput v2, v0, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->x_index:I

    :cond_2
    const/4 v2, 0x1

    aget v9, v3, v2

    const/16 v13, 0x1f

    aput v9, v6, v13

    const/4 v9, 0x0

    aget v14, v3, v9

    aput v14, v5, v9

    const/4 v9, 0x1

    :goto_3
    if-ge v9, v13, :cond_3

    rsub-int/lit8 v13, v9, 0x1f

    add-int/lit8 v14, v9, 0x1

    aget v15, v3, v14

    aput v15, v6, v13

    rsub-int/lit8 v13, v9, 0x40

    aget v13, v3, v13

    neg-float v13, v13

    aput v13, v5, v9

    move v9, v14

    const/16 v13, 0x1f

    goto :goto_3

    :cond_3
    aget v9, v3, v4

    const/4 v13, 0x0

    aput v9, v6, v13

    const/16 v9, 0x21

    aget v9, v3, v9

    neg-float v9, v9

    const/16 v13, 0x1f

    aput v9, v5, v13

    invoke-static {v5, v6, v7, v8}, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_kernel([F[F[F[F)V

    const/4 v9, 0x0

    :goto_4
    const/16 v13, 0x10

    if-ge v9, v13, :cond_6

    mul-int/lit8 v13, v9, 0x2

    add-int/lit8 v14, v13, 0x1

    const/high16 v15, 0x40000000    # 2.0f

    if-ge v14, v1, :cond_4

    add-int v17, v11, p4

    aget-object v17, p3, v17

    aget-object v13, v17, v13

    aget v19, v7, v9

    mul-float v19, v19, v15

    const/16 v16, 0x0

    aput v19, v13, v16

    aget v19, v8, v9

    mul-float v19, v19, v15

    aput v19, v13, v2

    aget-object v13, v17, v14

    rsub-int/lit8 v14, v9, 0x1f

    aget v15, v8, v14

    const/high16 v17, -0x40000000    # -2.0f

    mul-float v15, v15, v17

    aput v15, v13, v16

    aget v14, v7, v14

    mul-float v14, v14, v17

    aput v14, v13, v2

    const/16 v16, 0x0

    goto :goto_6

    :cond_4
    const/16 v17, 0x0

    if-ge v13, v1, :cond_5

    add-int v19, v11, p4

    aget-object v19, p3, v19

    aget-object v13, v19, v13

    aget v19, v7, v9

    mul-float v19, v19, v15

    const/16 v16, 0x0

    aput v19, v13, v16

    aget v19, v8, v9

    mul-float v19, v19, v15

    aput v19, v13, v2

    goto :goto_5

    :cond_5
    const/16 v16, 0x0

    add-int v15, v11, p4

    aget-object v15, p3, v15

    aget-object v13, v15, v13

    aput v17, v13, v16

    aput v17, v13, v2

    :goto_5
    add-int v13, v11, p4

    aget-object v13, p3, v13

    aget-object v13, v13, v14

    aput v17, v13, v16

    aput v17, v13, v2

    :goto_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_6
    const/16 v16, 0x0

    add-int/lit8 v11, v11, 0x1

    const/16 v2, 0x40

    goto/16 :goto_0

    :cond_7
    return-void
.end method
