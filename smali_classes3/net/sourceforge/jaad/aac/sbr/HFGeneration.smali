.class Lnet/sourceforge/jaad/aac/sbr/HFGeneration;
.super Ljava/lang/Object;
.source "HFGeneration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;
    }
.end annotation


# static fields
.field private static final goalSbTab:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->goalSbTab:[I

    return-void

    :array_0
    .array-data 4
        0x15
        0x17
        0x20
        0x2b
        0x2e
        0x40
        0x55
        0x5d
        0x80
        0x0
        0x0
        0x0
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static auto_correlation(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;[[[FII)V
    .locals 21

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iget v1, v1, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/lit8 v2, v1, -0x2

    aget-object v2, p2, v2

    aget-object v2, v2, p3

    const/4 v3, 0x0

    aget v4, v2, v3

    const/4 v5, 0x1

    aget v2, v2, v5

    add-int/lit8 v6, v1, -0x1

    aget-object v6, p2, v6

    aget-object v6, v6, p3

    aget v7, v6, v3

    aget v6, v6, v5

    const/4 v8, 0x0

    move v13, v1

    move/from16 v17, v2

    move v15, v4

    move/from16 v16, v6

    move v14, v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    add-int v5, p4, v1

    if-ge v13, v5, :cond_0

    aget-object v5, p2, v13

    aget-object v5, v5, p3

    aget v18, v5, v3

    const/16 v19, 0x1

    aget v5, v5, v19

    mul-float v19, v18, v14

    mul-float v20, v5, v16

    add-float v19, v19, v20

    add-float v8, v8, v19

    mul-float v19, v5, v14

    mul-float v20, v18, v16

    sub-float v19, v19, v20

    add-float v9, v9, v19

    mul-float v19, v18, v15

    mul-float v20, v5, v17

    add-float v19, v19, v20

    add-float v11, v11, v19

    mul-float v15, v15, v5

    mul-float v17, v17, v18

    sub-float v15, v15, v17

    add-float/2addr v12, v15

    mul-float v15, v14, v14

    mul-float v17, v16, v16

    add-float v15, v15, v17

    add-float/2addr v10, v15

    add-int/lit8 v13, v13, 0x1

    move v15, v14

    move/from16 v17, v16

    move/from16 v14, v18

    move/from16 v16, v5

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    mul-float v5, v14, v15

    mul-float v13, v16, v17

    add-float/2addr v5, v13

    sub-float v5, v8, v5

    mul-float v13, v7, v4

    mul-float v18, v6, v2

    add-float v13, v13, v18

    add-float/2addr v5, v13

    aput v5, v1, v3

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    mul-float v16, v16, v15

    mul-float v14, v14, v17

    sub-float v16, v16, v14

    sub-float v5, v9, v16

    mul-float v6, v6, v4

    mul-float v7, v7, v2

    sub-float/2addr v6, v7

    add-float/2addr v5, v6

    const/4 v6, 0x1

    aput v5, v1, v6

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r22:[F

    mul-float v15, v15, v15

    mul-float v17, v17, v17

    add-float v15, v15, v17

    sub-float v5, v10, v15

    mul-float v4, v4, v4

    mul-float v2, v2, v2

    add-float/2addr v4, v2

    add-float/2addr v5, v4

    aput v5, v1, v3

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aput v8, v1, v3

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    const/4 v2, 0x1

    aput v9, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r02:[F

    aput v11, v1, v3

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r02:[F

    aput v12, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    aput v10, v1, v3

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    aget v1, v1, v3

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r22:[F

    aget v2, v2, v3

    mul-float v1, v1, v2

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v2, v2, v3

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v3, v4, v3

    mul-float v2, v2, v3

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v4, v5, v4

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    const v3, 0x3f7ffff0    # 0.99999905f

    mul-float v3, v3, v2

    sub-float/2addr v1, v3

    iput v1, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->det:F

    return-void
.end method

.method private static calc_chirp_factors(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V
    .locals 5

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v0, v1, :cond_3

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode:[[I

    aget-object v2, v2, p1

    aget v2, v2, v0

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode_prev:[[I

    aget-object v3, v3, p1

    aget v3, v3, v0

    invoke-static {v2, v3}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->mapNewBw(II)F

    move-result v2

    aput v2, v1, v0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    aget v1, v1, v0

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray_prev:[[F

    aget-object v2, v2, p1

    aget v2, v2, v0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v2, v2, p1

    aget v2, v2, v0

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float v2, v2, v3

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray_prev:[[F

    aget-object v3, v3, p1

    aget v3, v3, v0

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v2, v2, p1

    aget v2, v2, v0

    const/high16 v3, 0x3f680000    # 0.90625f

    mul-float v2, v2, v3

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray_prev:[[F

    aget-object v3, v3, p1

    aget v3, v3, v0

    const/high16 v4, 0x3dc00000    # 0.09375f

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    aput v2, v1, v0

    :goto_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    aget v1, v1, v0

    const/high16 v2, 0x3c800000    # 0.015625f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    const/4 v2, 0x0

    aput v2, v1, v0

    :cond_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    aget v1, v1, v0

    const/high16 v2, 0x3f7f0000

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v1, v1, p1

    aput v2, v1, v0

    :cond_2
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray_prev:[[F

    aget-object v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v2, v2, p1

    aget v2, v2, v0

    aput v2, v1, v0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode_prev:[[I

    aget-object v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode:[[I

    aget-object v2, v2, p1

    aget v2, v2, v0

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private static calc_prediction_coef(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[[F[[FI)V
    .locals 8

    new-instance v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;-><init>()V

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    add-int/lit8 v1, v1, 0x6

    invoke-static {p0, v0, p1, p4, v1}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->auto_correlation(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;[[[FII)V

    iget p0, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->det:F

    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    cmpl-float p0, p0, v3

    if-nez p0, :cond_0

    aget-object p0, p3, p4

    aput v3, p0, v2

    aput v3, p0, v1

    goto :goto_0

    :cond_0
    iget p0, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->det:F

    div-float p0, p1, p0

    aget-object v4, p3, p4

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aget v5, v5, v2

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v6, v6, v2

    mul-float v5, v5, v6

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aget v6, v6, v1

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v7, v7, v1

    mul-float v6, v6, v7

    sub-float/2addr v5, v6

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r02:[F

    aget v6, v6, v2

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    aget v7, v7, v2

    mul-float v6, v6, v7

    sub-float/2addr v5, v6

    mul-float v5, v5, p0

    aput v5, v4, v2

    aget-object v4, p3, p4

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aget v5, v5, v1

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v6, v6, v2

    mul-float v5, v5, v6

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aget v6, v6, v2

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v7, v7, v1

    mul-float v6, v6, v7

    add-float/2addr v5, v6

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r02:[F

    aget v6, v6, v1

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    aget v7, v7, v2

    mul-float v6, v6, v7

    sub-float/2addr v5, v6

    mul-float v5, v5, p0

    aput v5, v4, v1

    :goto_0
    iget-object p0, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    aget p0, p0, v2

    cmpl-float p0, p0, v3

    if-nez p0, :cond_1

    aget-object p0, p2, p4

    aput v3, p0, v2

    aput v3, p0, v1

    goto :goto_1

    :cond_1
    iget-object p0, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r11:[F

    aget p0, p0, v2

    div-float/2addr p1, p0

    aget-object p0, p2, p4

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aget v4, v4, v2

    aget-object v5, p3, p4

    aget v5, v5, v2

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v6, v6, v2

    mul-float v5, v5, v6

    add-float/2addr v4, v5

    aget-object v5, p3, p4

    aget v5, v5, v1

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v6, v6, v1

    mul-float v5, v5, v6

    add-float/2addr v4, v5

    neg-float v4, v4

    mul-float v4, v4, p1

    aput v4, p0, v2

    aget-object p0, p2, p4

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r01:[F

    aget v4, v4, v1

    aget-object v5, p3, p4

    aget v5, v5, v1

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v6, v6, v2

    mul-float v5, v5, v6

    add-float/2addr v4, v5

    aget-object v5, p3, p4

    aget v5, v5, v2

    iget-object v0, v0, Lnet/sourceforge/jaad/aac/sbr/HFGeneration$acorr_coef;->r12:[F

    aget v0, v0, v1

    mul-float v5, v5, v0

    sub-float/2addr v4, v5

    neg-float v0, v4

    mul-float v0, v0, p1

    aput v0, p0, v1

    :goto_1
    aget-object p0, p2, p4

    aget p1, p0, v2

    mul-float p1, p1, p1

    aget p2, p0, v1

    mul-float p2, p2, p2

    add-float/2addr p1, p2

    const/high16 p2, 0x41800000    # 16.0f

    cmpl-float p1, p1, p2

    if-gez p1, :cond_2

    aget-object p1, p3, p4

    aget v0, p1, v2

    mul-float v0, v0, v0

    aget p1, p1, v1

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    cmpl-float p1, v0, p2

    if-ltz p1, :cond_3

    :cond_2
    aput v3, p0, v2

    aput v3, p0, v1

    aget-object p0, p3, p4

    aput v3, p0, v2

    aput v3, p0, v1

    :cond_3
    return-void
.end method

.method public static hf_generation(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[[[FI)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    const/4 v3, 0x2

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    new-array v3, v3, [I

    fill-array-data v3, :array_1

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    iget v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v6, v6, v2

    const/4 v7, 0x0

    aget v6, v6, v7

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v8, v8, v2

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v9, v9, v2

    aget v8, v8, v9

    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->calc_chirp_factors(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    if-nez v2, :cond_0

    iget-boolean v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-eqz v9, :cond_0

    invoke-static/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->patch_construction(Lnet/sourceforge/jaad/aac/sbr/SBR;)V

    :cond_0
    const/4 v9, 0x0

    :goto_0
    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    if-ge v9, v10, :cond_5

    const/4 v10, 0x0

    :goto_1
    iget-object v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    aget v11, v11, v9

    if-ge v10, v11, :cond_4

    iget v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v11, v10

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v9, :cond_1

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    aget v13, v13, v12

    add-int/2addr v11, v13

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_1
    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchStartSubband:[I

    aget v12, v12, v9

    add-int/2addr v12, v10

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->table_map_k_to_g:[I

    aget v13, v13, v11

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    aget-object v14, v14, v2

    aget v13, v14, v13

    mul-float v14, v13, v13

    const/4 v15, 0x0

    const/16 v16, 0x1

    cmpl-float v15, v14, v15

    if-lez v15, :cond_2

    invoke-static {v0, v1, v4, v3, v12}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->calc_prediction_coef(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[[F[[FI)V

    aget-object v15, v4, v12

    aget v17, v15, v7

    mul-float v17, v17, v13

    aget-object v18, v3, v12

    aget v19, v18, v7

    mul-float v19, v19, v14

    aget v15, v15, v16

    mul-float v15, v15, v13

    aget v13, v18, v16

    mul-float v13, v13, v14

    add-int/lit8 v14, v6, -0x2

    add-int/2addr v14, v5

    aget-object v14, v1, v14

    aget-object v14, v14, v12

    aget v18, v14, v7

    add-int/lit8 v20, v6, -0x1

    add-int v20, v20, v5

    aget-object v20, v1, v20

    aget-object v20, v20, v12

    aget v21, v20, v7

    aget v14, v14, v16

    aget v20, v20, v16

    move v7, v6

    :goto_3
    if-ge v7, v8, :cond_3

    add-int v23, v7, v5

    aget-object v24, v1, v23

    aget-object v24, v24, v12

    const/16 v22, 0x0

    aget v25, v24, v22

    aget v24, v24, v16

    aget-object v23, p2, v23

    aget-object v23, v23, v11

    mul-float v26, v17, v21

    mul-float v27, v15, v20

    sub-float v26, v26, v27

    mul-float v27, v19, v18

    add-float v26, v26, v27

    mul-float v27, v13, v14

    sub-float v26, v26, v27

    add-float v26, v25, v26

    const/16 v22, 0x0

    aput v26, v23, v22

    mul-float v26, v15, v21

    mul-float v27, v17, v20

    add-float v26, v26, v27

    mul-float v18, v18, v13

    add-float v26, v26, v18

    mul-float v14, v14, v19

    add-float v26, v26, v14

    add-float v26, v24, v26

    aput v26, v23, v16

    add-int/lit8 v7, v7, 0x1

    move/from16 v14, v20

    move/from16 v18, v21

    move/from16 v20, v24

    move/from16 v21, v25

    goto :goto_3

    :cond_2
    move v7, v6

    :goto_4
    if-ge v7, v8, :cond_3

    add-int v13, v7, v5

    aget-object v14, p2, v13

    aget-object v14, v14, v11

    aget-object v13, v1, v13

    aget-object v13, v13, v12

    const/4 v15, 0x0

    aget v17, v13, v15

    aput v17, v14, v15

    aget v13, v13, v16

    aput v13, v14, v16

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_3
    const/4 v15, 0x0

    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x0

    goto/16 :goto_1

    :cond_4
    const/4 v15, 0x0

    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x0

    goto/16 :goto_0

    :cond_5
    iget-boolean v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-eqz v1, :cond_6

    invoke-static/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/sbr/FBT;->limiter_frequency_table(Lnet/sourceforge/jaad/aac/sbr/SBR;)V

    :cond_6
    return-void

    nop

    :array_0
    .array-data 4
        0x40
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x40
        0x2
    .end array-data
.end method

.method private static mapNewBw(II)F
    .locals 3

    const v0, 0x3f19999a    # 0.6f

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v2, 0x2

    if-eq p0, v2, :cond_2

    const/4 v2, 0x3

    if-eq p0, v2, :cond_1

    if-ne p1, v1, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const p0, 0x3f7ae148    # 0.98f

    return p0

    :cond_2
    const p0, 0x3f666666    # 0.9f

    return p0

    :cond_3
    if-nez p1, :cond_4

    return v0

    :cond_4
    const/high16 p0, 0x3f400000    # 0.75f

    return p0
.end method

.method private static patch_construction(Lnet/sourceforge/jaad/aac/sbr/SBR;)V
    .locals 10

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    sget-object v2, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->goalSbTab:[I

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {v3}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x0

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    add-int/2addr v4, v5

    if-ge v2, v4, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    aget v6, v6, v4

    if-ge v6, v2, :cond_1

    add-int/lit8 v5, v4, 0x1

    move v4, v5

    goto :goto_0

    :cond_0
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    :cond_1
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    if-nez v2, :cond_2

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    aput v3, v0, v3

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchStartSubband:[I

    aput v3, p0, v3

    return-void

    :cond_2
    add-int/lit8 v2, v5, 0x1

    :cond_3
    add-int/lit8 v2, v2, -0x1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    aget v4, v4, v2

    add-int/lit8 v6, v4, -0x2

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    add-int/2addr v6, v7

    rem-int/lit8 v6, v6, 0x2

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    add-int/2addr v7, v0

    sub-int/2addr v7, v6

    if-gt v4, v7, :cond_3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    sub-int v7, v4, v1

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v7

    aput v7, v0, v2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchStartSubband:[I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    sub-int/2addr v7, v6

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    iget v9, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    aget v6, v6, v9

    sub-int/2addr v7, v6

    aput v7, v0, v2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    aget v0, v0, v2

    if-lez v0, :cond_4

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    add-int/2addr v0, v8

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    move v0, v4

    move v1, v0

    goto :goto_1

    :cond_4
    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    :goto_1
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    aget v2, v2, v5

    sub-int/2addr v2, v4

    const/4 v6, 0x3

    if-ge v2, v6, :cond_5

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    move v5, v2

    :cond_5
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    add-int/2addr v2, v7

    if-ne v4, v2, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    sub-int/2addr v1, v8

    aget v0, v0, v1

    if-ge v0, v6, :cond_6

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    if-le v0, v8, :cond_6

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    sub-int/2addr v0, v8

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    :cond_6
    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    const/4 v1, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    return-void
.end method
