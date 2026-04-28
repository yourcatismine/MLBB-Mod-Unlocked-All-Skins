.class Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;
.super Ljava/lang/Object;
.source "HFAdjustment.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/SBRConstants;
.implements Lnet/sourceforge/jaad/aac/sbr/NoiseTable;


# static fields
.field private static final EPS:F = 1.0E-12f

.field private static final h_smooth:[F

.field private static final limGain:[F

.field private static final phi_im:[I

.field private static final phi_re:[I


# instance fields
.field private G_lim_boost:[[F

.field private Q_M_lim_boost:[[F

.field private S_M_boost:[[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->h_smooth:[F

    const/4 v0, 0x4

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->phi_re:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->phi_im:[I

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->limGain:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3d0260b3
        0x3debdb04
        0x3e5f67d3
        0x3e9a5e94
        0x3eaaaaab
    .end array-data

    :array_1
    .array-data 4
        0x1
        0x0
        -0x1
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x1
        0x0
        -0x1
    .end array-data

    :array_3
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x40000000    # 2.0f
        0x501502f9    # 1.0E10f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->G_lim_boost:[[F

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->Q_M_lim_boost:[[F

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->S_M_boost:[[F

    return-void

    :array_0
    .array-data 4
        0x5
        0x31
    .end array-data

    :array_1
    .array-data 4
        0x5
        0x31
    .end array-data

    :array_2
    .array-data 4
        0x5
        0x31
    .end array-data
.end method

.method private static calculate_gain(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;I)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/16 v3, 0x31

    new-array v4, v3, [F

    new-array v5, v3, [F

    new-array v3, v3, [F

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v9, v9, v2

    if-ge v7, v9, :cond_14

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v9, v9, v2

    if-eq v7, v9, :cond_1

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    aget v9, v9, v2

    if-ne v7, v9, :cond_0

    goto :goto_1

    :cond_0
    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v9, 0x0

    :goto_2
    invoke-static {v0, v2, v7, v6}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->get_S_mapped(Lnet/sourceforge/jaad/aac/sbr/SBR;III)I

    move-result v12

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v13, v13, v2

    add-int/lit8 v14, v7, 0x1

    aget v13, v13, v14

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v15, v15, v2

    add-int/lit8 v16, v8, 0x1

    aget v15, v15, v16

    if-le v13, v15, :cond_2

    move/from16 v8, v16

    :cond_2
    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_3
    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_L:[I

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    aget v6, v6, v10

    if-ge v13, v6, :cond_13

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_lim:[[I

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    aget-object v6, v6, v10

    aget v6, v6, v13

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_lim:[[I

    iget v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    aget-object v10, v10, v11

    add-int/lit8 v13, v13, 0x1

    aget v10, v10, v13

    move/from16 v22, v6

    const/4 v11, 0x0

    const/16 v21, 0x0

    :goto_4
    if-ge v6, v10, :cond_4

    move/from16 v23, v12

    iget v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v12, v6

    move/from16 v24, v13

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    move/from16 v25, v14

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v14, v14, v2

    aget v14, v14, v7

    aget-object v13, v13, v14

    add-int/lit8 v14, v15, 0x1

    aget v13, v13, v14

    if-ne v12, v13, :cond_3

    move v15, v14

    :cond_3
    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v12, v12, v2

    aget-object v12, v12, v15

    aget v12, v12, v7

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_curr:[[[F

    aget-object v12, v12, v2

    aget-object v12, v12, v6

    aget v12, v12, v7

    add-float v21, v21, v12

    add-int/lit8 v6, v6, 0x1

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v14, v25

    goto :goto_4

    :cond_4
    move/from16 v23, v12

    move/from16 v24, v13

    move/from16 v25, v14

    const v6, 0x2b8cbccc    # 1.0E-12f

    add-float/2addr v11, v6

    add-float v21, v21, v6

    div-float v12, v11, v21

    sget-object v13, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->limGain:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_gains:I

    aget v13, v13, v14

    mul-float v12, v12, v13

    const v13, 0x501502f9    # 1.0E10f

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    move/from16 v14, v22

    const/4 v13, 0x0

    :goto_5
    if-ge v14, v10, :cond_10

    iget v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v6, v14

    move/from16 v26, v15

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_noise:[I

    add-int/lit8 v27, v16, 0x1

    aget v15, v15, v27

    if-ne v6, v15, :cond_5

    move/from16 v16, v27

    :cond_5
    iget v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v6, v14

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v1, v1, v2

    aget v1, v1, v7

    aget-object v1, v15, v1

    add-int/lit8 v15, v17, 0x1

    aget v1, v1, v15

    if-ne v6, v1, :cond_6

    invoke-static {v0, v2, v7, v15}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->get_S_mapped(Lnet/sourceforge/jaad/aac/sbr/SBR;III)I

    move-result v23

    move/from16 v17, v15

    :cond_6
    move/from16 v1, v23

    iget v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v6, v14

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    move/from16 v27, v10

    const/4 v10, 0x1

    aget-object v15, v15, v10

    add-int/lit8 v23, v18, 0x1

    aget v15, v15, v23

    if-ne v6, v15, :cond_7

    move/from16 v18, v23

    :cond_7
    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v6, v6, v2

    if-ge v7, v6, :cond_9

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_prev:[[I

    aget-object v6, v6, v2

    aget v6, v6, v18

    if-eqz v6, :cond_8

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag_prev:[Z

    aget-boolean v6, v6, v2

    if-eqz v6, :cond_8

    goto :goto_6

    :cond_8
    move/from16 v28, v11

    goto :goto_7

    :cond_9
    :goto_6
    iget v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v6, v14

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v15, v15, v10

    add-int/lit8 v23, v18, 0x1

    aget v15, v15, v23

    move/from16 v28, v11

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v11, v11, v10

    aget v11, v11, v18

    add-int/2addr v15, v11

    shr-int/lit8 v11, v15, 0x1

    if-ne v6, v11, :cond_a

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v6, v6, v2

    aget v6, v6, v18

    goto :goto_8

    :cond_a
    :goto_7
    const/4 v6, 0x0

    :goto_8
    iget-object v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div:[[[F

    aget-object v11, v11, v2

    aget-object v11, v11, v16

    aget v11, v11, v8

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div2:[[[F

    aget-object v15, v15, v2

    aget-object v15, v15, v16

    aget v15, v15, v8

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v10, v10, v2

    aget-object v10, v10, v17

    aget v10, v10, v7

    mul-float v10, v10, v15

    if-nez v6, :cond_b

    const/16 v20, 0x0

    aput v20, v3, v14

    move/from16 v29, v8

    goto :goto_9

    :cond_b
    move/from16 v29, v8

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v8, v8, v2

    aget-object v8, v8, v17

    aget v8, v8, v7

    mul-float v8, v8, v11

    aput v8, v3, v14

    add-float/2addr v13, v8

    :goto_9
    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v8, v8, v2

    aget-object v8, v8, v17

    aget v8, v8, v7

    move-object/from16 v30, v3

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_curr:[[[F

    aget-object v3, v3, v2

    aget-object v3, v3, v14

    aget v3, v3, v7

    const/high16 v19, 0x3f800000    # 1.0f

    add-float v3, v3, v19

    div-float/2addr v8, v3

    if-nez v1, :cond_c

    cmpl-float v3, v9, v19

    if-nez v3, :cond_c

    mul-float v8, v8, v11

    goto :goto_a

    :cond_c
    const/4 v3, 0x1

    if-ne v1, v3, :cond_d

    mul-float v8, v8, v15

    :cond_d
    :goto_a
    cmpl-float v3, v12, v8

    if-lez v3, :cond_e

    aput v10, v4, v14

    aput v8, v5, v14

    goto :goto_b

    :cond_e
    mul-float v10, v10, v12

    div-float/2addr v10, v8

    aput v10, v4, v14

    aput v12, v5, v14

    :goto_b
    iget-object v3, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_curr:[[[F

    aget-object v3, v3, v2

    aget-object v3, v3, v14

    aget v3, v3, v7

    aget v8, v5, v14

    mul-float v3, v3, v8

    add-float/2addr v13, v3

    if-nez v6, :cond_f

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v3, v3, v2

    if-eq v7, v3, :cond_f

    aget v3, v4, v14

    add-float/2addr v13, v3

    :cond_f
    add-int/lit8 v14, v14, 0x1

    move/from16 v23, v1

    move/from16 v15, v26

    move/from16 v10, v27

    move/from16 v11, v28

    move/from16 v8, v29

    move-object/from16 v3, v30

    const v6, 0x2b8cbccc    # 1.0E-12f

    move-object/from16 v1, p1

    goto/16 :goto_5

    :cond_10
    move-object/from16 v30, v3

    move/from16 v29, v8

    move/from16 v27, v10

    move/from16 v28, v11

    move/from16 v26, v15

    const v1, 0x2b8cbccc    # 1.0E-12f

    const/high16 v19, 0x3f800000    # 1.0f

    add-float/2addr v13, v1

    div-float v11, v28, v13

    const v1, 0x4020c2bf

    invoke-static {v11, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    move/from16 v6, v22

    move/from16 v3, v27

    :goto_c
    if-ge v6, v3, :cond_12

    move-object/from16 v8, p1

    iget-object v10, v8, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->G_lim_boost:[[F

    aget-object v10, v10, v7

    aget v11, v5, v6

    mul-float v11, v11, v1

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v11, v11

    aput v11, v10, v6

    iget-object v10, v8, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->Q_M_lim_boost:[[F

    aget-object v10, v10, v7

    aget v11, v4, v6

    mul-float v11, v11, v1

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v11, v11

    aput v11, v10, v6

    aget v10, v30, v6

    const/4 v11, 0x0

    cmpl-float v12, v10, v11

    if-eqz v12, :cond_11

    iget-object v11, v8, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->S_M_boost:[[F

    aget-object v11, v11, v7

    mul-float v10, v10, v1

    float-to-double v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v10, v12

    aput v10, v11, v6

    const/4 v11, 0x0

    goto :goto_d

    :cond_11
    iget-object v10, v8, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->S_M_boost:[[F

    aget-object v10, v10, v7

    const/4 v11, 0x0

    aput v11, v10, v6

    :goto_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    :cond_12
    move-object/from16 v1, p1

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v14, v25

    move/from16 v15, v26

    move/from16 v8, v29

    move-object/from16 v3, v30

    goto/16 :goto_3

    :cond_13
    move/from16 v29, v8

    move/from16 v25, v14

    move/from16 v7, v25

    const/4 v6, 0x0

    goto/16 :goto_0

    :cond_14
    return-void
.end method

.method private static estimate_current_envelope(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;[[[FI)I
    .locals 16

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_interpol_freq:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    :goto_0
    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v6, v6, p3

    if-ge v1, v6, :cond_9

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v6, v6, p3

    aget v6, v6, v1

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v7, v7, p3

    add-int/lit8 v8, v1, 0x1

    aget v7, v7, v8

    sub-int v9, v7, v6

    int-to-float v9, v9

    cmpl-float v10, v9, v3

    if-nez v10, :cond_0

    const/high16 v9, 0x3f800000    # 1.0f

    :cond_0
    const/4 v10, 0x0

    :goto_1
    iget v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    if-ge v10, v11, :cond_2

    iget v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v11, v6

    const/4 v12, 0x0

    :goto_2
    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v13, v7

    if-ge v11, v13, :cond_1

    aget-object v13, p2, v11

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v14, v10

    aget-object v13, v13, v14

    aget v13, v13, v4

    aget-object v14, p2, v11

    iget v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v15, v10

    aget-object v14, v14, v15

    aget v14, v14, v4

    mul-float v13, v13, v14

    aget-object v14, p2, v11

    iget v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v15, v10

    aget-object v14, v14, v15

    aget v14, v14, v5

    aget-object v15, p2, v11

    iget v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v2, v10

    aget-object v2, v15, v2

    aget v2, v2, v5

    mul-float v14, v14, v2

    add-float/2addr v13, v14

    add-float/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_1
    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_curr:[[[F

    aget-object v2, v2, p3

    aget-object v2, v2, v10

    div-float/2addr v12, v9

    aput v12, v2, v1

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    move v1, v8

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_3
    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p3

    if-ge v1, v2, :cond_9

    const/4 v2, 0x0

    :cond_4
    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v7, v7, p3

    aget v7, v7, v1

    aget v6, v6, v7

    if-ge v2, v6, :cond_8

    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v7, v7, p3

    aget v7, v7, v1

    aget-object v6, v6, v7

    aget v6, v6, v2

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v8, v8, p3

    aget v8, v8, v1

    aget-object v7, v7, v8

    add-int/lit8 v2, v2, 0x1

    aget v7, v7, v2

    move v8, v6

    :goto_4
    if-ge v8, v7, :cond_4

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v9, v9, p3

    aget v9, v9, v1

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v10, v10, p3

    add-int/lit8 v11, v1, 0x1

    aget v10, v10, v11

    sub-int v11, v10, v9

    sub-int v12, v7, v6

    mul-int v11, v11, v12

    int-to-float v11, v11

    cmpl-float v12, v11, v3

    if-nez v12, :cond_5

    const/high16 v11, 0x3f800000    # 1.0f

    :cond_5
    iget v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v9, v12

    const/4 v12, 0x0

    :goto_5
    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v13, v10

    if-ge v9, v13, :cond_7

    move v13, v6

    :goto_6
    if-ge v13, v7, :cond_6

    aget-object v14, p2, v9

    aget-object v14, v14, v13

    aget v15, v14, v4

    mul-float v15, v15, v15

    aget v14, v14, v5

    mul-float v14, v14, v14

    add-float/2addr v15, v14

    add-float/2addr v12, v15

    add-int/lit8 v13, v13, 0x1

    goto :goto_6

    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_7
    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_curr:[[[F

    aget-object v9, v9, p3

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    sub-int v10, v8, v10

    aget-object v9, v9, v10

    div-float/2addr v12, v11

    aput v12, v9, v1

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    return v4
.end method

.method private static get_S_mapped(Lnet/sourceforge/jaad/aac/sbr/SBR;III)I
    .locals 4

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v0, v0, p1

    aget v0, v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v0, v0, p1

    if-ge p2, v0, :cond_0

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_prev:[[I

    aget-object p2, p2, p1

    aget p2, p2, p3

    if-eqz p2, :cond_6

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag_prev:[Z

    aget-boolean p2, p2, p1

    if-eqz p2, :cond_6

    :cond_0
    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object p0, p0, p1

    aget p0, p0, p3

    return p0

    :cond_1
    mul-int/lit8 v0, p3, 0x2

    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    and-int/2addr v3, v2

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    sub-int/2addr v0, v3

    add-int/2addr p3, v2

    mul-int/lit8 p3, p3, 0x2

    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    and-int/2addr v3, v2

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    sub-int/2addr p3, v3

    :goto_2
    if-ge v0, p3, :cond_6

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v3, v3, p1

    if-ge p2, v3, :cond_4

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_prev:[[I

    aget-object v3, v3, p1

    aget v3, v3, v0

    if-eqz v3, :cond_5

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag_prev:[Z

    aget-boolean v3, v3, p1

    if-eqz v3, :cond_5

    :cond_4
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v3, v3, p1

    aget v3, v3, v0

    if-ne v3, v2, :cond_5

    return v2

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    return v1
.end method

.method public static hf_adjustment(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[FI)I
    .locals 5

    new-instance v0, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;-><init>()V

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v1, v1, p2

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aput v2, v1, p2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v1, v1, p2

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v1, v1, p2

    if-le v1, v3, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v2, v2, p2

    sub-int/2addr v2, v3

    aput v2, v1, p2

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aput v2, v1, p2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v1, v1, p2

    if-nez v1, :cond_3

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aput v2, v1, p2

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p2

    add-int/2addr v2, v3

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v4, v4, p2

    sub-int/2addr v2, v4

    aput v2, v1, p2

    :goto_0
    invoke-static {p0, v0, p1, p2}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->estimate_current_envelope(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;[[[FI)I

    move-result v1

    if-lez v1, :cond_4

    return v3

    :cond_4
    invoke-static {p0, v0, p2}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->calculate_gain(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;I)V

    invoke-static {p0, v0, p1, p2}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->hf_assembly(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;[[[FI)V

    const/4 p0, 0x0

    return p0
.end method

.method private static hf_assembly(Lnet/sourceforge/jaad/aac/sbr/SBR;Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;[[[FI)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->index_noise_prev:[I

    aget v2, v2, p3

    const/4 v5, 0x0

    :goto_0
    iget-object v6, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->psi_is_prev:[I

    aget v6, v6, p3

    const/4 v7, 0x0

    :goto_1
    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v8, v8, p3

    if-ge v7, v8, :cond_11

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v8, v8, p3

    if-eq v7, v8, :cond_2

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    aget v8, v8, p3

    if-ne v7, v8, :cond_1

    goto :goto_2

    :cond_1
    const/4 v8, 0x0

    goto :goto_3

    :cond_2
    :goto_2
    const/4 v8, 0x1

    :goto_3
    iget-boolean v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_smoothing_mode:Z

    const/4 v10, 0x4

    if-eqz v9, :cond_3

    const/4 v9, 0x0

    goto :goto_4

    :cond_3
    const/4 v9, 0x4

    :goto_4
    if-eqz v8, :cond_4

    const/4 v9, 0x0

    :cond_4
    if-eqz v5, :cond_6

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v10, :cond_5

    iget-object v11, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->G_lim_boost:[[F

    aget-object v11, v11, v7

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    aget-object v12, v12, p3

    aget-object v12, v12, v5

    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    invoke-static {v11, v4, v12, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v11, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->Q_M_lim_boost:[[F

    aget-object v11, v11, v7

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    aget-object v12, v12, p3

    aget-object v12, v12, v5

    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    invoke-static {v11, v4, v12, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_5
    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aput v10, v5, p3

    const/4 v5, 0x0

    :cond_6
    iget-object v11, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v11, v11, p3

    aget v11, v11, v7

    :goto_6
    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v12, v12, p3

    add-int/lit8 v13, v7, 0x1

    aget v12, v12, v13

    if-ge v11, v12, :cond_10

    iget-object v12, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->G_lim_boost:[[F

    aget-object v12, v12, v7

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    aget-object v13, v13, p3

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v14, v14, p3

    aget-object v13, v13, v14

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    invoke-static {v12, v4, v13, v4, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v12, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->Q_M_lim_boost:[[F

    aget-object v12, v12, v7

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    aget-object v13, v13, p3

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v14, v14, p3

    aget-object v13, v13, v14

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    invoke-static {v12, v4, v13, v4, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v12, 0x0

    :goto_7
    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    const/4 v14, 0x5

    if-ge v12, v13, :cond_e

    const/4 v13, 0x2

    new-array v13, v13, [F

    const/16 v16, 0x0

    if-eqz v9, :cond_8

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v15, v15, p3

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_8
    if-gt v4, v10, :cond_9

    sget-object v19, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->h_smooth:[F

    aget v19, v19, v4

    add-int/2addr v15, v3

    if-lt v15, v14, :cond_7

    add-int/lit8 v15, v15, -0x5

    :cond_7
    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    aget-object v10, v10, p3

    aget-object v10, v10, v15

    aget v10, v10, v12

    mul-float v10, v10, v19

    add-float v18, v18, v10

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    aget-object v10, v10, p3

    aget-object v10, v10, v15

    aget v10, v10, v12

    mul-float v10, v10, v19

    add-float v17, v17, v10

    add-int/lit8 v4, v4, 0x1

    const/4 v10, 0x4

    goto :goto_8

    :cond_8
    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    aget-object v4, v4, p3

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v10, v10, p3

    aget-object v4, v4, v10

    aget v18, v4, v12

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    aget-object v4, v4, p3

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v10, v10, p3

    aget-object v4, v4, v10

    aget v17, v4, v12

    :cond_9
    iget-object v4, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->S_M_boost:[[F

    aget-object v4, v4, v7

    aget v4, v4, v12

    cmpl-float v4, v4, v16

    if-nez v4, :cond_b

    if-eqz v8, :cond_a

    goto :goto_9

    :cond_a
    move/from16 v16, v17

    :cond_b
    :goto_9
    add-int/lit8 v2, v2, 0x1

    and-int/lit16 v2, v2, 0x1ff

    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v4, v11

    aget-object v4, p2, v4

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v10, v12

    aget-object v4, v4, v10

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v10, v11

    aget-object v10, p2, v10

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v14, v12

    aget-object v10, v10, v14

    const/4 v14, 0x0

    aget v10, v10, v14

    mul-float v10, v10, v18

    sget-object v15, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->NOISE_TABLE:[[F

    aget-object v15, v15, v2

    aget v15, v15, v14

    mul-float v15, v15, v16

    add-float/2addr v10, v15

    aput v10, v4, v14

    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_id:I

    const/4 v10, 0x3

    if-ne v4, v10, :cond_c

    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_data:I

    const/16 v10, 0x2a

    if-ne v4, v10, :cond_c

    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v4, v11

    aget-object v4, p2, v4

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v10, v12

    aget-object v4, v4, v10

    const v10, 0x4b7aad20    # 1.642832E7f

    const/4 v14, 0x0

    aput v10, v4, v14

    :cond_c
    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v4, v11

    aget-object v4, p2, v4

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v10, v12

    aget-object v4, v4, v10

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v10, v11

    aget-object v10, p2, v10

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v14, v12

    aget-object v10, v10, v14

    aget v10, v10, v3

    mul-float v18, v18, v10

    sget-object v10, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->NOISE_TABLE:[[F

    aget-object v10, v10, v2

    aget v10, v10, v3

    mul-float v16, v16, v10

    add-float v18, v18, v16

    aput v18, v4, v3

    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v4, v12

    and-int/2addr v4, v3

    if-eqz v4, :cond_d

    const/4 v4, -0x1

    goto :goto_a

    :cond_d
    const/4 v4, 0x1

    :goto_a
    iget-object v10, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->S_M_boost:[[F

    aget-object v10, v10, v7

    aget v10, v10, v12

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->phi_re:[I

    aget v14, v14, v6

    int-to-float v14, v14

    mul-float v10, v10, v14

    const/4 v14, 0x0

    aput v10, v13, v14

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v10, v11

    aget-object v10, p2, v10

    iget v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v15, v12

    aget-object v10, v10, v15

    aget v15, v10, v14

    aget v16, v13, v14

    add-float v15, v15, v16

    aput v15, v10, v14

    int-to-float v4, v4

    iget-object v10, v1, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->S_M_boost:[[F

    aget-object v10, v10, v7

    aget v10, v10, v12

    mul-float v4, v4, v10

    sget-object v10, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->phi_im:[I

    aget v10, v10, v6

    int-to-float v10, v10

    mul-float v4, v4, v10

    aput v4, v13, v3

    iget v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v4, v11

    aget-object v4, p2, v4

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    add-int/2addr v10, v12

    aget-object v4, v4, v10

    aget v10, v4, v3

    aget v13, v13, v3

    add-float/2addr v10, v13

    aput v10, v4, v3

    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    const/4 v10, 0x4

    goto/16 :goto_7

    :cond_e
    add-int/lit8 v6, v6, 0x1

    const/4 v4, 0x3

    and-int/2addr v6, v4

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v10, v4, p3

    add-int/2addr v10, v3

    aput v10, v4, p3

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aget v4, v4, p3

    if-lt v4, v14, :cond_f

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    const/4 v10, 0x0

    aput v10, v4, p3

    goto :goto_b

    :cond_f
    const/4 v10, 0x0

    :goto_b
    add-int/lit8 v11, v11, 0x1

    const/4 v4, 0x0

    const/4 v10, 0x4

    goto/16 :goto_6

    :cond_10
    move v7, v13

    goto/16 :goto_1

    :cond_11
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->index_noise_prev:[I

    aput v2, v1, p3

    iget-object v0, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->psi_is_prev:[I

    aput v6, v0, p3

    return-void
.end method
