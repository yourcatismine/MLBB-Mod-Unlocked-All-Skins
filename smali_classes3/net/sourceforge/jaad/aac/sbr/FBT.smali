.class Lnet/sourceforge/jaad/aac/sbr/FBT;
.super Ljava/lang/Object;
.source "FBT.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/SBRConstants;


# static fields
.field private static final STOP_OFFSET_TABLE:[[I

.field private static final limiterBandsCompare:[F

.field private static final stopMinTable:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/FBT;->stopMinTable:[I

    new-array v0, v0, [[I

    const/16 v1, 0xe

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_4

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    const/4 v4, 0x4

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_6

    const/4 v4, 0x5

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_7

    const/4 v4, 0x6

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_8

    const/4 v4, 0x7

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_9

    const/16 v4, 0x8

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_a

    const/16 v4, 0x9

    aput-object v2, v0, v4

    new-array v2, v1, [I

    fill-array-data v2, :array_b

    const/16 v4, 0xa

    aput-object v2, v0, v4

    new-array v1, v1, [I

    fill-array-data v1, :array_c

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/FBT;->STOP_OFFSET_TABLE:[[I

    new-array v0, v3, [F

    fill-array-data v0, :array_d

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/FBT;->limiterBandsCompare:[F

    return-void

    nop

    :array_0
    .array-data 4
        0xd
        0xf
        0x14
        0x15
        0x17
        0x20
        0x20
        0x23
        0x30
        0x40
        0x46
        0x60
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xb
        0xe
        0x12
        0x16
        0x1a
        0x1f
        0x25
        0x2c
        0x33
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xb
        0xe
        0x12
        0x16
        0x1a
        0x1f
        0x24
        0x2a
        0x31
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xb
        0xe
        0x11
        0x15
        0x19
        0x1d
        0x22
        0x27
        0x2c
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xb
        0xe
        0x11
        0x14
        0x18
        0x1c
        0x21
        0x26
        0x2b
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xb
        0xe
        0x11
        0x14
        0x18
        0x1c
        0x20
        0x24
        0x29
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xa
        0xc
        0xe
        0x11
        0x14
        0x17
        0x1a
        0x1d
        0x20
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xa
        0xc
        0xe
        0x11
        0x14
        0x17
        0x1a
        0x1d
        0x20
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x1
        0x3
        0x5
        0x7
        0x9
        0xb
        0xd
        0xf
        0x11
        0x14
        0x17
        0x1a
        0x1d
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xc
        0xe
        0x10
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_b
    .array-data 4
        0x0
        -0x1
        -0x2
        -0x3
        -0x4
        -0x5
        -0x6
        -0x6
        -0x6
        -0x6
        -0x6
        -0x6
        -0x6
        -0x6
    .end array-data

    :array_c
    .array-data 4
        0x0
        -0x3
        -0x6
        -0x9
        -0xc
        -0xf
        -0x12
        -0x14
        -0x16
        -0x18
        -0x1a
        -0x1c
        -0x1e
        -0x20
    .end array-data

    :array_d
    .array-data 4
        0x3fa9e01e
        0x3f97b121
        0x3f8f57f7
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static derived_frequency_table(Lnet/sourceforge/jaad/aac/sbr/SBR;II)I
    .locals 7

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    const/4 v1, 0x1

    if-gt v0, p1, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    sub-int/2addr v0, p1

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    shr-int/2addr v0, v1

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    shr-int/2addr v3, v1

    shl-int/2addr v3, v1

    sub-int/2addr v2, v3

    add-int/2addr v0, v2

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    const/4 v3, 0x0

    aput v2, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    aput v2, v0, v1

    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    if-gt v0, v2, :cond_1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v2, v2, v1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    add-int v5, v0, p1

    aget v4, v4, v5

    aput v4, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object p1, p1, v1

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    aget p1, p1, v0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v0, v0, v1

    aget v0, v0, v3

    sub-int/2addr p1, v0

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object p1, p1, v1

    aget p1, p1, v3

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    const/16 v0, 0x20

    if-le p1, v0, :cond_2

    return v1

    :cond_2
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    add-int/2addr p1, v0

    const/16 v0, 0x40

    if-le p1, v0, :cond_3

    return v1

    :cond_3
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_2
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    if-gt v2, v5, :cond_6

    if-nez v2, :cond_5

    const/4 v4, 0x0

    goto :goto_3

    :cond_5
    mul-int/lit8 v4, v2, 0x2

    sub-int/2addr v4, p1

    :goto_3
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v5, v5, v3

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v6, v6, v1

    aget v6, v6, v4

    aput v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    if-nez p1, :cond_7

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    goto :goto_4

    :cond_7
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    invoke-static {v3, p1, v2, p2}, Lnet/sourceforge/jaad/aac/sbr/FBT;->find_bands(IIII)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    const/4 p1, 0x5

    iget p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    :goto_4
    const/4 p1, 0x0

    :goto_5
    iget p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-gt p1, p2, :cond_9

    if-nez p1, :cond_8

    const/4 v4, 0x0

    goto :goto_6

    :cond_8
    iget p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    sub-int/2addr p2, v4

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    add-int/2addr v2, v1

    sub-int/2addr v2, p1

    div-int/2addr p2, v2

    add-int/2addr v4, p2

    :goto_6
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_noise:[I

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v2, v2, v3

    aget v2, v2, v4

    aput v2, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_9
    const/4 p1, 0x0

    :goto_7
    if-ge p1, v0, :cond_c

    const/4 p2, 0x0

    :goto_8
    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge p2, v1, :cond_b

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_noise:[I

    aget v1, v1, p2

    if-gt v1, p1, :cond_a

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_noise:[I

    add-int/lit8 v2, p2, 0x1

    aget v1, v1, v2

    if-ge p1, v1, :cond_a

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->table_map_k_to_g:[I

    aput p2, v1, p1

    goto :goto_9

    :cond_a
    add-int/lit8 p2, p2, 0x1

    goto :goto_8

    :cond_b
    :goto_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_c
    return v3
.end method

.method public static find_bands(IIII)I
    .locals 2

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    double-to-float v0, v0

    if-eqz p0, :cond_0

    const p0, 0x3fa66666    # 1.3f

    mul-float v0, v0, p0

    :cond_0
    int-to-double p0, p1

    int-to-float p3, p3

    int-to-float p2, p2

    div-float/2addr p3, p2

    float-to-double p2, p3

    invoke-static {p2, p3}, Ljava/lang/Math;->log(D)D

    move-result-wide p2

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p0, p0, p2

    float-to-double p2, v0

    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, p2

    const-wide/high16 p2, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, p2

    double-to-int p0, p0

    return p0
.end method

.method public static find_initial_power(III)F
    .locals 2

    int-to-float p2, p2

    int-to-float p1, p1

    div-float/2addr p2, p1

    float-to-double p1, p2

    const/high16 v0, 0x3f800000    # 1.0f

    int-to-float p0, p0

    div-float/2addr v0, p0

    float-to-double v0, v0

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static limiter_frequency_table(Lnet/sourceforge/jaad/aac/sbr/SBR;)V
    .locals 12

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_lim:[[I

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v2, v2, v1

    aget v2, v2, v1

    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    sub-int/2addr v2, v3

    aput v2, v0, v1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_lim:[[I

    aget-object v0, v0, v1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v2, v2, v1

    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    aget v2, v2, v3

    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    sub-int/2addr v2, v3

    const/4 v3, 0x1

    aput v2, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_L:[I

    aput v3, v0, v1

    const/4 v0, 0x1

    :goto_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_e

    const/16 v2, 0x64

    new-array v2, v2, [I

    const/16 v4, 0x40

    new-array v4, v4, [I

    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    aput v5, v4, v1

    const/4 v5, 0x1

    :goto_1
    iget v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    if-gt v5, v6, :cond_0

    add-int/lit8 v6, v5, -0x1

    aget v7, v4, v6

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    aget v6, v8, v6

    add-int/2addr v7, v6

    aput v7, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_2
    iget v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    if-gt v5, v6, :cond_1

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v6, v6, v1

    aget v6, v6, v5

    aput v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    const/4 v5, 0x1

    :goto_3
    iget v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    if-ge v5, v6, :cond_2

    iget v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    add-int/2addr v6, v5

    aget v7, v4, v5

    aput v7, v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    iget v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    add-int/2addr v5, v6

    invoke-static {v2, v1, v5}, Ljava/util/Arrays;->sort([III)V

    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    iget v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v3

    if-gez v5, :cond_3

    return-void

    :cond_3
    const/4 v6, 0x1

    :goto_4
    if-gt v6, v5, :cond_c

    add-int/lit8 v7, v6, -0x1

    aget v8, v2, v7

    if-eqz v8, :cond_4

    aget v9, v2, v6

    int-to-float v9, v9

    int-to-float v10, v8

    div-float/2addr v9, v10

    goto :goto_5

    :cond_4
    const/4 v9, 0x0

    :goto_5
    sget-object v10, Lnet/sourceforge/jaad/aac/sbr/FBT;->limiterBandsCompare:[F

    add-int/lit8 v11, v0, -0x1

    aget v10, v10, v11

    cmpg-float v9, v9, v10

    if-gez v9, :cond_9

    aget v9, v2, v6

    if-eq v9, v8, :cond_b

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_6
    iget v10, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    if-gt v8, v10, :cond_6

    aget v10, v2, v6

    aget v11, v4, v8

    if-ne v10, v11, :cond_5

    const/4 v9, 0x1

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_6
    if-eqz v9, :cond_b

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_7
    iget v10, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    if-gt v8, v10, :cond_8

    aget v10, v2, v7

    aget v11, v4, v8

    if-ne v10, v11, :cond_7

    const/4 v9, 0x1

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_8
    if-eqz v9, :cond_a

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_a
    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v8, v8, v1

    iget v9, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    aget v8, v8, v9

    aput v8, v2, v7

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->noPatches:I

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    add-int/2addr v7, v8

    invoke-static {v2, v1, v7}, Ljava/util/Arrays;->sort([III)V

    :goto_8
    add-int/lit8 v5, v5, -0x1

    goto :goto_4

    :cond_b
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v7, v7, v1

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    aget v7, v7, v8

    aput v7, v2, v6

    invoke-static {v2, v1, v5}, Ljava/util/Arrays;->sort([III)V

    goto :goto_8

    :cond_c
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_L:[I

    aput v5, v4, v0

    const/4 v4, 0x0

    :goto_9
    if-gt v4, v5, :cond_d

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_lim:[[I

    aget-object v6, v6, v0

    aget v7, v2, v4

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    sub-int/2addr v7, v8

    aput v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_e
    return-void
.end method

.method public static master_frequency_table(Lnet/sourceforge/jaad/aac/sbr/SBR;IIIZ)I
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/16 v3, 0x40

    new-array v4, v3, [I

    new-array v5, v3, [I

    new-array v6, v3, [I

    new-array v7, v3, [I

    const/4 v8, 0x3

    new-array v8, v8, [I

    fill-array-data v8, :array_0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-gt v2, v1, :cond_0

    iput v9, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    return v10

    :cond_0
    add-int/lit8 v11, p3, -0x1

    aget v8, v8, v11

    int-to-float v11, v2

    int-to-float v12, v1

    div-float/2addr v11, v12

    float-to-double v13, v11

    const-wide v15, 0x4001f58e219652bdL    # 2.2449

    cmpl-double v11, v13, v15

    if-lez v11, :cond_1

    shl-int/lit8 v11, v1, 0x1

    const/4 v13, 0x1

    goto :goto_0

    :cond_1
    move v11, v2

    const/4 v13, 0x0

    :goto_0
    invoke-static {v9, v8, v1, v11}, Lnet/sourceforge/jaad/aac/sbr/FBT;->find_bands(IIII)I

    move-result v14

    mul-int/lit8 v14, v14, 0x2

    const/16 v15, 0x3f

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-gtz v14, :cond_2

    return v10

    :cond_2
    invoke-static {v14, v1, v11}, Lnet/sourceforge/jaad/aac/sbr/FBT;->find_initial_power(III)F

    move-result v16

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v15, v12, v17

    float-to-int v15, v15

    const/4 v3, 0x0

    :goto_1
    if-gt v3, v14, :cond_3

    mul-float v12, v12, v16

    add-float v10, v12, v17

    float-to-int v10, v10

    sub-int v15, v10, v15

    aput v15, v4, v3

    add-int/lit8 v3, v3, 0x1

    move v15, v10

    const/4 v10, 0x1

    goto :goto_1

    :cond_3
    invoke-static {v4, v9, v14}, Ljava/util/Arrays;->sort([III)V

    aput v1, v6, v9

    const/4 v1, 0x1

    :goto_2
    if-gt v1, v14, :cond_5

    add-int/lit8 v3, v1, -0x1

    aget v10, v6, v3

    aget v12, v4, v3

    add-int/2addr v10, v12

    aput v10, v6, v1

    aget v3, v4, v3

    if-nez v3, :cond_4

    const/4 v3, 0x1

    return v3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    if-nez v13, :cond_7

    const/4 v1, 0x0

    :goto_3
    if-gt v1, v14, :cond_6

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    aget v3, v6, v1

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    iput v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    iget v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    const/16 v2, 0x40

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    return v9

    :cond_7
    const/4 v1, 0x1

    invoke-static {v1, v8, v11, v2}, Lnet/sourceforge/jaad/aac/sbr/FBT;->find_bands(IIII)I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    const/16 v1, 0x3f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v1, v11, v2}, Lnet/sourceforge/jaad/aac/sbr/FBT;->find_initial_power(III)F

    move-result v2

    int-to-float v3, v11

    add-float v8, v3, v17

    float-to-int v8, v8

    const/4 v10, 0x0

    :goto_4
    add-int/lit8 v12, v1, -0x1

    if-gt v10, v12, :cond_8

    mul-float v3, v3, v2

    add-float v12, v3, v17

    float-to-int v12, v12

    sub-int v8, v12, v8

    aput v8, v5, v10

    add-int/lit8 v10, v10, 0x1

    move v8, v12

    goto :goto_4

    :cond_8
    aget v2, v5, v9

    add-int/lit8 v3, v14, -0x1

    aget v8, v4, v3

    if-ge v2, v8, :cond_9

    add-int/lit8 v2, v1, 0x1

    invoke-static {v5, v9, v2}, Ljava/util/Arrays;->sort([III)V

    aget v2, v4, v3

    aget v3, v5, v9

    sub-int v3, v2, v3

    aput v2, v5, v9

    aget v2, v5, v12

    sub-int/2addr v2, v3

    aput v2, v5, v12

    :cond_9
    invoke-static {v5, v9, v1}, Ljava/util/Arrays;->sort([III)V

    aput v11, v7, v9

    const/4 v3, 0x1

    :goto_5
    if-gt v3, v1, :cond_b

    add-int/lit8 v2, v3, -0x1

    aget v4, v7, v2

    aget v8, v5, v2

    add-int/2addr v4, v8

    aput v4, v7, v3

    aget v2, v5, v2

    if-nez v2, :cond_a

    const/4 v2, 0x1

    return v2

    :cond_a
    const/4 v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_b
    add-int/2addr v1, v14

    iput v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    iget v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    const/16 v2, 0x40

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    const/4 v1, 0x0

    :goto_6
    if-gt v1, v14, :cond_c

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    aget v3, v6, v1

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_c
    add-int/lit8 v1, v14, 0x1

    :goto_7
    iget v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    if-gt v1, v2, :cond_d

    iget-object v2, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    sub-int v3, v1, v14

    aget v3, v7, v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_d
    return v9

    nop

    :array_0
    .array-data 4
        0x6
        0x5
        0x4
    .end array-data
.end method

.method public static master_frequency_table_fs0(Lnet/sourceforge/jaad/aac/sbr/SBR;IIZ)I
    .locals 7

    const/16 v0, 0x40

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt p2, p1, :cond_0

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    return v3

    :cond_0
    const/4 v4, 0x2

    if-eqz p3, :cond_1

    const/4 v5, 0x2

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    :goto_0
    if-eqz p3, :cond_2

    sub-int p3, p2, p1

    add-int/2addr p3, v4

    shr-int/2addr p3, v4

    goto :goto_1

    :cond_2
    sub-int p3, p2, p1

    shr-int/2addr p3, v3

    :goto_1
    shl-int/2addr p3, v3

    const/16 v4, 0x3f

    invoke-static {p3, v4}, Ljava/lang/Math;->min(II)I

    move-result p3

    if-gtz p3, :cond_3

    return v3

    :cond_3
    mul-int v4, p3, v5

    add-int/2addr v4, p1

    sub-int/2addr p2, v4

    const/4 v4, 0x0

    :goto_2
    if-ge v4, p3, :cond_4

    aput v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    if-eqz p2, :cond_7

    if-lez p2, :cond_5

    const/4 v4, -0x1

    goto :goto_3

    :cond_5
    const/4 v4, 0x1

    :goto_3
    if-lez p2, :cond_6

    add-int/lit8 v5, p3, -0x1

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    if-eqz p2, :cond_7

    aget v6, v1, v5

    sub-int/2addr v6, v4

    aput v6, v1, v5

    add-int/2addr v5, v4

    add-int/2addr p2, v4

    goto :goto_4

    :cond_7
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    aput p1, p2, v2

    :goto_5
    if-gt v3, p3, :cond_8

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    add-int/lit8 v4, v3, -0x1

    aget p2, p2, v4

    aget v4, v1, v4

    add-int/2addr p2, v4

    aput p2, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_8
    iput p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_master:I

    return v2
.end method

.method public static qmf_start_channel(IILnet/sourceforge/jaad/aac/SampleFrequency;)I
    .locals 2

    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/FBT;->startMinTable:[I

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v1

    aget v0, v0, v1

    sget-object v1, Lnet/sourceforge/jaad/aac/sbr/FBT;->offsetIndexTable:[I

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result p2

    aget p2, v1, p2

    if-eqz p1, :cond_0

    sget-object p1, Lnet/sourceforge/jaad/aac/sbr/FBT;->OFFSET:[[I

    aget-object p1, p1, p2

    aget p0, p1, p0

    :goto_0
    add-int/2addr v0, p0

    return v0

    :cond_0
    sget-object p1, Lnet/sourceforge/jaad/aac/sbr/FBT;->OFFSET:[[I

    const/4 p2, 0x6

    aget-object p1, p1, p2

    aget p0, p1, p0

    goto :goto_0
.end method

.method public static qmf_stop_channel(ILnet/sourceforge/jaad/aac/SampleFrequency;I)I
    .locals 2

    const/16 v0, 0xf

    const/16 v1, 0x40

    if-ne p0, v0, :cond_0

    mul-int/lit8 p2, p2, 0x3

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_0
    const/16 v0, 0xe

    if-ne p0, v0, :cond_1

    mul-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_1
    sget-object p2, Lnet/sourceforge/jaad/aac/sbr/FBT;->stopMinTable:[I

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result v0

    aget p2, p2, v0

    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/FBT;->STOP_OFFSET_TABLE:[[I

    invoke-virtual {p1}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getIndex()I

    move-result p1

    aget-object p1, v0, p1

    const/16 v0, 0xd

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    aget p0, p1, p0

    add-int/2addr p2, p0

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method
