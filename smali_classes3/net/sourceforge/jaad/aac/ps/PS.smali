.class public Lnet/sourceforge/jaad/aac/ps/PS;
.super Ljava/lang/Object;
.source "PS.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/ps/PSConstants;
.implements Lnet/sourceforge/jaad/aac/ps/PSTables;
.implements Lnet/sourceforge/jaad/aac/ps/PSHuffmanTables;


# instance fields
.field P_PeakDecayNrg:[F

.field P_SmoothPeakDecayDiffNrg_prev:[F

.field P_prev:[F

.field alpha_decay:F

.field alpha_smooth:F

.field border_position:[I

.field decay_cutoff:I

.field delay_D:[I

.field delay_Qmf:[[[F

.field delay_Qmf_ser:[[[[F

.field delay_SubQmf:[[[F

.field delay_SubQmf_ser:[[[[F

.field delay_buf_index_delay:[I

.field delay_buf_index_ser:[I

.field enable_ext:Z

.field enable_icc:Z

.field enable_iid:Z

.field enable_ipdopd:Z

.field frame_class:I

.field group_border:[I

.field h11_prev:[[F

.field h12_prev:[[F

.field h21_prev:[[F

.field h22_prev:[[F

.field public header_read:Z

.field hyb:Lnet/sourceforge/jaad/aac/ps/PSFilterbank;

.field icc_dt:[Z

.field icc_index:[[I

.field icc_index_prev:[I

.field icc_mode:I

.field iid_dt:[Z

.field iid_index:[[I

.field iid_index_prev:[I

.field iid_mode:I

.field ipd_dt:[Z

.field ipd_index:[[I

.field ipd_index_1:[I

.field ipd_index_2:[I

.field ipd_index_prev:[I

.field ipd_mode:I

.field ipd_prev:[[[F

.field map_group2bk:[I

.field nr_allpass_bands:I

.field nr_icc_par:I

.field nr_iid_par:I

.field nr_ipdopd_par:I

.field nr_par_bands:I

.field numTimeSlotsRate:I

.field num_env:I

.field num_groups:I

.field num_hybrid_groups:I

.field num_sample_delay_ser:[I

.field opd_dt:[Z

.field opd_index:[[I

.field opd_index_1:[I

.field opd_index_2:[I

.field opd_index_prev:[I

.field opd_prev:[[[F

.field phase_hist:I

.field ps_data_available:I

.field saved_delay:I

.field use34hybrid_bands:Z


# direct methods
.method public constructor <init>(Lnet/sourceforge/jaad/aac/SampleFrequency;I)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x6

    new-array p1, p1, [I

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    const/4 p1, 0x5

    new-array v0, p1, [Z

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_dt:[Z

    new-array v0, p1, [Z

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_dt:[Z

    new-array v0, p1, [Z

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_dt:[Z

    new-array p1, p1, [Z

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_dt:[Z

    const/16 p1, 0x22

    new-array v0, p1, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index_prev:[I

    new-array v0, p1, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index_prev:[I

    const/16 v0, 0x11

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index_prev:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index_prev:[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index_1:[I

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index_1:[I

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index_2:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index_2:[I

    const/4 v0, 0x3

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_ser:[I

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_sample_delay_ser:[I

    const/16 v2, 0x40

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_D:[I

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_delay:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_4

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_Qmf:[[[F

    new-array v3, v0, [I

    fill-array-data v3, :array_5

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_SubQmf:[[[F

    const/4 v3, 0x4

    new-array v4, v3, [I

    fill-array-data v4, :array_6

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[[F

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_Qmf_ser:[[[[F

    new-array v3, v3, [I

    fill-array-data v3, :array_7

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[[F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_SubQmf_ser:[[[[F

    new-array v3, p1, [F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->P_PeakDecayNrg:[F

    new-array v3, p1, [F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->P_prev:[F

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->P_SmoothPeakDecayDiffNrg_prev:[F

    new-array p1, v1, [I

    fill-array-data p1, :array_8

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->h11_prev:[[F

    new-array p1, v1, [I

    fill-array-data p1, :array_9

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->h12_prev:[[F

    new-array p1, v1, [I

    fill-array-data p1, :array_a

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->h21_prev:[[F

    new-array p1, v1, [I

    fill-array-data p1, :array_b

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->h22_prev:[[F

    new-array p1, v0, [I

    fill-array-data p1, :array_c

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_prev:[[[F

    new-array p1, v0, [I

    fill-array-data p1, :array_d

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_prev:[[[F

    new-instance p1, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;

    invoke-direct {p1, p2}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;-><init>(I)V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->hyb:Lnet/sourceforge/jaad/aac/ps/PSFilterbank;

    iput p2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    const/4 p1, 0x0

    iput p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ps_data_available:I

    iput p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->saved_delay:I

    const/4 p2, 0x0

    :goto_0
    if-ge p2, v2, :cond_0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_delay:[I

    aput p1, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_1
    if-ge p2, v0, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_ser:[I

    aput p1, v1, p2

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_sample_delay_ser:[I

    sget-object v3, Lnet/sourceforge/jaad/aac/ps/PS;->delay_length_d:[I

    aget v3, v3, p2

    aput v3, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    const/16 p2, 0x16

    iput p2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_allpass_bands:I

    const p2, 0x3f4413e1

    iput p2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->alpha_decay:F

    const/high16 p2, 0x3e800000    # 0.25f

    iput p2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->alpha_smooth:F

    const/4 p2, 0x0

    :goto_2
    const/16 v0, 0x23

    if-ge p2, v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_D:[I

    const/16 v1, 0xe

    aput v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_2
    :goto_3
    const/4 p2, 0x1

    if-ge v0, v2, :cond_3

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_D:[I

    aput p2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_4
    const/16 v1, 0x32

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->h11_prev:[[F

    aget-object v1, v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v1, p1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->h12_prev:[[F

    aget-object v3, v3, v0

    aput v2, v3, p2

    aput v2, v1, p1

    aput v2, v3, p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_4
    iput p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->phase_hist:I

    const/4 v0, 0x0

    :goto_5
    const/16 v1, 0x14

    if-ge v0, v1, :cond_5

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_prev:[[[F

    aget-object v1, v1, v0

    aget-object v2, v1, p1

    const/4 v3, 0x0

    aput v3, v2, p1

    aput v3, v2, p2

    aget-object v1, v1, p2

    aput v3, v1, p1

    aput v3, v1, p2

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_prev:[[[F

    aget-object v1, v1, v0

    aget-object v2, v1, p1

    aput v3, v2, p1

    aput v3, v2, p2

    aget-object v1, v1, p2

    aput v3, v1, p1

    aput v3, v1, p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_5
    return-void

    nop

    :array_0
    .array-data 4
        0x5
        0x22
    .end array-data

    :array_1
    .array-data 4
        0x5
        0x22
    .end array-data

    :array_2
    .array-data 4
        0x5
        0x11
    .end array-data

    :array_3
    .array-data 4
        0x5
        0x11
    .end array-data

    :array_4
    .array-data 4
        0xe
        0x40
        0x2
    .end array-data

    :array_5
    .array-data 4
        0x2
        0x20
        0x2
    .end array-data

    :array_6
    .array-data 4
        0x3
        0x5
        0x40
        0x2
    .end array-data

    :array_7
    .array-data 4
        0x3
        0x5
        0x20
        0x2
    .end array-data

    :array_8
    .array-data 4
        0x32
        0x2
    .end array-data

    :array_9
    .array-data 4
        0x32
        0x2
    .end array-data

    :array_a
    .array-data 4
        0x32
        0x2
    .end array-data

    :array_b
    .array-data 4
        0x32
        0x2
    .end array-data

    :array_c
    .array-data 4
        0x14
        0x2
        0x2
    .end array-data

    :array_d
    .array-data 4
        0x14
        0x2
        0x2
    .end array-data
.end method

.method private delta_clip(III)I
    .locals 0

    if-ge p1, p2, :cond_0

    return p2

    :cond_0
    if-le p1, p3, :cond_1

    return p3

    :cond_1
    return p1
.end method

.method private delta_decode(Z[I[IZIIII)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    if-nez p4, :cond_0

    aget p1, p2, v0

    add-int/2addr p1, v0

    aput p1, p2, v0

    invoke-direct {p0, p1, p7, p8}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_clip(III)I

    move-result p1

    aput p1, p2, v0

    const/4 p1, 0x1

    :goto_0
    if-ge p1, p5, :cond_2

    add-int/lit8 p3, p1, -0x1

    aget p3, p2, p3

    aget p4, p2, p1

    add-int/2addr p3, p4

    aput p3, p2, p1

    invoke-direct {p0, p3, p7, p8}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_clip(III)I

    move-result p3

    aput p3, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v0, p5, :cond_2

    mul-int p1, v0, p6

    aget p1, p3, p1

    aget p4, p2, v0

    add-int/2addr p1, p4

    aput p1, p2, v0

    invoke-direct {p0, p1, p7, p8}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_clip(III)I

    move-result p1

    aput p1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_2
    if-ge p1, p5, :cond_2

    aput v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_2
    const/4 p1, 0x2

    if-ne p6, p1, :cond_3

    shl-int/lit8 p1, p5, 0x1

    sub-int/2addr p1, v1

    :goto_3
    if-lez p1, :cond_3

    shr-int/lit8 p3, p1, 0x1

    aget p3, p2, p3

    aput p3, p2, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_3

    :cond_3
    return-void
.end method

.method private delta_modulo_decode(Z[I[IZIII)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    if-nez p4, :cond_0

    aget p1, p2, v1

    add-int/2addr p1, v1

    aput p1, p2, v1

    and-int/2addr p1, p7

    aput p1, p2, v1

    const/4 p1, 0x1

    :goto_0
    if-ge p1, p5, :cond_2

    add-int/lit8 p3, p1, -0x1

    aget p3, p2, p3

    aget p4, p2, p1

    add-int/2addr p3, p4

    aput p3, p2, p1

    and-int/2addr p3, p7

    aput p3, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_1
    if-ge p1, p5, :cond_2

    mul-int p4, p1, p6

    aget p4, p3, p4

    aget v2, p2, p1

    add-int/2addr p4, v2

    aput p4, p2, p1

    and-int/2addr p4, p7

    aput p4, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_2
    if-ge p1, p5, :cond_2

    aput v1, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_2
    const/4 p1, 0x2

    if-ne p6, p1, :cond_3

    aput v1, p2, v1

    shl-int/lit8 p1, p5, 0x1

    sub-int/2addr p1, v0

    :goto_3
    if-lez p1, :cond_3

    shr-int/lit8 p3, p1, 0x1

    aget p3, p2, p3

    aput p3, p2, p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_3

    :cond_3
    return-void
.end method

.method private huff_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZI[[I[[I[I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    :goto_0
    if-ge v0, p3, :cond_1

    invoke-direct {p0, p1, p4}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_huff_dec(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result p2

    aput p2, p6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p5}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_huff_dec(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result p2

    aput p2, p6, v0

    const/4 p2, 0x1

    :goto_1
    if-ge p2, p3, :cond_1

    invoke-direct {p0, p1, p5}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_huff_dec(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result p4

    aput p4, p6, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private magnitude_c([F)F
    .locals 2

    const/4 v0, 0x0

    aget v0, p1, v0

    mul-float v0, v0, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private map20indexto34([II)V
    .locals 3

    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget v2, p1, v1

    add-int/2addr v0, v2

    const/4 v2, 0x2

    div-int/2addr v0, v2

    aput v0, p1, v1

    aput v0, p1, v2

    const/4 v1, 0x3

    aput v0, p1, v1

    add-int v1, v0, v0

    div-int/2addr v1, v2

    const/4 v2, 0x4

    aput v1, p1, v2

    const/4 v2, 0x5

    aput v0, p1, v2

    const/4 v2, 0x6

    aput v1, p1, v2

    const/4 v2, 0x7

    aput v1, p1, v2

    const/16 v2, 0x8

    aput v0, p1, v2

    const/16 v2, 0x9

    aput v0, p1, v2

    const/16 v2, 0xa

    aput v1, p1, v2

    const/16 v2, 0xb

    aput v1, p1, v2

    const/16 v2, 0xc

    aput v0, p1, v2

    const/16 v2, 0xd

    aput v0, p1, v2

    const/16 v2, 0xe

    aput v0, p1, v2

    const/16 v2, 0xf

    aput v0, p1, v2

    const/16 v2, 0x10

    aput v1, p1, v2

    const/16 v2, 0x22

    if-ne p2, v2, :cond_0

    const/16 p2, 0x11

    aput v1, p1, p2

    const/16 p2, 0x12

    aput v0, p1, p2

    const/16 p2, 0x13

    aput v0, p1, p2

    const/16 p2, 0x14

    aput v0, p1, p2

    const/16 p2, 0x15

    aput v0, p1, p2

    const/16 p2, 0x16

    aput v0, p1, p2

    const/16 p2, 0x17

    aput v0, p1, p2

    const/16 p2, 0x18

    aput v1, p1, p2

    const/16 p2, 0x19

    aput v1, p1, p2

    const/16 p2, 0x1a

    aput v1, p1, p2

    const/16 p2, 0x1b

    aput v1, p1, p2

    const/16 p2, 0x1c

    aput v0, p1, p2

    const/16 p2, 0x1d

    aput v0, p1, p2

    const/16 p2, 0x1e

    aput v0, p1, p2

    const/16 p2, 0x1f

    aput v0, p1, p2

    const/16 p2, 0x20

    aput v0, p1, p2

    const/16 p2, 0x21

    aput v0, p1, p2

    :cond_0
    return-void
.end method

.method private ps_data_decode()V
    .locals 18

    move-object/from16 v9, p0

    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ps_data_available:I

    const/4 v10, 0x0

    if-nez v0, :cond_0

    iput v10, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    :cond_0
    const/4 v11, 0x0

    :goto_0
    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-ge v11, v0, :cond_7

    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    const/4 v14, 0x3

    if-ge v0, v14, :cond_1

    const/4 v1, 0x7

    const/4 v8, 0x7

    goto :goto_1

    :cond_1
    const/16 v1, 0xf

    const/16 v8, 0xf

    :goto_1
    if-nez v11, :cond_2

    iget-object v1, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index_prev:[I

    iget-object v2, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index_prev:[I

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index_prev:[I

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index_prev:[I

    move-object v15, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    goto :goto_2

    :cond_2
    iget-object v1, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    add-int/lit8 v2, v11, -0x1

    aget-object v1, v1, v2

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v3, v3, v2

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v4, v4, v2

    iget-object v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v2, v5, v2

    move-object/from16 v17, v2

    move-object v15, v3

    move-object/from16 v16, v4

    :goto_2
    move-object v3, v1

    iget-boolean v1, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_iid:Z

    iget-object v2, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v2, v2, v11

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_dt:[Z

    aget-boolean v4, v4, v11

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->nr_iid_par:I

    if-eqz v0, :cond_4

    if-ne v0, v14, :cond_3

    goto :goto_3

    :cond_3
    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v6, 0x2

    :goto_4
    neg-int v7, v8

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_decode(Z[I[IZIIII)V

    iget-boolean v1, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_icc:Z

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v2, v0, v11

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_dt:[Z

    aget-boolean v4, v0, v11

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->nr_icc_par:I

    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_mode:I

    if-eqz v0, :cond_6

    if-ne v0, v14, :cond_5

    goto :goto_5

    :cond_5
    const/4 v6, 0x1

    goto :goto_6

    :cond_6
    :goto_5
    const/4 v6, 0x2

    :goto_6
    const/4 v7, 0x0

    const/4 v8, 0x7

    move-object/from16 v0, p0

    move-object v3, v15

    invoke-direct/range {v0 .. v8}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_decode(Z[I[IZIIII)V

    iget-boolean v1, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v2, v0, v11

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_dt:[Z

    aget-boolean v4, v0, v11

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par:I

    const/4 v6, 0x1

    const/4 v7, 0x7

    move-object/from16 v0, p0

    move-object/from16 v3, v16

    invoke-direct/range {v0 .. v7}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_modulo_decode(Z[I[IZIII)V

    iget-boolean v1, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v2, v0, v11

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_dt:[Z

    aget-boolean v4, v0, v11

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par:I

    move-object/from16 v0, p0

    move-object/from16 v3, v17

    invoke-direct/range {v0 .. v7}, Lnet/sourceforge/jaad/aac/ps/PS;->delta_modulo_decode(Z[I[IZIII)V

    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_0

    :cond_7
    const/16 v1, 0x11

    const/16 v2, 0x22

    if-nez v0, :cond_d

    iput v13, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    iget-boolean v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_iid:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v2, :cond_9

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v3, v3, v10

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index_prev:[I

    aget v4, v4, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_8
    const/4 v0, 0x0

    :goto_8
    if-ge v0, v2, :cond_9

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v3, v3, v10

    aput v10, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_9
    iget-boolean v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_icc:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v2, :cond_b

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v3, v3, v10

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index_prev:[I

    aget v4, v4, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_a
    const/4 v0, 0x0

    :goto_a
    if-ge v0, v2, :cond_b

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v3, v3, v10

    aput v10, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_b
    iget-boolean v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    :goto_b
    if-ge v0, v1, :cond_d

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v3, v3, v10

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index_prev:[I

    aget v4, v4, v0

    aput v4, v3, v0

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v3, v3, v10

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index_prev:[I

    aget v4, v4, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_c
    const/4 v0, 0x0

    :goto_c
    if-ge v0, v1, :cond_d

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v3, v3, v10

    aput v10, v3, v0

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v3, v3, v10

    aput v10, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_d
    const/4 v0, 0x0

    :goto_d
    if-ge v0, v2, :cond_e

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index_prev:[I

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    sub-int/2addr v5, v13

    aget-object v4, v4, v5

    aget v4, v4, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_e
    const/4 v0, 0x0

    :goto_e
    if-ge v0, v2, :cond_f

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index_prev:[I

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    sub-int/2addr v5, v13

    aget-object v4, v4, v5

    aget v4, v4, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_f
    const/4 v0, 0x0

    :goto_f
    if-ge v0, v1, :cond_10

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index_prev:[I

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    iget v5, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    add-int/lit8 v6, v5, -0x1

    aget-object v4, v4, v6

    aget v4, v4, v0

    aput v4, v3, v0

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index_prev:[I

    iget-object v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    sub-int/2addr v5, v13

    aget-object v4, v4, v5

    aget v4, v4, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_10
    iput v10, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ps_data_available:I

    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->frame_class:I

    if-nez v0, :cond_12

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    aput v10, v0, v10

    :goto_10
    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge v13, v0, :cond_11

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    iget v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    mul-int v4, v4, v13

    div-int/2addr v4, v0

    aput v4, v3, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_10

    :cond_11
    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    iget v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    aput v4, v3, v0

    goto/16 :goto_15

    :cond_12
    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    aput v10, v0, v10

    iget v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    aget v0, v0, v3

    iget v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    if-ge v0, v3, :cond_15

    const/4 v0, 0x0

    :goto_11
    if-ge v0, v2, :cond_13

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    iget v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    aget-object v5, v3, v4

    add-int/lit8 v6, v4, -0x1

    aget-object v3, v3, v6

    aget v3, v3, v0

    aput v3, v5, v0

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v5, v3, v4

    sub-int/2addr v4, v13

    aget-object v3, v3, v4

    aget v3, v3, v0

    aput v3, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_13
    const/4 v0, 0x0

    :goto_12
    if-ge v0, v1, :cond_14

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    iget v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    aget-object v5, v3, v4

    add-int/lit8 v6, v4, -0x1

    aget-object v3, v3, v6

    aget v3, v3, v0

    aput v3, v5, v0

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v5, v3, v4

    sub-int/2addr v4, v13

    aget-object v3, v3, v4

    aget v3, v3, v0

    aput v3, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_14
    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    add-int/2addr v0, v13

    iput v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    iget v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    aput v4, v3, v0

    :cond_15
    const/4 v0, 0x1

    :goto_13
    iget v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge v0, v3, :cond_18

    iget v4, v9, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    sub-int/2addr v3, v0

    sub-int/2addr v4, v3

    iget-object v3, v9, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    aget v5, v3, v0

    if-le v5, v4, :cond_16

    aput v4, v3, v0

    goto :goto_14

    :cond_16
    add-int/lit8 v4, v0, -0x1

    aget v4, v3, v4

    add-int/2addr v4, v13

    if-ge v5, v4, :cond_17

    aput v4, v3, v0

    :cond_17
    :goto_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_18
    :goto_15
    iget-boolean v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    if-eqz v0, :cond_1c

    :goto_16
    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge v10, v0, :cond_1c

    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    const/4 v3, 0x5

    if-eq v0, v12, :cond_19

    if-eq v0, v3, :cond_19

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v0, v0, v10

    invoke-direct {v9, v0, v2}, Lnet/sourceforge/jaad/aac/ps/PS;->map20indexto34([II)V

    :cond_19
    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_mode:I

    if-eq v0, v12, :cond_1a

    if-eq v0, v3, :cond_1a

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v0, v0, v10

    invoke-direct {v9, v0, v2}, Lnet/sourceforge/jaad/aac/ps/PS;->map20indexto34([II)V

    :cond_1a
    iget v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_mode:I

    if-eq v0, v12, :cond_1b

    if-eq v0, v3, :cond_1b

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v0, v0, v10

    invoke-direct {v9, v0, v1}, Lnet/sourceforge/jaad/aac/ps/PS;->map20indexto34([II)V

    iget-object v0, v9, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v0, v0, v10

    invoke-direct {v9, v0, v1}, Lnet/sourceforge/jaad/aac/ps/PS;->map20indexto34([II)V

    :cond_1b
    add-int/lit8 v10, v10, 0x1

    goto :goto_16

    :cond_1c
    return-void
.end method

.method private ps_decorrelate([[[F[[[F[[[F[[[F)V
    .locals 23

    move-object/from16 v0, p0

    const/4 v1, 0x3

    new-array v2, v1, [I

    const/4 v3, 0x2

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    new-array v5, v3, [I

    fill-array-data v5, :array_1

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[F

    new-array v6, v3, [F

    iget-boolean v7, v0, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    if-eqz v7, :cond_0

    sget-object v7, Lnet/sourceforge/jaad/aac/ps/PS;->Phi_Fract_SubQmf34:[[F

    goto :goto_0

    :cond_0
    sget-object v7, Lnet/sourceforge/jaad/aac/ps/PS;->Phi_Fract_SubQmf20:[[F

    :goto_0
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1
    const/16 v10, 0x20

    const/4 v11, 0x0

    if-ge v9, v10, :cond_2

    const/4 v10, 0x0

    :goto_2
    const/16 v12, 0x22

    if-ge v10, v12, :cond_1

    aget-object v12, v4, v9

    aput v11, v12, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    :goto_3
    iget v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_groups:I

    const/4 v12, 0x1

    if-ge v9, v10, :cond_7

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk:[I

    aget v10, v10, v9

    and-int/lit16 v10, v10, -0x1001

    iget v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v9, v13, :cond_3

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    aget v13, v13, v9

    add-int/2addr v13, v12

    goto :goto_4

    :cond_3
    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    add-int/lit8 v14, v9, 0x1

    aget v13, v13, v14

    :goto_4
    iget-object v14, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    aget v14, v14, v9

    :goto_5
    if-ge v14, v13, :cond_6

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    aget v15, v15, v8

    :goto_6
    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    iget v3, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    aget v3, v11, v3

    if-ge v15, v3, :cond_5

    iget v3, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v9, v3, :cond_4

    aget-object v3, p3, v15

    aget-object v3, v3, v14

    aget v11, v3, v8

    aput v11, v6, v8

    aget v3, v3, v12

    aput v3, v6, v12

    goto :goto_7

    :cond_4
    aget-object v3, p1, v15

    aget-object v3, v3, v14

    aget v11, v3, v8

    aput v11, v6, v8

    aget v3, v3, v12

    aput v3, v6, v12

    :goto_7
    aget-object v3, v4, v15

    aget v11, v3, v10

    aget v16, v6, v8

    mul-float v16, v16, v16

    aget v17, v6, v12

    mul-float v17, v17, v17

    add-float v16, v16, v17

    add-float v11, v11, v16

    aput v11, v3, v10

    add-int/lit8 v15, v15, 0x1

    const/4 v3, 0x2

    goto :goto_6

    :cond_5
    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x2

    const/4 v11, 0x0

    goto :goto_5

    :cond_6
    add-int/lit8 v9, v9, 0x1

    const/4 v3, 0x2

    const/4 v11, 0x0

    goto :goto_3

    :cond_7
    const/4 v3, 0x0

    :goto_8
    iget v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_par_bands:I

    const/high16 v10, 0x3f800000    # 1.0f

    if-ge v3, v9, :cond_b

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    aget v9, v9, v8

    :goto_9
    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    iget v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    aget v11, v11, v13

    if-ge v9, v11, :cond_a

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->P_PeakDecayNrg:[F

    aget v13, v11, v3

    iget v14, v0, Lnet/sourceforge/jaad/aac/ps/PS;->alpha_decay:F

    mul-float v13, v13, v14

    aput v13, v11, v3

    aget-object v14, v4, v9

    aget v15, v14, v3

    cmpg-float v13, v13, v15

    if-gez v13, :cond_8

    aput v15, v11, v3

    :cond_8
    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->P_SmoothPeakDecayDiffNrg_prev:[F

    aget v15, v13, v3

    aget v11, v11, v3

    aget v16, v14, v3

    sub-float v11, v11, v16

    sub-float/2addr v11, v15

    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->alpha_smooth:F

    mul-float v11, v11, v8

    add-float/2addr v15, v11

    aput v15, v13, v3

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->P_prev:[F

    aget v13, v11, v3

    aget v14, v14, v3

    sub-float/2addr v14, v13

    mul-float v14, v14, v8

    add-float/2addr v13, v14

    aput v13, v11, v3

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v15, v15, v8

    cmpg-float v8, v15, v13

    if-gtz v8, :cond_9

    aget-object v8, v5, v9

    aput v10, v8, v3

    goto :goto_a

    :cond_9
    aget-object v8, v5, v9

    div-float/2addr v13, v15

    aput v13, v8, v3

    :goto_a
    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    goto :goto_9

    :cond_a
    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x0

    goto :goto_8

    :cond_b
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_b
    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_groups:I

    if-ge v3, v8, :cond_20

    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v3, v8, :cond_c

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    aget v8, v8, v3

    add-int/2addr v8, v12

    goto :goto_c

    :cond_c
    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    add-int/lit8 v9, v3, 0x1

    aget v8, v8, v9

    :goto_c
    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    aget v9, v9, v3

    :goto_d
    if-ge v9, v8, :cond_1f

    new-array v4, v1, [F

    iget v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-lt v3, v11, :cond_f

    iget v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->decay_cutoff:I

    if-gt v9, v11, :cond_d

    goto :goto_e

    :cond_d
    sub-int/2addr v11, v9

    const/16 v13, -0x14

    if-gt v11, v13, :cond_e

    const/4 v11, 0x0

    goto :goto_f

    :cond_e
    const v13, 0x3d4ccccd    # 0.05f

    int-to-float v11, v11

    mul-float v11, v11, v13

    add-float/2addr v11, v10

    goto :goto_f

    :cond_f
    :goto_e
    const/high16 v11, 0x3f800000    # 1.0f

    :goto_f
    const/4 v13, 0x0

    :goto_10
    if-ge v13, v1, :cond_10

    sget-object v14, Lnet/sourceforge/jaad/aac/ps/PS;->filter_a:[F

    aget v14, v14, v13

    mul-float v14, v14, v11

    aput v14, v4, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_10

    :cond_10
    iget v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->saved_delay:I

    const/4 v13, 0x0

    :goto_11
    if-ge v13, v1, :cond_11

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_ser:[I

    aget v14, v14, v13

    aput v14, v2, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_11

    :cond_11
    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    const/4 v14, 0x0

    aget v13, v13, v14

    :goto_12
    iget-object v14, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    iget v15, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    aget v14, v14, v15

    if-ge v13, v14, :cond_1e

    const/4 v14, 0x2

    new-array v15, v14, [F

    new-array v10, v14, [F

    new-array v1, v14, [F

    iget v14, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v3, v14, :cond_12

    aget-object v18, p3, v13

    aget-object v18, v18, v9

    const/16 v16, 0x0

    aget v19, v18, v16

    aput v19, v6, v16

    aget v18, v18, v12

    aput v18, v6, v12

    goto :goto_13

    :cond_12
    const/16 v16, 0x0

    aget-object v18, p1, v13

    aget-object v18, v18, v9

    aget v19, v18, v16

    aput v19, v6, v16

    aget v18, v18, v12

    aput v18, v6, v12

    :goto_13
    iget v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_allpass_bands:I

    if-le v9, v12, :cond_13

    if-lt v3, v14, :cond_13

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_Qmf:[[[F

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_delay:[I

    aget v12, v12, v9

    aget-object v10, v10, v12

    aget-object v10, v10, v9

    const/4 v12, 0x0

    aget v14, v10, v12

    aput v14, v15, v12

    const/16 v18, 0x1

    aget v16, v10, v18

    aput v16, v15, v18

    aput v14, v1, v12

    aput v16, v1, v18

    aget v14, v6, v12

    aput v14, v10, v12

    aget v14, v6, v18

    aput v14, v10, v18

    move-object/from16 v20, v4

    move/from16 v19, v8

    goto/16 :goto_18

    :cond_13
    const/16 v18, 0x1

    move/from16 v19, v8

    const/4 v12, 0x2

    new-array v8, v12, [F

    if-ge v3, v14, :cond_14

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_SubQmf:[[[F

    aget-object v12, v12, v11

    aget-object v12, v12, v9

    const/4 v14, 0x0

    aget v16, v12, v14

    aput v16, v10, v14

    aget v16, v12, v18

    aput v16, v10, v18

    aget v16, v6, v14

    aput v16, v12, v14

    aget v16, v6, v18

    aput v16, v12, v18

    aget-object v12, v7, v9

    aget v16, v12, v14

    aput v16, v8, v14

    aget v12, v12, v18

    aput v12, v8, v18

    goto :goto_14

    :cond_14
    const/4 v14, 0x0

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_Qmf:[[[F

    aget-object v12, v12, v11

    aget-object v12, v12, v9

    aget v16, v12, v14

    aput v16, v10, v14

    aget v16, v12, v18

    aput v16, v10, v18

    aget v16, v6, v14

    aput v16, v12, v14

    aget v16, v6, v18

    aput v16, v12, v18

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Phi_Fract_Qmf:[[F

    aget-object v12, v12, v9

    aget v12, v12, v14

    aput v12, v8, v14

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Phi_Fract_Qmf:[[F

    aget-object v12, v12, v9

    aget v12, v12, v18

    aput v12, v8, v18

    :goto_14
    aget v12, v15, v14

    aget v16, v8, v14

    mul-float v12, v12, v16

    aget v16, v10, v18

    aget v20, v8, v18

    mul-float v21, v16, v20

    add-float v12, v12, v21

    aput v12, v15, v14

    aget v8, v8, v14

    mul-float v16, v16, v8

    aget v8, v10, v14

    mul-float v8, v8, v20

    sub-float v8, v16, v8

    aput v8, v15, v18

    aput v12, v1, v14

    aput v8, v1, v18

    const/4 v8, 0x0

    :goto_15
    const/4 v12, 0x3

    if-ge v8, v12, :cond_18

    const/4 v12, 0x2

    new-array v14, v12, [F

    iget v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v3, v12, :cond_16

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_SubQmf_ser:[[[[F

    aget-object v12, v12, v8

    aget v20, v2, v8

    aget-object v12, v12, v20

    aget-object v12, v12, v9

    const/16 v16, 0x0

    aget v20, v12, v16

    aput v20, v10, v16

    const/16 v18, 0x1

    aget v12, v12, v18

    aput v12, v10, v18

    iget-boolean v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    if-eqz v12, :cond_15

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Q_Fract_allpass_SubQmf34:[[[F

    aget-object v12, v12, v9

    aget-object v12, v12, v8

    aget v12, v12, v16

    aput v12, v14, v16

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Q_Fract_allpass_SubQmf34:[[[F

    aget-object v12, v12, v9

    aget-object v12, v12, v8

    aget v12, v12, v18

    aput v12, v14, v18

    goto :goto_16

    :cond_15
    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Q_Fract_allpass_SubQmf20:[[[F

    aget-object v12, v12, v9

    aget-object v12, v12, v8

    aget v12, v12, v16

    aput v12, v14, v16

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Q_Fract_allpass_SubQmf20:[[[F

    aget-object v12, v12, v9

    aget-object v12, v12, v8

    aget v12, v12, v18

    aput v12, v14, v18

    const/16 v16, 0x0

    goto :goto_16

    :cond_16
    const/16 v18, 0x1

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_Qmf_ser:[[[[F

    aget-object v12, v12, v8

    aget v20, v2, v8

    aget-object v12, v12, v20

    aget-object v12, v12, v9

    const/16 v16, 0x0

    aget v20, v12, v16

    aput v20, v10, v16

    aget v12, v12, v18

    aput v12, v10, v18

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Q_Fract_allpass_Qmf:[[[F

    aget-object v12, v12, v9

    aget-object v12, v12, v8

    aget v12, v12, v16

    aput v12, v14, v16

    sget-object v12, Lnet/sourceforge/jaad/aac/ps/PS;->Q_Fract_allpass_Qmf:[[[F

    aget-object v12, v12, v9

    aget-object v12, v12, v8

    aget v12, v12, v18

    aput v12, v14, v18

    :goto_16
    aget v12, v10, v16

    aget v20, v14, v16

    mul-float v12, v12, v20

    aget v20, v10, v18

    aget v21, v14, v18

    mul-float v22, v20, v21

    add-float v12, v12, v22

    aput v12, v15, v16

    aget v14, v14, v16

    mul-float v20, v20, v14

    aget v14, v10, v16

    mul-float v14, v14, v21

    sub-float v20, v20, v14

    aput v20, v15, v18

    aget v14, v4, v8

    aget v21, v1, v16

    mul-float v14, v14, v21

    neg-float v14, v14

    add-float/2addr v12, v14

    aput v12, v15, v16

    aget v14, v4, v8

    aget v21, v1, v18

    mul-float v14, v14, v21

    neg-float v14, v14

    add-float v20, v20, v14

    aput v20, v15, v18

    aget v14, v1, v16

    aget v21, v4, v8

    mul-float v21, v21, v12

    add-float v14, v14, v21

    aget v12, v1, v18

    aget v21, v4, v8

    mul-float v21, v21, v20

    add-float v12, v12, v21

    move-object/from16 v20, v4

    iget v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v3, v4, :cond_17

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_SubQmf_ser:[[[[F

    aget-object v4, v4, v8

    aget v21, v2, v8

    aget-object v4, v4, v21

    aget-object v4, v4, v9

    const/16 v16, 0x0

    aput v14, v4, v16

    const/16 v18, 0x1

    aput v12, v4, v18

    goto :goto_17

    :cond_17
    const/16 v16, 0x0

    const/16 v18, 0x1

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_Qmf_ser:[[[[F

    aget-object v4, v4, v8

    aget v21, v2, v8

    aget-object v4, v4, v21

    aget-object v4, v4, v9

    aput v14, v4, v16

    aput v12, v4, v18

    :goto_17
    aget v4, v15, v16

    aput v4, v1, v16

    aget v4, v15, v18

    aput v4, v1, v18

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v20

    goto/16 :goto_15

    :cond_18
    move-object/from16 v20, v4

    :goto_18
    iget-object v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk:[I

    aget v4, v4, v3

    and-int/lit16 v4, v4, -0x1001

    aget-object v8, v5, v13

    aget v10, v8, v4

    const/4 v12, 0x0

    aget v14, v1, v12

    mul-float v10, v10, v14

    aput v10, v1, v12

    aget v4, v8, v4

    const/4 v8, 0x1

    aget v14, v1, v8

    mul-float v4, v4, v14

    aput v4, v1, v8

    iget v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    if-ge v3, v1, :cond_19

    aget-object v14, p4, v13

    aget-object v14, v14, v9

    aput v10, v14, v12

    aput v4, v14, v8

    goto :goto_19

    :cond_19
    aget-object v14, p2, v13

    aget-object v14, v14, v9

    aput v10, v14, v12

    aput v4, v14, v8

    :goto_19
    add-int/lit8 v4, v11, 0x1

    const/4 v8, 0x2

    if-lt v4, v8, :cond_1a

    const/4 v11, 0x0

    goto :goto_1a

    :cond_1a
    move v11, v4

    :goto_1a
    iget v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_allpass_bands:I

    if-le v9, v4, :cond_1b

    if-lt v3, v1, :cond_1b

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_delay:[I

    aget v4, v1, v9

    const/4 v10, 0x1

    add-int/2addr v4, v10

    aput v4, v1, v9

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_D:[I

    aget v10, v10, v9

    if-lt v4, v10, :cond_1b

    const/4 v4, 0x0

    aput v4, v1, v9

    :cond_1b
    const/4 v1, 0x3

    const/4 v14, 0x0

    :goto_1b
    if-ge v14, v1, :cond_1d

    aget v1, v2, v14

    const/4 v10, 0x1

    add-int/2addr v1, v10

    aput v1, v2, v14

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_sample_delay_ser:[I

    aget v4, v4, v14

    if-lt v1, v4, :cond_1c

    const/4 v1, 0x0

    aput v1, v2, v14

    goto :goto_1c

    :cond_1c
    const/4 v1, 0x0

    :goto_1c
    add-int/lit8 v14, v14, 0x1

    const/4 v1, 0x3

    goto :goto_1b

    :cond_1d
    const/4 v1, 0x0

    const/4 v10, 0x1

    add-int/lit8 v13, v13, 0x1

    move/from16 v8, v19

    move-object/from16 v4, v20

    const/4 v1, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    goto/16 :goto_12

    :cond_1e
    move/from16 v19, v8

    const/4 v1, 0x0

    const/4 v8, 0x2

    const/4 v10, 0x1

    add-int/lit8 v9, v9, 0x1

    move v4, v11

    move/from16 v8, v19

    const/4 v1, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    goto/16 :goto_d

    :cond_1f
    const/4 v1, 0x0

    const/4 v8, 0x2

    const/4 v10, 0x1

    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x1

    goto/16 :goto_b

    :cond_20
    const/4 v1, 0x0

    iput v4, v0, Lnet/sourceforge/jaad/aac/ps/PS;->saved_delay:I

    const/4 v1, 0x3

    const/4 v8, 0x0

    :goto_1d
    if-ge v8, v1, :cond_21

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/ps/PS;->delay_buf_index_ser:[I

    aget v4, v2, v8

    aput v4, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1d

    :cond_21
    return-void

    nop

    :array_0
    .array-data 4
        0x20
        0x22
    .end array-data

    :array_1
    .array-data 4
        0x20
        0x22
    .end array-data
.end method

.method private ps_extension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;II)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result p3

    int-to-long v0, p3

    if-nez p2, :cond_1

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p2

    iput-boolean p2, p0, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    :goto_0
    iget p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge p2, p3, :cond_0

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_dt:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    aput-boolean v2, p3, p2

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_dt:[Z

    aget-boolean v4, p3, p2

    iget v5, p0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par:I

    sget-object v6, Lnet/sourceforge/jaad/aac/ps/PS;->t_huff_ipd:[[I

    sget-object v7, Lnet/sourceforge/jaad/aac/ps/PS;->f_huff_ipd:[[I

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v8, p3, p2

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lnet/sourceforge/jaad/aac/ps/PS;->huff_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZI[[I[[I[I)V

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_dt:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    aput-boolean v2, p3, p2

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_dt:[Z

    aget-boolean v4, p3, p2

    iget v5, p0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par:I

    sget-object v6, Lnet/sourceforge/jaad/aac/ps/PS;->t_huff_opd:[[I

    sget-object v7, Lnet/sourceforge/jaad/aac/ps/PS;->f_huff_opd:[[I

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v8, p3, p2

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lnet/sourceforge/jaad/aac/ps/PS;->huff_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZI[[I[[I[I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    :cond_1
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result p1

    int-to-long p1, p1

    sub-long/2addr p1, v0

    long-to-int p2, p1

    return p2
.end method

.method private ps_huff_dec(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ltz v0, :cond_0

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v1

    aget-object v0, p2, v0

    aget v0, v0, v1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1f

    return v0
.end method

.method private ps_mix_phase([[[F[[[F[[[F[[[F)V
    .locals 37

    move-object/from16 v0, p0

    const/4 v1, 0x2

    new-array v2, v1, [F

    new-array v3, v1, [F

    new-array v4, v1, [F

    new-array v5, v1, [F

    new-array v6, v1, [F

    new-array v7, v1, [F

    new-array v8, v1, [F

    new-array v9, v1, [F

    new-array v10, v1, [F

    new-array v11, v1, [F

    new-array v12, v1, [F

    new-array v13, v1, [F

    new-array v14, v1, [F

    new-array v15, v1, [F

    move-object/from16 v16, v9

    new-array v9, v1, [F

    move-object/from16 v17, v8

    new-array v8, v1, [F

    iget v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    move-object/from16 v18, v7

    const/4 v7, 0x3

    if-lt v1, v7, :cond_0

    sget-object v1, Lnet/sourceforge/jaad/aac/ps/PS;->sf_iid_fine:[F

    const/16 v19, 0xf

    goto :goto_0

    :cond_0
    sget-object v1, Lnet/sourceforge/jaad/aac/ps/PS;->sf_iid_normal:[F

    const/16 v19, 0x7

    :goto_0
    move-object/from16 v20, v6

    iget v6, v0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_mode:I

    if-eqz v6, :cond_2

    if-ne v6, v7, :cond_1

    goto :goto_1

    :cond_1
    iget v6, v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par:I

    goto :goto_2

    :cond_2
    :goto_1
    const/16 v6, 0xb

    :goto_2
    move-object/from16 v23, v13

    const/4 v7, 0x0

    :goto_3
    iget v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_groups:I

    if-ge v7, v13, :cond_17

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk:[I

    aget v13, v13, v7

    and-int/lit16 v13, v13, -0x1001

    move-object/from16 v24, v12

    iget v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    const/16 v25, 0x1

    if-ge v7, v12, :cond_3

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    aget v12, v12, v7

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_3
    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    add-int/lit8 v26, v7, 0x1

    aget v12, v12, v26

    :goto_4
    move-object/from16 v27, v11

    move/from16 v26, v12

    const/4 v12, 0x0

    :goto_5
    iget v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge v12, v11, :cond_16

    iget v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_mode:I

    move-object/from16 v28, v10

    const/4 v10, 0x3

    if-ge v11, v10, :cond_7

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    add-int v11, v19, v10

    aget v11, v1, v11

    sub-int v10, v19, v10

    aget v10, v1, v10

    sget-object v29, Lnet/sourceforge/jaad/aac/ps/PS;->cos_alphas:[F

    move-object/from16 v30, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v1, v1, v12

    aget v1, v1, v13

    aget v1, v29, v1

    sget-object v29, Lnet/sourceforge/jaad/aac/ps/PS;->sin_alphas:[F

    move/from16 v31, v7

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v7, v7, v12

    aget v7, v7, v13

    aget v7, v29, v7

    move-object/from16 v29, v8

    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    move-object/from16 v32, v9

    const/4 v9, 0x3

    if-lt v8, v9, :cond_5

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v8, v8, v12

    aget v8, v8, v13

    if-gez v8, :cond_4

    sget-object v8, Lnet/sourceforge/jaad/aac/ps/PS;->cos_betas_fine:[[F

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    neg-int v9, v9

    aget-object v8, v8, v9

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->sin_betas_fine:[[F

    move/from16 v33, v8

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v8, v8, v12

    aget v8, v8, v13

    neg-int v8, v8

    aget-object v8, v9, v8

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    goto :goto_6

    :cond_4
    sget-object v8, Lnet/sourceforge/jaad/aac/ps/PS;->cos_betas_fine:[[F

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget-object v8, v8, v9

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->sin_betas_fine:[[F

    move/from16 v33, v8

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v8, v8, v12

    aget v8, v8, v13

    aget-object v8, v9, v8

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    goto :goto_7

    :cond_5
    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v8, v8, v12

    aget v8, v8, v13

    if-gez v8, :cond_6

    sget-object v8, Lnet/sourceforge/jaad/aac/ps/PS;->cos_betas_normal:[[F

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    neg-int v9, v9

    aget-object v8, v8, v9

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->sin_betas_normal:[[F

    move/from16 v33, v8

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v8, v8, v12

    aget v8, v8, v13

    neg-int v8, v8

    aget-object v8, v9, v8

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    :goto_6
    neg-float v8, v8

    goto :goto_7

    :cond_6
    sget-object v8, Lnet/sourceforge/jaad/aac/ps/PS;->cos_betas_normal:[[F

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget-object v8, v8, v9

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->sin_betas_normal:[[F

    move/from16 v33, v8

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v8, v8, v12

    aget v8, v8, v13

    aget-object v8, v9, v8

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    :goto_7
    move v9, v8

    move/from16 v8, v33

    mul-float v33, v8, v1

    mul-float v34, v9, v7

    mul-float v9, v9, v1

    mul-float v8, v8, v7

    sub-float v1, v33, v34

    mul-float v1, v1, v10

    const/4 v7, 0x0

    aput v1, v2, v7

    add-float v33, v33, v34

    mul-float v33, v33, v11

    aput v33, v3, v7

    add-float v1, v9, v8

    mul-float v10, v10, v1

    aput v10, v4, v7

    sub-float/2addr v9, v8

    mul-float v11, v11, v9

    aput v11, v5, v7

    const/4 v7, 0x3

    const/16 v22, 0x0

    goto/16 :goto_9

    :cond_7
    move-object/from16 v30, v1

    move/from16 v31, v7

    move-object/from16 v29, v8

    move-object/from16 v32, v9

    iget v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    const/4 v7, 0x3

    if-lt v1, v7, :cond_8

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v1, v1, v12

    aget v1, v1, v13

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget-object v8, Lnet/sourceforge/jaad/aac/ps/PS;->sincos_alphas_B_fine:[[F

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    add-int v9, v19, v9

    aget-object v8, v8, v9

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->sincos_alphas_B_fine:[[F

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    add-int v10, v19, v10

    rsub-int/lit8 v10, v10, 0x1e

    aget-object v9, v9, v10

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    aget v9, v9, v10

    sget-object v10, Lnet/sourceforge/jaad/aac/ps/PS;->cos_gammas_fine:[[F

    aget-object v10, v10, v1

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v11, v11, v12

    aget v11, v11, v13

    aget v10, v10, v11

    sget-object v11, Lnet/sourceforge/jaad/aac/ps/PS;->sin_gammas_fine:[[F

    aget-object v1, v11, v1

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v11, v11, v12

    aget v11, v11, v13

    aget v1, v1, v11

    goto :goto_8

    :cond_8
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v1, v1, v12

    aget v1, v1, v13

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget-object v8, Lnet/sourceforge/jaad/aac/ps/PS;->sincos_alphas_B_normal:[[F

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    add-int v9, v19, v9

    aget-object v8, v8, v9

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v9, v9, v12

    aget v9, v9, v13

    aget v8, v8, v9

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->sincos_alphas_B_normal:[[F

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    add-int v10, v19, v10

    rsub-int/lit8 v10, v10, 0xe

    aget-object v9, v9, v10

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    aget v9, v9, v10

    sget-object v10, Lnet/sourceforge/jaad/aac/ps/PS;->cos_gammas_normal:[[F

    aget-object v10, v10, v1

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v11, v11, v12

    aget v11, v11, v13

    aget v10, v10, v11

    sget-object v11, Lnet/sourceforge/jaad/aac/ps/PS;->sin_gammas_normal:[[F

    aget-object v1, v11, v1

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v11, v11, v12

    aget v11, v11, v13

    aget v1, v1, v11

    :goto_8
    mul-float v11, v8, v10

    const v21, 0x3fb504f3

    mul-float v11, v11, v21

    const/16 v22, 0x0

    aput v11, v2, v22

    mul-float v10, v10, v9

    mul-float v10, v10, v21

    aput v10, v3, v22

    neg-float v8, v8

    mul-float v8, v8, v1

    mul-float v8, v8, v21

    aput v8, v4, v22

    mul-float v9, v9, v1

    mul-float v9, v9, v21

    aput v9, v5, v22

    :goto_9
    iget-boolean v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    if-eqz v1, :cond_c

    if-ge v13, v6, :cond_c

    iget v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->phase_hist:I

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_prev:[[[F

    aget-object v8, v8, v13

    aget-object v8, v8, v1

    aget v9, v8, v22

    const/high16 v10, 0x3e800000    # 0.25f

    mul-float v9, v9, v10

    aput v9, v14, v22

    aget v9, v8, v25

    mul-float v9, v9, v10

    aput v9, v14, v25

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_prev:[[[F

    aget-object v9, v9, v13

    aget-object v9, v9, v1

    aget v11, v9, v22

    mul-float v11, v11, v10

    aput v11, v15, v22

    aget v9, v9, v25

    mul-float v9, v9, v10

    aput v9, v15, v25

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipdopd_cos_tab:[F

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    aget v9, v9, v10

    aput v9, v8, v22

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_prev:[[[F

    aget-object v8, v8, v13

    aget-object v8, v8, v1

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipdopd_sin_tab:[F

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    aget v9, v9, v10

    aput v9, v8, v25

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_prev:[[[F

    aget-object v8, v8, v13

    aget-object v8, v8, v1

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipdopd_cos_tab:[F

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v10, v10, v12

    aget v10, v10, v13

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    aget v9, v9, v10

    const/4 v10, 0x0

    aput v9, v8, v10

    iget-object v8, v0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_prev:[[[F

    aget-object v8, v8, v13

    aget-object v8, v8, v1

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PS;->ipdopd_sin_tab:[F

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_index:[[I

    aget-object v11, v11, v12

    aget v11, v11, v13

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    aget v9, v9, v11

    aput v9, v8, v25

    aget v8, v14, v10

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_prev:[[[F

    aget-object v9, v9, v13

    aget-object v11, v9, v1

    aget v21, v11, v10

    add-float v8, v8, v21

    aput v8, v14, v10

    aget v8, v14, v25

    aget v11, v11, v25

    add-float/2addr v8, v11

    aput v8, v14, v25

    aget v8, v15, v10

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PS;->opd_prev:[[[F

    aget-object v11, v11, v13

    aget-object v21, v11, v1

    aget v22, v21, v10

    add-float v8, v8, v22

    aput v8, v15, v10

    aget v8, v15, v25

    aget v21, v21, v25

    add-float v8, v8, v21

    aput v8, v15, v25

    if-nez v1, :cond_9

    const/4 v1, 0x2

    :cond_9
    add-int/lit8 v1, v1, -0x1

    aget v8, v14, v10

    aget-object v9, v9, v1

    aget v21, v9, v10

    const/high16 v22, 0x3f000000    # 0.5f

    mul-float v21, v21, v22

    add-float v8, v8, v21

    aput v8, v14, v10

    aget v8, v14, v25

    aget v9, v9, v25

    mul-float v9, v9, v22

    add-float/2addr v8, v9

    aput v8, v14, v25

    aget v8, v15, v10

    aget-object v1, v11, v1

    aget v9, v1, v10

    mul-float v9, v9, v22

    add-float/2addr v8, v9

    aput v8, v15, v10

    aget v8, v15, v25

    aget v1, v1, v25

    mul-float v1, v1, v22

    add-float/2addr v8, v1

    aput v8, v15, v25

    invoke-direct {v0, v15}, Lnet/sourceforge/jaad/aac/ps/PS;->magnitude_c([F)F

    move-result v1

    invoke-direct {v0, v14}, Lnet/sourceforge/jaad/aac/ps/PS;->magnitude_c([F)F

    move-result v8

    const/4 v9, 0x0

    cmpl-float v11, v1, v9

    if-eqz v11, :cond_a

    aget v11, v15, v10

    div-float/2addr v11, v1

    aput v11, v32, v10

    aget v11, v15, v25

    div-float/2addr v11, v1

    aput v11, v32, v25

    goto :goto_a

    :cond_a
    aput v9, v32, v10

    aput v9, v32, v25

    :goto_a
    mul-float v1, v1, v8

    cmpl-float v8, v1, v9

    if-eqz v8, :cond_b

    aget v8, v15, v10

    aget v9, v14, v10

    mul-float v11, v8, v9

    aget v21, v15, v25

    aget v22, v14, v25

    mul-float v33, v21, v22

    add-float v11, v11, v33

    mul-float v21, v21, v9

    mul-float v8, v8, v22

    sub-float v21, v21, v8

    div-float/2addr v11, v1

    aput v11, v29, v10

    div-float v21, v21, v1

    aput v21, v29, v25

    goto :goto_b

    :cond_b
    aput v9, v29, v10

    aput v9, v29, v25

    :goto_b
    aget v1, v2, v10

    aget v8, v32, v25

    mul-float v8, v8, v1

    aput v8, v2, v25

    aget v8, v3, v10

    aget v9, v29, v25

    mul-float v8, v8, v9

    aput v8, v3, v25

    aget v8, v4, v10

    aget v9, v32, v25

    mul-float v8, v8, v9

    aput v8, v4, v25

    aget v8, v5, v10

    aget v9, v29, v25

    mul-float v8, v8, v9

    aput v8, v5, v25

    aget v8, v32, v10

    mul-float v1, v1, v8

    aput v1, v2, v10

    aget v1, v3, v10

    aget v8, v29, v10

    mul-float v1, v1, v8

    aput v1, v3, v10

    aget v1, v4, v10

    aget v8, v32, v10

    mul-float v1, v1, v8

    aput v1, v4, v10

    aget v1, v5, v10

    aget v8, v29, v10

    mul-float v1, v1, v8

    aput v1, v5, v10

    goto :goto_c

    :cond_c
    const/4 v10, 0x0

    :goto_c
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    add-int/lit8 v8, v12, 0x1

    aget v9, v1, v8

    aget v1, v1, v12

    sub-int/2addr v9, v1

    int-to-float v9, v9

    aget v11, v2, v10

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PS;->h11_prev:[[F

    aget-object v12, v12, v31

    aget v21, v12, v10

    sub-float v11, v11, v21

    div-float/2addr v11, v9

    aput v11, v28, v10

    aget v11, v3, v10

    iget-object v7, v0, Lnet/sourceforge/jaad/aac/ps/PS;->h12_prev:[[F

    aget-object v7, v7, v31

    aget v22, v7, v10

    sub-float v11, v11, v22

    div-float/2addr v11, v9

    aput v11, v27, v10

    aget v11, v4, v10

    move/from16 v33, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->h21_prev:[[F

    aget-object v1, v1, v31

    aget v22, v1, v10

    sub-float v11, v11, v22

    div-float/2addr v11, v9

    aput v11, v24, v10

    aget v11, v5, v10

    move-object/from16 v34, v15

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/ps/PS;->h22_prev:[[F

    aget-object v15, v15, v31

    aget v22, v15, v10

    sub-float v11, v11, v22

    div-float/2addr v11, v9

    aput v11, v23, v10

    aget v11, v12, v10

    aput v11, v20, v10

    aget v11, v7, v10

    aput v11, v18, v10

    aget v11, v1, v10

    aput v11, v17, v10

    aget v11, v15, v10

    aput v11, v16, v10

    aget v11, v2, v10

    aput v11, v12, v10

    aget v11, v3, v10

    aput v11, v7, v10

    aget v11, v4, v10

    aput v11, v1, v10

    aget v11, v5, v10

    aput v11, v15, v10

    iget-boolean v10, v0, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    if-eqz v10, :cond_e

    if-ge v13, v6, :cond_e

    aget v10, v2, v25

    aget v11, v12, v25

    sub-float/2addr v10, v11

    div-float/2addr v10, v9

    aput v10, v28, v25

    aget v10, v3, v25

    aget v11, v7, v25

    sub-float/2addr v10, v11

    div-float/2addr v10, v9

    aput v10, v27, v25

    aget v10, v4, v25

    aget v11, v1, v25

    sub-float/2addr v10, v11

    div-float/2addr v10, v9

    aput v10, v24, v25

    aget v10, v5, v25

    aget v11, v15, v25

    sub-float/2addr v10, v11

    div-float/2addr v10, v9

    aput v10, v23, v25

    aget v9, v12, v25

    aput v9, v20, v25

    aget v9, v7, v25

    aput v9, v18, v25

    aget v9, v1, v25

    aput v9, v17, v25

    aget v9, v15, v25

    aput v9, v16, v25

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk:[I

    aget v9, v9, v31

    and-int/lit16 v9, v9, 0x1000

    if-eqz v9, :cond_d

    aget v9, v28, v25

    neg-float v9, v9

    aput v9, v28, v25

    aget v9, v27, v25

    neg-float v9, v9

    aput v9, v27, v25

    aget v9, v24, v25

    neg-float v9, v9

    aput v9, v24, v25

    aget v9, v23, v25

    neg-float v9, v9

    aput v9, v23, v25

    aget v9, v20, v25

    neg-float v9, v9

    aput v9, v20, v25

    aget v9, v18, v25

    neg-float v9, v9

    aput v9, v18, v25

    aget v9, v17, v25

    neg-float v9, v9

    aput v9, v17, v25

    aget v9, v16, v25

    neg-float v9, v9

    aput v9, v16, v25

    :cond_d
    aget v9, v2, v25

    aput v9, v12, v25

    aget v9, v3, v25

    aput v9, v7, v25

    aget v7, v4, v25

    aput v7, v1, v25

    aget v1, v5, v25

    aput v1, v15, v25

    :cond_e
    move/from16 v1, v33

    :goto_d
    iget-object v7, v0, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    aget v7, v7, v8

    if-ge v1, v7, :cond_14

    const/4 v7, 0x0

    aget v9, v20, v7

    aget v10, v28, v7

    add-float/2addr v9, v10

    aput v9, v20, v7

    aget v9, v18, v7

    aget v10, v27, v7

    add-float/2addr v9, v10

    aput v9, v18, v7

    aget v9, v17, v7

    aget v10, v24, v7

    add-float/2addr v9, v10

    aput v9, v17, v7

    aget v9, v16, v7

    aget v10, v23, v7

    add-float/2addr v9, v10

    aput v9, v16, v7

    iget-boolean v7, v0, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    if-eqz v7, :cond_f

    if-ge v13, v6, :cond_f

    aget v7, v20, v25

    aget v9, v28, v25

    add-float/2addr v7, v9

    aput v7, v20, v25

    aget v7, v18, v25

    aget v9, v27, v25

    add-float/2addr v7, v9

    aput v7, v18, v25

    aget v7, v17, v25

    aget v9, v24, v25

    add-float/2addr v7, v9

    aput v7, v17, v25

    aget v7, v16, v25

    aget v9, v23, v25

    add-float/2addr v7, v9

    aput v7, v16, v25

    :cond_f
    iget-object v7, v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    aget v7, v7, v31

    move/from16 v12, v26

    :goto_e
    if-ge v7, v12, :cond_13

    const/4 v9, 0x2

    new-array v10, v9, [F

    new-array v11, v9, [F

    iget v9, v0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    move/from16 v15, v31

    if-ge v15, v9, :cond_10

    aget-object v26, p3, v1

    aget-object v26, v26, v7

    const/16 v22, 0x0

    aget v31, v26, v22

    aput v31, v10, v22

    aget v26, v26, v25

    aput v26, v10, v25

    aget-object v26, p4, v1

    aget-object v26, v26, v7

    aget v31, v26, v22

    aput v31, v11, v22

    aget v26, v26, v25

    aput v26, v11, v25

    goto :goto_f

    :cond_10
    const/16 v22, 0x0

    aget-object v26, p1, v1

    aget-object v26, v26, v7

    aget v31, v26, v22

    aput v31, v10, v22

    aget v26, v26, v25

    aput v26, v10, v25

    aget-object v26, p2, v1

    aget-object v26, v26, v7

    aget v31, v26, v22

    aput v31, v11, v22

    aget v26, v26, v25

    aput v26, v11, v25

    :goto_f
    aget v26, v20, v22

    aget v31, v10, v22

    mul-float v26, v26, v31

    aget v31, v17, v22

    aget v33, v11, v22

    mul-float v31, v31, v33

    add-float v26, v26, v31

    aput v26, v14, v22

    aget v26, v20, v22

    aget v31, v10, v25

    mul-float v26, v26, v31

    aget v31, v17, v22

    aget v33, v11, v25

    mul-float v31, v31, v33

    add-float v26, v26, v31

    aput v26, v14, v25

    aget v26, v18, v22

    aget v31, v10, v22

    mul-float v26, v26, v31

    aget v31, v16, v22

    aget v33, v11, v22

    mul-float v31, v31, v33

    add-float v26, v26, v31

    aput v26, v34, v22

    aget v26, v18, v22

    aget v31, v10, v25

    mul-float v26, v26, v31

    aget v31, v16, v22

    aget v33, v11, v25

    mul-float v31, v31, v33

    add-float v26, v26, v31

    aput v26, v34, v25

    move-object/from16 v26, v2

    iget-boolean v2, v0, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ipdopd:Z

    if-eqz v2, :cond_11

    if-ge v13, v6, :cond_11

    aget v2, v14, v22

    aget v31, v20, v25

    aget v33, v10, v25

    mul-float v33, v33, v31

    aget v35, v17, v25

    aget v36, v11, v25

    mul-float v36, v36, v35

    add-float v33, v33, v36

    sub-float v2, v2, v33

    aput v2, v14, v22

    aget v2, v14, v25

    aget v33, v10, v22

    mul-float v31, v31, v33

    aget v33, v11, v22

    mul-float v35, v35, v33

    add-float v31, v31, v35

    add-float v2, v2, v31

    aput v2, v14, v25

    aget v2, v34, v22

    aget v31, v18, v25

    aget v33, v10, v25

    mul-float v33, v33, v31

    aget v35, v16, v25

    aget v36, v11, v25

    mul-float v36, v36, v35

    add-float v33, v33, v36

    sub-float v2, v2, v33

    aput v2, v34, v22

    aget v2, v34, v25

    aget v10, v10, v22

    mul-float v31, v31, v10

    aget v10, v11, v22

    mul-float v35, v35, v10

    add-float v31, v31, v35

    add-float v2, v2, v31

    aput v2, v34, v25

    :cond_11
    if-ge v15, v9, :cond_12

    aget-object v2, p3, v1

    aget-object v2, v2, v7

    aget v9, v14, v22

    aput v9, v2, v22

    aget v9, v14, v25

    aput v9, v2, v25

    aget-object v2, p4, v1

    aget-object v2, v2, v7

    aget v9, v34, v22

    aput v9, v2, v22

    aget v9, v34, v25

    aput v9, v2, v25

    goto :goto_10

    :cond_12
    aget-object v2, p1, v1

    aget-object v2, v2, v7

    aget v9, v14, v22

    aput v9, v2, v22

    aget v9, v14, v25

    aput v9, v2, v25

    aget-object v2, p2, v1

    aget-object v2, v2, v7

    aget v9, v34, v22

    aput v9, v2, v22

    aget v9, v34, v25

    aput v9, v2, v25

    :goto_10
    add-int/lit8 v7, v7, 0x1

    move/from16 v31, v15

    move-object/from16 v2, v26

    goto/16 :goto_e

    :cond_13
    move-object/from16 v26, v2

    move/from16 v15, v31

    add-int/lit8 v1, v1, 0x1

    move/from16 v26, v12

    goto/16 :goto_d

    :cond_14
    move/from16 v12, v26

    move/from16 v15, v31

    move-object/from16 v26, v2

    iget v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->phase_hist:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->phase_hist:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_15

    const/4 v1, 0x0

    iput v1, v0, Lnet/sourceforge/jaad/aac/ps/PS;->phase_hist:I

    goto :goto_11

    :cond_15
    const/4 v1, 0x0

    :goto_11
    move v7, v15

    move-object/from16 v2, v26

    move-object/from16 v10, v28

    move-object/from16 v1, v30

    move-object/from16 v9, v32

    move-object/from16 v15, v34

    move/from16 v26, v12

    move v12, v8

    move-object/from16 v8, v29

    goto/16 :goto_5

    :cond_16
    move-object/from16 v30, v1

    move-object/from16 v26, v2

    move-object/from16 v29, v8

    move-object/from16 v32, v9

    move-object/from16 v28, v10

    move-object/from16 v34, v15

    const/4 v1, 0x0

    const/4 v2, 0x2

    move v15, v7

    add-int/lit8 v7, v15, 0x1

    move-object/from16 v12, v24

    move-object/from16 v2, v26

    move-object/from16 v11, v27

    move-object/from16 v1, v30

    move-object/from16 v15, v34

    goto/16 :goto_3

    :cond_17
    return-void
.end method


# virtual methods
.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result v0

    int-to-long v9, v0

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    const/4 v1, 0x5

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v0, :cond_5

    iput-boolean v14, v7, Lnet/sourceforge/jaad/aac/ps/PS;->header_read:Z

    iput-boolean v13, v7, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->enable_iid:Z

    if-eqz v0, :cond_2

    invoke-interface {v8, v11}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    sget-object v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_iid_par_tab:[I

    iget v2, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    aget v0, v0, v2

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->nr_iid_par:I

    sget-object v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par_tab:[I

    iget v2, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    aget v0, v0, v2

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->nr_ipdopd_par:I

    if-eq v2, v12, :cond_0

    if-ne v2, v1, :cond_1

    :cond_0
    iput-boolean v14, v7, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    :cond_1
    iput v2, v7, Lnet/sourceforge/jaad/aac/ps/PS;->ipd_mode:I

    :cond_2
    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->enable_icc:Z

    if-eqz v0, :cond_4

    invoke-interface {v8, v11}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->icc_mode:I

    sget-object v0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_icc_par_tab:[I

    iget v2, v7, Lnet/sourceforge/jaad/aac/ps/PS;->icc_mode:I

    aget v0, v0, v2

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->nr_icc_par:I

    if-eq v2, v12, :cond_3

    if-ne v2, v1, :cond_4

    :cond_3
    iput-boolean v14, v7, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    :cond_4
    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ext:Z

    :cond_5
    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->header_read:Z

    if-nez v0, :cond_6

    iput v13, v7, Lnet/sourceforge/jaad/aac/ps/PS;->ps_data_available:I

    return v14

    :cond_6
    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v0

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->frame_class:I

    invoke-interface {v8, v12}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    sget-object v2, Lnet/sourceforge/jaad/aac/ps/PS;->num_env_tab:[[I

    iget v3, v7, Lnet/sourceforge/jaad/aac/ps/PS;->frame_class:I

    aget-object v2, v2, v3

    aget v0, v2, v0

    iput v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-eqz v3, :cond_7

    const/4 v0, 0x1

    :goto_0
    iget v2, v7, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    add-int/2addr v2, v14

    if-ge v0, v2, :cond_7

    iget-object v2, v7, Lnet/sourceforge/jaad/aac/ps/PS;->border_position:[I

    invoke-interface {v8, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v3

    add-int/2addr v3, v14

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_7
    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->enable_iid:Z

    if-eqz v0, :cond_9

    const/4 v15, 0x0

    :goto_1
    iget v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge v15, v0, :cond_9

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_dt:[Z

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    aput-boolean v1, v0, v15

    iget v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_mode:I

    if-ge v0, v11, :cond_8

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_dt:[Z

    aget-boolean v2, v0, v15

    iget v3, v7, Lnet/sourceforge/jaad/aac/ps/PS;->nr_iid_par:I

    sget-object v4, Lnet/sourceforge/jaad/aac/ps/PS;->t_huff_iid_def:[[I

    sget-object v5, Lnet/sourceforge/jaad/aac/ps/PS;->f_huff_iid_def:[[I

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v6, v0, v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lnet/sourceforge/jaad/aac/ps/PS;->huff_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZI[[I[[I[I)V

    goto :goto_2

    :cond_8
    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_dt:[Z

    aget-boolean v2, v0, v15

    iget v3, v7, Lnet/sourceforge/jaad/aac/ps/PS;->nr_iid_par:I

    sget-object v4, Lnet/sourceforge/jaad/aac/ps/PS;->t_huff_iid_fine:[[I

    sget-object v5, Lnet/sourceforge/jaad/aac/ps/PS;->f_huff_iid_fine:[[I

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->iid_index:[[I

    aget-object v6, v0, v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lnet/sourceforge/jaad/aac/ps/PS;->huff_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZI[[I[[I[I)V

    :goto_2
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_9
    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->enable_icc:Z

    if-eqz v0, :cond_a

    :goto_3
    iget v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->num_env:I

    if-ge v13, v0, :cond_a

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->icc_dt:[Z

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v1

    aput-boolean v1, v0, v13

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->icc_dt:[Z

    aget-boolean v2, v0, v13

    iget v3, v7, Lnet/sourceforge/jaad/aac/ps/PS;->nr_icc_par:I

    sget-object v4, Lnet/sourceforge/jaad/aac/ps/PS;->t_huff_icc:[[I

    sget-object v5, Lnet/sourceforge/jaad/aac/ps/PS;->f_huff_icc:[[I

    iget-object v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->icc_index:[[I

    aget-object v6, v0, v13

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lnet/sourceforge/jaad/aac/ps/PS;->huff_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;ZI[[I[[I[I)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_a
    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/ps/PS;->enable_ext:Z

    if-eqz v0, :cond_d

    const/4 v0, 0x4

    invoke-interface {v8, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/16 v1, 0xf

    const/16 v2, 0x8

    if-ne v0, v1, :cond_b

    invoke-interface {v8, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    add-int/2addr v0, v1

    :cond_b
    mul-int/lit8 v0, v0, 0x8

    :goto_4
    const/4 v1, 0x7

    if-le v0, v1, :cond_c

    invoke-interface {v8, v12}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    add-int/lit8 v0, v0, -0x2

    invoke-direct {v7, v8, v1, v0}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_extension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;II)I

    move-result v1

    sub-int/2addr v0, v1

    goto :goto_4

    :cond_c
    invoke-interface {v8, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->skipBits(I)V

    :cond_d
    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result v0

    int-to-long v0, v0

    sub-long/2addr v0, v9

    long-to-int v1, v0

    iput v14, v7, Lnet/sourceforge/jaad/aac/ps/PS;->ps_data_available:I

    return v1
.end method

.method public process([[[F[[[F)I
    .locals 5

    const/4 v0, 0x3

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[F

    new-array v2, v0, [I

    fill-array-data v2, :array_1

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[[F

    invoke-direct {p0}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_data_decode()V

    iget-boolean v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    if-eqz v3, :cond_0

    sget-object v0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border34:[I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    sget-object v0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk34:[I

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk:[I

    const/16 v0, 0x32

    iput v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_groups:I

    const/16 v0, 0x20

    iput v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    const/16 v0, 0x22

    iput v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_par_bands:I

    const/4 v0, 0x5

    iput v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->decay_cutoff:I

    goto :goto_0

    :cond_0
    sget-object v3, Lnet/sourceforge/jaad/aac/ps/PS;->group_border20:[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->group_border:[I

    sget-object v3, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk20:[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->map_group2bk:[I

    const/16 v3, 0x16

    iput v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_groups:I

    const/16 v3, 0xa

    iput v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->num_hybrid_groups:I

    const/16 v3, 0x14

    iput v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->nr_par_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->decay_cutoff:I

    :goto_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->hyb:Lnet/sourceforge/jaad/aac/ps/PSFilterbank;

    iget-boolean v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    iget v4, p0, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    invoke-virtual {v0, p1, v1, v3, v4}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->hybrid_analysis([[[F[[[FZI)V

    invoke-direct {p0, p1, p2, v1, v2}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_decorrelate([[[F[[[F[[[F[[[F)V

    invoke-direct {p0, p1, p2, v1, v2}, Lnet/sourceforge/jaad/aac/ps/PS;->ps_mix_phase([[[F[[[F[[[F[[[F)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->hyb:Lnet/sourceforge/jaad/aac/ps/PSFilterbank;

    iget-boolean v3, p0, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    iget v4, p0, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    invoke-virtual {v0, p1, v1, v3, v4}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->hybrid_synthesis([[[F[[[FZI)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->hyb:Lnet/sourceforge/jaad/aac/ps/PSFilterbank;

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/ps/PS;->use34hybrid_bands:Z

    iget v1, p0, Lnet/sourceforge/jaad/aac/ps/PS;->numTimeSlotsRate:I

    invoke-virtual {p1, p2, v2, v0, v1}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->hybrid_synthesis([[[F[[[FZI)V

    const/4 p1, 0x0

    return p1

    nop

    :array_0
    .array-data 4
        0x20
        0x20
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x20
        0x20
        0x2
    .end array-data
.end method
