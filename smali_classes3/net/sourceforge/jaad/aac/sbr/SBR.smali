.class public Lnet/sourceforge/jaad/aac/sbr/SBR;
.super Ljava/lang/Object;
.source "SBR.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/SBRConstants;
.implements Lnet/sourceforge/jaad/aac/syntax/SyntaxConstants;
.implements Lnet/sourceforge/jaad/aac/sbr/HuffmanTables;


# instance fields
.field E:[[[I

.field E_curr:[[[F

.field E_orig:[[[F

.field E_prev:[[I

.field GQ_ringbuf_index:[I

.field G_temp_prev:[[[F

.field L_E:[I

.field L_E_prev:[I

.field L_Q:[I

.field M:I

.field M_prev:I

.field N_L:[I

.field N_Q:I

.field N_high:I

.field N_low:I

.field N_master:I

.field Q:[[[I

.field Q_div:[[[F

.field Q_div2:[[[F

.field Q_prev:[[I

.field Q_temp_prev:[[[F

.field Reset:Z

.field Xsbr:[[[[F

.field abs_bord_lead:[I

.field abs_bord_trail:[I

.field amp_res:[Z

.field bs_abs_bord_0:[I

.field bs_abs_bord_1:[I

.field bs_add_harmonic:[[I

.field bs_add_harmonic_flag:[Z

.field bs_add_harmonic_flag_prev:[Z

.field bs_add_harmonic_prev:[[I

.field bs_alter_scale:Z

.field bs_alter_scale_prev:Z

.field bs_amp_res:Z

.field bs_coupling:Z

.field bs_crc_flag:I

.field bs_df_env:[[I

.field bs_df_noise:[[I

.field bs_extended_data:Z

.field bs_extension_data:I

.field bs_extension_id:I

.field bs_frame_class:[I

.field bs_freq_scale:I

.field bs_freq_scale_prev:I

.field bs_header_flag:Z

.field bs_interpol_freq:Z

.field bs_invf_mode:[[I

.field bs_invf_mode_prev:[[I

.field bs_limiter_bands:I

.field bs_limiter_gains:I

.field bs_noise_bands:I

.field bs_noise_bands_prev:I

.field bs_num_rel_0:[I

.field bs_num_rel_1:[I

.field bs_pointer:[I

.field bs_protocol_version:I

.field bs_rel_bord:[[I

.field bs_rel_bord_0:[[I

.field bs_rel_bord_1:[[I

.field bs_samplerate_mode:I

.field bs_sbr_crc_bits:I

.field bs_smoothing_mode:Z

.field bs_start_freq:I

.field bs_start_freq_prev:I

.field bs_stop_freq:I

.field bs_stop_freq_prev:I

.field bs_xover_band:I

.field bs_xover_band_prev:I

.field bsco:I

.field bsco_prev:I

.field bwArray:[[F

.field bwArray_prev:[[F

.field private final downSampledSBR:Z

.field f:[[I

.field f_master:[I

.field f_prev:[I

.field f_table_lim:[[I

.field f_table_noise:[I

.field f_table_res:[[I

.field frame:I

.field header_count:I

.field index_noise_prev:[I

.field just_seeked:Z

.field k0:I

.field kx:I

.field kx_prev:I

.field l_A:[I

.field l_A_prev:[I

.field maxAACLine:I

.field n:[I

.field n_rel_lead:[I

.field n_rel_trail:[I

.field noPatches:I

.field numTimeSlots:I

.field numTimeSlotsRate:I

.field patchNoSubbands:[I

.field patchStartSubband:[I

.field prevEnvIsShort:[I

.field ps:Lnet/sourceforge/jaad/aac/ps/PS;

.field psResetFlag:Z

.field ps_used:Z

.field psi_is_prev:[I

.field qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

.field qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

.field rate:I

.field ret:I

.field final sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

.field stereo:Z

.field tHFAdj:I

.field tHFGen:I

.field t_E:[[I

.field t_Q:[[I

.field table_map_k_to_g:[I


# direct methods
.method public constructor <init>(ZZLnet/sourceforge/jaad/aac/SampleFrequency;Z)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [Z

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    const/4 v1, 0x4

    new-array v2, v1, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_L:[I

    new-array v2, v0, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    const/16 v2, 0x40

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_master:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_0

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_noise:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_lim:[[I

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->table_map_k_to_g:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_lead:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_trail:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E_prev:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    new-array v3, v0, [I

    fill-array-data v3, :array_3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    new-array v3, v0, [I

    fill-array-data v3, :array_4

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_prev:[I

    const/4 v3, 0x3

    new-array v4, v3, [I

    fill-array-data v4, :array_5

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[F

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    new-array v4, v3, [I

    fill-array-data v4, :array_6

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[F

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    new-array v4, v0, [I

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    new-array v4, v3, [I

    fill-array-data v4, :array_7

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[I

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    new-array v4, v0, [I

    fill-array-data v4, :array_8

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_prev:[[I

    new-array v4, v3, [I

    fill-array-data v4, :array_9

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[F

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    new-array v4, v3, [I

    fill-array-data v4, :array_a

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[F

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_curr:[[[F

    new-array v4, v3, [I

    fill-array-data v4, :array_b

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[I

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    new-array v4, v3, [I

    fill-array-data v4, :array_c

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[[F

    iput-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div:[[[F

    new-array v3, v3, [I

    fill-array-data v3, :array_d

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[[F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div2:[[[F

    new-array v3, v0, [I

    fill-array-data v3, :array_e

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_prev:[[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A_prev:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_f

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode:[[I

    new-array v3, v0, [I

    fill-array-data v3, :array_10

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode_prev:[[I

    new-array v3, v0, [I

    fill-array-data v3, :array_11

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray:[[F

    new-array v3, v0, [I

    fill-array-data v3, :array_12

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[F

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bwArray_prev:[[F

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchNoSubbands:[I

    new-array v3, v2, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->patchStartSubband:[I

    new-array v3, v0, [I

    fill-array-data v3, :array_13

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    new-array v3, v0, [I

    fill-array-data v3, :array_14

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_prev:[[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->index_noise_prev:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->psi_is_prev:[I

    new-array v3, v0, [I

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    new-array v3, v0, [Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    new-array v3, v0, [Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    iput-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    new-array v1, v1, [I

    fill-array-data v1, :array_15

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[[F

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    new-array v1, v0, [Z

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    new-array v1, v0, [Z

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag_prev:[Z

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_16

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord:[[I

    new-array v1, v0, [I

    fill-array-data v1, :array_17

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_0:[[I

    new-array v1, v0, [I

    fill-array-data v1, :array_18

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_1:[[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_abs_bord_0:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_abs_bord_1:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_19

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_env:[[I

    new-array v1, v0, [I

    fill-array-data v1, :array_1a

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_noise:[[I

    iput-boolean p4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->downSampledSBR:Z

    iput-boolean p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->stereo:Z

    iput-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    const/4 p3, 0x1

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_gains:I

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_interpol_freq:Z

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_smoothing_mode:Z

    const/4 v1, 0x5

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq:I

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_amp_res:Z

    iput p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_samplerate_mode:I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    const/4 v3, 0x0

    const/4 v4, -0x1

    aput v4, v1, v3

    aput v4, v1, p3

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    const/16 v1, 0x8

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFGen:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco:I

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco_prev:I

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M_prev:I

    iput v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    const/16 v0, 0x20

    if-eqz p1, :cond_0

    const/16 p1, 0x1e

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    const/16 p1, 0xf

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    goto :goto_0

    :cond_0
    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    const/16 p1, 0x10

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    :goto_0
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aput v3, p1, v3

    aput v3, p1, p3

    if-eqz p2, :cond_3

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    new-instance p2, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    invoke-direct {p2, v0}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;-><init>(I)V

    aput-object p2, p1, v3

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    new-instance p2, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    invoke-direct {p2, v0}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;-><init>(I)V

    aput-object p2, p1, p3

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    new-instance p2, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    if-eqz p4, :cond_1

    const/16 v1, 0x20

    goto :goto_1

    :cond_1
    const/16 v1, 0x40

    :goto_1
    invoke-direct {p2, v1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;-><init>(I)V

    aput-object p2, p1, v3

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    new-instance p2, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    if-eqz p4, :cond_2

    const/16 v2, 0x20

    :cond_2
    invoke-direct {p2, v2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;-><init>(I)V

    aput-object p2, p1, p3

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    new-instance p2, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    invoke-direct {p2, v0}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;-><init>(I)V

    aput-object p2, p1, v3

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    new-instance p2, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    if-eqz p4, :cond_4

    const/16 v2, 0x20

    :cond_4
    invoke-direct {p2, v2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;-><init>(I)V

    aput-object p2, p1, v3

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    const/4 p2, 0x0

    aput-object p2, p1, p3

    :goto_2
    return-void

    :array_0
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x40
    .end array-data

    :array_2
    .array-data 4
        0x2
        0x6
    .end array-data

    :array_3
    .array-data 4
        0x2
        0x3
    .end array-data

    :array_4
    .array-data 4
        0x2
        0x6
    .end array-data

    :array_5
    .array-data 4
        0x2
        0x5
        0x40
    .end array-data

    :array_6
    .array-data 4
        0x2
        0x5
        0x40
    .end array-data

    :array_7
    .array-data 4
        0x2
        0x40
        0x5
    .end array-data

    :array_8
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_9
    .array-data 4
        0x2
        0x40
        0x5
    .end array-data

    :array_a
    .array-data 4
        0x2
        0x40
        0x5
    .end array-data

    :array_b
    .array-data 4
        0x2
        0x40
        0x2
    .end array-data

    :array_c
    .array-data 4
        0x2
        0x40
        0x2
    .end array-data

    :array_d
    .array-data 4
        0x2
        0x40
        0x2
    .end array-data

    :array_e
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_f
    .array-data 4
        0x2
        0x5
    .end array-data

    :array_10
    .array-data 4
        0x2
        0x5
    .end array-data

    :array_11
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_12
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_13
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_14
    .array-data 4
        0x2
        0x40
    .end array-data

    :array_15
    .array-data 4
        0x2
        0x28
        0x40
        0x2
    .end array-data

    :array_16
    .array-data 4
        0x2
        0x9
    .end array-data

    :array_17
    .array-data 4
        0x2
        0x9
    .end array-data

    :array_18
    .array-data 4
        0x2
        0x9
    .end array-data

    :array_19
    .array-data 4
        0x2
        0x9
    .end array-data

    :array_1a
    .array-data 4
        0x2
        0x3
    .end array-data
.end method

.method private decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I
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
    add-int/lit8 v0, v0, 0x40

    return v0
.end method

.method private invf_mode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode:[[I

    aget-object v1, v1, p2

    const/4 v2, 0x2

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private sbr_channel_pair_element(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    :cond_0
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    const/16 v2, 0x40

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_6

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_grid(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result v0

    if-lez v0, :cond_1

    return v0

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v5, v0, v4

    aput v5, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v5, v0, v4

    aput v5, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v5, v0, v4

    aput v5, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v5, v0, v4

    aput v5, v0, v3

    const/4 v0, 0x0

    :goto_0
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v5, v5, v4

    if-gt v0, v5, :cond_2

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v6, v5, v3

    aget-object v5, v5, v4

    aget v5, v5, v0

    aput v5, v6, v0

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v6, v5, v3

    aget-object v5, v5, v4

    aget v5, v5, v0

    aput v5, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_1
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v5, v5, v4

    if-gt v0, v5, :cond_3

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v6, v5, v3

    aget-object v5, v5, v4

    aget v5, v5, v0

    aput v5, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_dtdf(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_dtdf(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->invf_mode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    const/4 v0, 0x0

    :goto_2
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v0, v5, :cond_4

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_invf_mode:[[I

    aget-object v6, v5, v3

    aget-object v5, v5, v4

    aget v5, v5, v0

    aput v5, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_envelope(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_noise(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_envelope(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_noise(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v0, v0, v4

    invoke-static {v0, v4, v2, v4}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v0, v0, v3

    invoke-static {v0, v4, v2, v4}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    aput-boolean v2, v0, v4

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_5

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sinusoidal_coding(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    :cond_5
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    aput-boolean v2, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_e

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sinusoidal_coding(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    goto/16 :goto_7

    :cond_6
    const/4 v0, 0x6

    new-array v5, v0, [I

    const/4 v6, 0x3

    new-array v7, v6, [I

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v8, v8, v4

    iget-object v9, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v9, v9, v4

    iget-object v10, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v10, v10, v4

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v8, :cond_7

    iget-object v12, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v12, v12, v4

    aget v12, v12, v11

    aput v12, v5, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_7
    const/4 v11, 0x0

    :goto_4
    if-ge v11, v9, :cond_8

    iget-object v12, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v12, v12, v4

    aget v12, v12, v11

    aput v12, v7, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_8
    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_grid(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result v11

    if-lez v11, :cond_9

    return v11

    :cond_9
    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_grid(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result v11

    if-lez v11, :cond_c

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aput v10, p1, v4

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aput v8, p1, v4

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aput v9, p1, v4

    const/4 p1, 0x0

    :goto_5
    if-ge p1, v0, :cond_a

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v1, v1, v4

    aget v2, v5, p1

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    :cond_a
    const/4 p1, 0x0

    :goto_6
    if-ge p1, v6, :cond_b

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v0, v0, v4

    aget v1, v7, p1

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_b
    return v11

    :cond_c
    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_dtdf(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_dtdf(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->invf_mode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->invf_mode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_envelope(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_envelope(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_noise(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_noise(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v0, v0, v4

    invoke-static {v0, v4, v2, v4}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v0, v0, v3

    invoke-static {v0, v4, v2, v4}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    aput-boolean v2, v0, v4

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_d

    invoke-direct {p0, p1, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sinusoidal_coding(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    :cond_d
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    aput-boolean v2, v0, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_e

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sinusoidal_coding(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    :cond_e
    :goto_7
    invoke-static {p0, v4}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->dequantChannel(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    invoke-static {p0, v3}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->dequantChannel(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    if-eqz v0, :cond_f

    invoke-static {p0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->unmap(Lnet/sourceforge/jaad/aac/sbr/SBR;)V

    :cond_f
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extended_data:Z

    if-eqz v0, :cond_13

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/16 v1, 0xf

    const/16 v2, 0x8

    if-ne v0, v1, :cond_10

    invoke-interface {p1, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    add-int/2addr v0, v1

    :cond_10
    mul-int/lit8 v0, v0, 0x8

    :goto_8
    const/4 v1, 0x7

    if-le v0, v1, :cond_12

    const/4 v1, 0x2

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_id:I

    invoke-direct {p0, p1, v2, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_extension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;II)I

    move-result v2

    add-int/2addr v1, v2

    if-le v1, v0, :cond_11

    return v3

    :cond_11
    sub-int/2addr v0, v1

    goto :goto_8

    :cond_12
    if-lez v0, :cond_13

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    :cond_13
    return v4
.end method

.method private sbr_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_samplerate_mode:I

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->stereo:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_channel_pair_element(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result p1

    if-lez p1, :cond_2

    return p1

    :cond_1
    invoke-direct {p0, p1}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_single_channel_element(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result p1

    if-lez p1, :cond_2

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private sbr_dtdf(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_env:[[I

    aget-object v2, v2, p2

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v1, v1, p2

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_noise:[[I

    aget-object v1, v1, p2

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private sbr_envelope(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v0, v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v0, v0, p2

    if-nez v0, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aput-boolean v1, v0, p2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    iget-boolean v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_amp_res:Z

    aput-boolean v3, v0, p2

    :goto_0
    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    if-eqz v0, :cond_2

    if-ne p2, v2, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aget-boolean v0, v0, p2

    if-eqz v0, :cond_1

    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->T_HUFFMAN_ENV_BAL_3_0DB:[[I

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SBR;->F_HUFFMAN_ENV_BAL_3_0DB:[[I

    goto :goto_1

    :cond_1
    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->T_HUFFMAN_ENV_BAL_1_5DB:[[I

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SBR;->F_HUFFMAN_ENV_BAL_1_5DB:[[I

    :goto_1
    const/4 v4, 0x1

    goto :goto_3

    :cond_2
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aget-boolean v0, v0, p2

    if-eqz v0, :cond_3

    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->T_HUFFMAN_ENV_3_0DB:[[I

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SBR;->F_HUFFMAN_ENV_3_0DB:[[I

    goto :goto_2

    :cond_3
    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->T_HUFFMAN_ENV_1_5DB:[[I

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SBR;->F_HUFFMAN_ENV_1_5DB:[[I

    :goto_2
    const/4 v4, 0x0

    :goto_3
    const/4 v5, 0x0

    :goto_4
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v6, v6, p2

    if-ge v5, v6, :cond_9

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_env:[[I

    aget-object v6, v6, p2

    aget v6, v6, v5

    if-nez v6, :cond_7

    iget-boolean v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    const/4 v7, 0x6

    if-eqz v6, :cond_5

    if-ne p2, v2, :cond_5

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aget-boolean v6, v6, p2

    if-eqz v6, :cond_4

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, p2

    aget-object v6, v6, v1

    const/4 v7, 0x5

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    shl-int/2addr v7, v4

    aput v7, v6, v5

    goto :goto_5

    :cond_4
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, p2

    aget-object v6, v6, v1

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    shl-int/2addr v7, v4

    aput v7, v6, v5

    goto :goto_5

    :cond_5
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aget-boolean v6, v6, p2

    if-eqz v6, :cond_6

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, p2

    aget-object v6, v6, v1

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    shl-int/2addr v7, v4

    aput v7, v6, v5

    goto :goto_5

    :cond_6
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, p2

    aget-object v6, v6, v1

    const/4 v7, 0x7

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    shl-int/2addr v7, v4

    aput v7, v6, v5

    :goto_5
    const/4 v6, 0x1

    :goto_6
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v8, v8, p2

    aget v8, v8, v5

    aget v7, v7, v8

    if-ge v6, v7, :cond_8

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v7, v7, p2

    aget-object v7, v7, v6

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result v8

    shl-int/2addr v8, v4

    aput v8, v7, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_7
    const/4 v6, 0x0

    :goto_7
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v8, v8, p2

    aget v8, v8, v5

    aget v7, v7, v8

    if-ge v6, v7, :cond_8

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v7, v7, p2

    aget-object v7, v7, v6

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result v8

    shl-int/2addr v8, v4

    aput v8, v7, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_4

    :cond_9
    invoke-static {p0, p2}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->extract_envelope_data(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    return-void
.end method

.method private sbr_extension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;II)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 p3, 0x2

    if-eq p2, p3, :cond_0

    const/4 p2, 0x6

    invoke-interface {p1, p2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_data:I

    return p2

    :cond_0
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    if-nez p2, :cond_1

    new-instance p2, Lnet/sourceforge/jaad/aac/ps/PS;

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    invoke-direct {p2, p3, v0}, Lnet/sourceforge/jaad/aac/ps/PS;-><init>(Lnet/sourceforge/jaad/aac/SampleFrequency;I)V

    iput-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    :cond_1
    iget-boolean p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->psResetFlag:Z

    const/4 p3, 0x0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    iput-boolean p3, p2, Lnet/sourceforge/jaad/aac/ps/PS;->header_read:Z

    :cond_2
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    invoke-virtual {p2, p1}, Lnet/sourceforge/jaad/aac/ps/PS;->decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result p1

    iget-boolean p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps_used:Z

    if-nez p2, :cond_3

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    iget-boolean p2, p2, Lnet/sourceforge/jaad/aac/ps/PS;->header_read:Z

    if-eqz p2, :cond_3

    const/4 p2, 0x1

    iput-boolean p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps_used:Z

    :cond_3
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    iget-boolean p2, p2, Lnet/sourceforge/jaad/aac/ps/PS;->header_read:Z

    if-eqz p2, :cond_4

    iput-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->psResetFlag:Z

    :cond_4
    return p1
.end method

.method private sbr_grid(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v3, v3, v2

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v4, v4, v2

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v6, v5, v2

    const/4 v7, 0x2

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v8

    aput v8, v5, v2

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v5, v5, v2

    const/4 v8, 0x3

    const/4 v9, 0x5

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v5, :cond_a

    if-eq v5, v10, :cond_7

    if-eq v5, v7, :cond_4

    if-eq v5, v8, :cond_0

    const/4 v13, 0x0

    goto/16 :goto_8

    :cond_0
    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v12

    iget v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    add-int/2addr v12, v13

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v14

    aput v14, v13, v2

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v14

    aput v14, v13, v2

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    aget v13, v13, v2

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    aget v14, v14, v2

    add-int/2addr v13, v14

    add-int/2addr v13, v10

    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v14, 0x0

    :goto_0
    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    aget v15, v15, v2

    if-ge v14, v15, :cond_1

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_0:[[I

    aget-object v15, v15, v2

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v16

    mul-int/lit8 v16, v16, 0x2

    add-int/lit8 v16, v16, 0x2

    aput v16, v15, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_1
    const/4 v14, 0x0

    :goto_1
    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    aget v15, v15, v2

    if-ge v14, v15, :cond_2

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_1:[[I

    aget-object v15, v15, v2

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v16

    mul-int/lit8 v16, v16, 0x2

    add-int/lit8 v16, v16, 0x2

    aput v16, v15, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    :cond_2
    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    aget v14, v14, v2

    add-int/2addr v14, v15

    add-int/2addr v14, v7

    invoke-direct {v0, v14}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_log2(I)I

    move-result v14

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    invoke-interface {v1, v14}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v14

    aput v14, v15, v2

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v13, :cond_3

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v15, v15, v2

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v16

    aput v16, v15, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    :cond_3
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    aput v12, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_lead:[I

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    aget v5, v5, v2

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_trail:[I

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    aget v5, v5, v2

    aput v5, v1, v2

    goto/16 :goto_8

    :cond_4
    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v12

    add-int/lit8 v13, v12, 0x1

    const/4 v12, 0x0

    :goto_3
    add-int/lit8 v14, v13, -0x1

    if-ge v12, v14, :cond_5

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord:[[I

    aget-object v14, v14, v2

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v15

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v7

    aput v15, v14, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v12, v13, 0x1

    invoke-direct {v0, v12}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_log2(I)I

    move-result v12

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    invoke-interface {v1, v12}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v12

    aput v12, v15, v2

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v13, :cond_6

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v15, v15, v2

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v16

    aput v16, v15, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_6
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    iget v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_lead:[I

    aput v14, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_trail:[I

    aput v11, v1, v2

    goto/16 :goto_8

    :cond_7
    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    iget v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    add-int/2addr v5, v12

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v12

    add-int/lit8 v13, v12, 0x1

    const/4 v12, 0x0

    :goto_5
    add-int/lit8 v14, v13, -0x1

    if-ge v12, v14, :cond_8

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord:[[I

    aget-object v14, v14, v2

    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v15

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v7

    aput v15, v14, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_8
    add-int/lit8 v12, v13, 0x1

    invoke-direct {v0, v12}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_log2(I)I

    move-result v12

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    invoke-interface {v1, v12}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v12

    aput v12, v15, v2

    const/4 v12, 0x0

    :goto_6
    if-ge v12, v13, :cond_9

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v15, v15, v2

    sub-int v16, v13, v12

    add-int/lit8 v16, v16, -0x1

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v17

    aput v17, v15, v16

    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    :cond_9
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aput v11, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_lead:[I

    aput v11, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_trail:[I

    aput v14, v1, v2

    goto :goto_8

    :cond_a
    invoke-interface {v1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    shl-int v5, v10, v5

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v1

    const/4 v5, 0x0

    :goto_7
    if-ge v5, v13, :cond_b

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v12, v12, v2

    aput v1, v12, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_b
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aput v11, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    iget v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_lead:[I

    add-int/lit8 v5, v13, -0x1

    aput v5, v1, v2

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n_rel_trail:[I

    aput v11, v1, v2

    :goto_8
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v1, v1, v2

    if-ne v1, v8, :cond_c

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    invoke-static {v13, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    aput v5, v1, v2

    goto :goto_9

    :cond_c
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    const/4 v5, 0x4

    invoke-static {v13, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    aput v5, v1, v2

    :goto_9
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v1, v1, v2

    if-gtz v1, :cond_d

    return v10

    :cond_d
    if-le v1, v10, :cond_e

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aput v7, v1, v2

    goto :goto_a

    :cond_e
    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aput v10, v1, v2

    :goto_a
    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/sbr/TFGrid;->envelope_time_border_vector(Lnet/sourceforge/jaad/aac/sbr/SBR;I)I

    move-result v1

    if-lez v1, :cond_f

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aput v6, v5, v2

    iget-object v5, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aput v3, v5, v2

    iget-object v3, v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aput v4, v3, v2

    return v1

    :cond_f
    invoke-static {v0, v2}, Lnet/sourceforge/jaad/aac/sbr/TFGrid;->noise_floor_time_border_vector(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    return v11
.end method

.method private sbr_header(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_amp_res:Z

    const/4 v0, 0x4

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq:I

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq:I

    const/4 v0, 0x3

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band:I

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v3

    if-eqz v2, :cond_0

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    goto :goto_0

    :cond_0
    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    :goto_0
    if-eqz v3, :cond_1

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    invoke-interface {p1, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_gains:I

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_interpol_freq:Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result p1

    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_smoothing_mode:Z

    goto :goto_1

    :cond_1
    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_gains:I

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_interpol_freq:Z

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_smoothing_mode:Z

    :goto_1
    return-void
.end method

.method private sbr_log2(I)I
    .locals 2

    const/16 v0, 0xa

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    if-ge p1, v0, :cond_0

    if-ltz p1, :cond_0

    aget p1, v1, p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1

    :array_0
    .array-data 4
        0x0
        0x0
        0x1
        0x2
        0x2
        0x3
        0x3
        0x3
        0x3
        0x4
    .end array-data
.end method

.method private sbr_noise(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    if-ne p2, v2, :cond_0

    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->T_HUFFMAN_NOISE_BAL_3_0DB:[[I

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SBR;->F_HUFFMAN_ENV_BAL_3_0DB:[[I

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/SBR;->T_HUFFMAN_NOISE_3_0DB:[[I

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SBR;->F_HUFFMAN_ENV_3_0DB:[[I

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x0

    :goto_1
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v6, v6, p2

    if-ge v5, v6, :cond_4

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_noise:[[I

    aget-object v6, v6, p2

    aget v6, v6, v5

    if-nez v6, :cond_2

    iget-boolean v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    const/4 v7, 0x5

    if-eqz v6, :cond_1

    if-ne p2, v2, :cond_1

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v6, v6, p2

    aget-object v6, v6, v1

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    shl-int/2addr v7, v4

    aput v7, v6, v5

    goto :goto_2

    :cond_1
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v6, v6, p2

    aget-object v6, v6, v1

    invoke-interface {p1, v7}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v7

    shl-int/2addr v7, v4

    aput v7, v6, v5

    :goto_2
    const/4 v6, 0x1

    :goto_3
    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v6, v7, :cond_3

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v7, v7, p2

    aget-object v7, v7, v6

    invoke-direct {p0, p1, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result v8

    shl-int/2addr v8, v4

    aput v8, v7, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_2
    const/4 v6, 0x0

    :goto_4
    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v6, v7, :cond_3

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v7, v7, p2

    aget-object v7, v7, v6

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->decodeHuffman(Lnet/sourceforge/jaad/aac/syntax/IBitStream;[[I)I

    move-result v8

    shl-int/2addr v8, v4

    aput v8, v7, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    invoke-static {p0, p2}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->extract_noise_floor_data(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    return-void
.end method

.method private sbr_process_channel([F[[[FIZ)I
    .locals 16

    move-object/from16 v6, p0

    move/from16 v7, p3

    const/4 v8, 0x0

    iput v8, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco:I

    if-eqz p4, :cond_0

    iget-object v0, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    aget-object v0, v0, v7

    iget-object v1, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v3, v1, v7

    iget v4, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFGen:I

    const/16 v5, 0x20

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->sbr_qmf_analysis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[F[[[FII)V

    goto :goto_0

    :cond_0
    iget-object v0, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    aget-object v0, v0, v7

    iget-object v1, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v3, v1, v7

    iget v4, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFGen:I

    iget v5, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v0 .. v5}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->sbr_qmf_analysis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[F[[[FII)V

    :goto_0
    const/4 v0, 0x1

    if-nez p4, :cond_2

    iget-object v1, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v1, v1, v7

    invoke-static {v6, v1, v1, v7}, Lnet/sourceforge/jaad/aac/sbr/HFGeneration;->hf_generation(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[[[FI)V

    iget-object v1, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v1, v1, v7

    invoke-static {v6, v1, v7}, Lnet/sourceforge/jaad/aac/sbr/HFAdjustment;->hf_adjustment(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[FI)I

    move-result v1

    move v2, v1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    move/from16 v1, p4

    goto :goto_1

    :cond_2
    move/from16 v1, p4

    const/4 v2, 0x0

    :goto_1
    iget-boolean v3, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    const/16 v4, 0x40

    const/4 v5, 0x0

    if-nez v3, :cond_8

    if-eqz v1, :cond_3

    goto/16 :goto_7

    :cond_3
    const/4 v1, 0x0

    :goto_2
    iget v3, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    if-ge v1, v3, :cond_b

    iget-object v3, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v3, v3, v7

    aget v3, v3, v8

    if-ge v1, v3, :cond_4

    iget v3, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx_prev:I

    iget v9, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->M_prev:I

    iget v10, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco_prev:I

    goto :goto_3

    :cond_4
    iget v3, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    iget v9, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    iget v10, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco:I

    :goto_3
    const/4 v11, 0x0

    :goto_4
    add-int v12, v3, v10

    if-ge v11, v12, :cond_5

    aget-object v12, p2, v1

    aget-object v12, v12, v11

    iget-object v13, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v13, v13, v7

    iget v14, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int v15, v1, v14

    aget-object v15, v13, v15

    aget-object v15, v15, v11

    aget v15, v15, v8

    aput v15, v12, v8

    add-int/2addr v14, v1

    aget-object v13, v13, v14

    aget-object v13, v13, v11

    aget v13, v13, v0

    aput v13, v12, v0

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_5
    move v10, v12

    :goto_5
    add-int v11, v3, v9

    if-ge v10, v11, :cond_6

    aget-object v11, p2, v1

    aget-object v11, v11, v10

    iget-object v13, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v13, v13, v7

    iget v14, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int v15, v1, v14

    aget-object v15, v13, v15

    aget-object v15, v15, v10

    aget v15, v15, v8

    aput v15, v11, v8

    add-int/2addr v14, v1

    aget-object v13, v13, v14

    aget-object v13, v13, v10

    aget v13, v13, v0

    aput v13, v11, v0

    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_6
    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_6
    if-ge v3, v4, :cond_7

    aget-object v9, p2, v1

    aget-object v9, v9, v3

    aput v5, v9, v8

    aput v5, v9, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_8
    :goto_7
    const/4 v1, 0x0

    :goto_8
    iget v3, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    if-ge v1, v3, :cond_b

    const/4 v3, 0x0

    :goto_9
    const/16 v9, 0x20

    if-ge v3, v9, :cond_9

    aget-object v9, p2, v1

    aget-object v9, v9, v3

    iget-object v10, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v10, v10, v7

    iget v11, v6, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int v12, v1, v11

    aget-object v12, v10, v12

    aget-object v12, v12, v3

    aget v12, v12, v8

    aput v12, v9, v8

    add-int/2addr v11, v1

    aget-object v10, v10, v11

    aget-object v10, v10, v3

    aget v10, v10, v0

    aput v10, v9, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_9
    :goto_a
    if-ge v9, v4, :cond_a

    aget-object v3, p2, v1

    aget-object v3, v3, v9

    aput v5, v3, v8

    aput v5, v3, v0

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_b
    return v2
.end method

.method private sbr_save_matrix(I)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFGen:I

    const/16 v3, 0x40

    const/4 v4, 0x1

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v3, :cond_0

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v5, v5, p1

    aget-object v6, v5, v1

    aget-object v6, v6, v2

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    add-int v8, v1, v7

    aget-object v8, v5, v8

    aget-object v8, v8, v2

    aget v8, v8, v0

    aput v8, v6, v0

    add-int/2addr v7, v1

    aget-object v5, v5, v7

    aget-object v5, v5, v2

    aget v5, v5, v4

    aput v5, v6, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_2
    const/16 v1, 0x28

    if-ge v2, v1, :cond_3

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v3, :cond_2

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v5, v5, p1

    aget-object v5, v5, v2

    aget-object v5, v5, v1

    const/4 v6, 0x0

    aput v6, v5, v0

    aput v6, v5, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    return-void
.end method

.method private sbr_save_prev_data(I)I
    .locals 5

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->kx_prev:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M_prev:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco_prev:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E_prev:[I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v1, p1

    aput v2, v0, p1

    aget v0, v1, p1

    if-gtz v0, :cond_0

    const/16 p1, 0x13

    return p1

    :cond_0
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_prev:[I

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v2, v2, p1

    add-int/lit8 v0, v0, -0x1

    aget v0, v2, v0

    aput v0, v1, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x31

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_prev:[[I

    aget-object v2, v2, p1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, v1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v4, v4, p1

    add-int/lit8 v4, v4, -0x1

    aget v3, v3, v4

    aput v3, v2, v1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_prev:[[I

    aget-object v2, v2, p1

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, v1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v4, v4, p1

    add-int/lit8 v4, v4, -0x1

    aget v3, v3, v4

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v2, :cond_2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_prev:[[I

    aget-object v3, v3, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v4, v4, p1

    aget v4, v4, v1

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag_prev:[Z

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    aget-boolean v2, v2, p1

    aput-boolean v2, v1, p1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->l_A:[I

    aget v1, v1, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    aput v0, v1, p1

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    const/4 v2, -0x1

    aput v2, v1, p1

    :goto_2
    return v0
.end method

.method private sbr_single_channel_element(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_grid(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I

    move-result v2

    if-lez v2, :cond_1

    return v2

    :cond_1
    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_dtdf(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->invf_mode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_envelope(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_noise(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    invoke-static {p0, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->dequantChannel(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v2, v2, v0

    const/16 v3, 0x40

    invoke-static {v2, v0, v3, v0}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    const/4 v4, 0x1

    aget-object v2, v2, v4

    invoke-static {v2, v0, v3, v0}, Ljava/util/Arrays;->fill([IIII)V

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v3

    aput-boolean v3, v2, v0

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_2

    invoke-direct {p0, p1, v0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sinusoidal_coding(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V

    :cond_2
    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v2

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extended_data:Z

    if-eqz v2, :cond_8

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v1

    const/16 v2, 0xf

    const/16 v3, 0x8

    if-ne v1, v2, :cond_3

    invoke-interface {p1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v2

    add-int/2addr v1, v2

    :cond_3
    mul-int/lit8 v1, v1, 0x8

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x7

    if-le v1, v3, :cond_7

    const/4 v3, 0x2

    invoke-interface {p1, v3}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v5

    iput v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_id:I

    if-ne v5, v3, :cond_5

    if-nez v2, :cond_4

    const/4 v2, 0x1

    goto :goto_1

    :cond_4
    const/4 v5, 0x3

    iput v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_id:I

    :cond_5
    :goto_1
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_extension_id:I

    invoke-direct {p0, p1, v5, v1}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_extension(Lnet/sourceforge/jaad/aac/syntax/IBitStream;II)I

    move-result v5

    add-int/2addr v3, v5

    if-le v3, v1, :cond_6

    return v4

    :cond_6
    sub-int/2addr v1, v3

    goto :goto_0

    :cond_7
    if-lez v1, :cond_8

    invoke-interface {p1, v1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    :cond_8
    return v0
.end method

.method private sinusoidal_coding(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic:[[I

    aget-object v1, v1, p2

    invoke-interface {p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBit()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public _process([F[FZ)I
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[F

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->stereo:Z

    if-nez v1, :cond_0

    const/16 p1, 0x15

    return p1

    :cond_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    iget-boolean v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-eqz v4, :cond_3

    const/4 v4, -0x1

    iput v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    :cond_3
    const/4 v4, 0x1

    :goto_1
    if-eqz p3, :cond_4

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    goto :goto_2

    :cond_4
    iput-boolean v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    :goto_2
    invoke-direct {p0, p1, v0, v3, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_process_channel([F[[[FIZ)I

    move-result p3

    add-int/2addr v1, p3

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    iget-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->downSampledSBR:Z

    if-eqz p3, :cond_5

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p3, p3, v3

    invoke-virtual {p3, p0, v0, p1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    goto :goto_3

    :cond_5
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p3, p3, v3

    invoke-virtual {p3, p0, v0, p1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_64(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    :goto_3
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    invoke-direct {p0, p2, v0, v2, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_process_channel([F[[[FIZ)I

    move-result p3

    add-int/2addr p1, p3

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    iget-boolean p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->downSampledSBR:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p1, p1, v2

    invoke-virtual {p1, p0, v0, p2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    goto :goto_4

    :cond_6
    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p1, p1, v2

    invoke-virtual {p1, p0, v0, p2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_64(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    :goto_4
    iget-boolean p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_header_flag:Z

    if-eqz p1, :cond_7

    iput-boolean v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    :cond_7
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-eqz p1, :cond_9

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    if-nez p1, :cond_9

    invoke-direct {p0, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_prev_data(I)I

    move-result p1

    if-eqz p1, :cond_8

    return p1

    :cond_8
    invoke-direct {p0, v2}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_prev_data(I)I

    move-result p1

    if-eqz p1, :cond_9

    return p1

    :cond_9
    invoke-direct {p0, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_matrix(I)V

    invoke-direct {p0, v2}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_matrix(I)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->frame:I

    add-int/2addr p1, v2

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->frame:I

    return v3

    nop

    :array_0
    .array-data 4
        0x20
        0x40
        0x2
    .end array-data
.end method

.method calc_sbr_tables(IIIIZI)I
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-static {p1, p3, v0}, Lnet/sourceforge/jaad/aac/sbr/FBT;->qmf_start_channel(IILnet/sourceforge/jaad/aac/SampleFrequency;)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-static {p2, p3, p1}, Lnet/sourceforge/jaad/aac/sbr/FBT;->qmf_stop_channel(ILnet/sourceforge/jaad/aac/SampleFrequency;I)I

    move-result p1

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getFrequency()I

    move-result p2

    const p3, 0xbb80

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lt p2, p3, :cond_0

    iget p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    sub-int p2, p1, p2

    const/16 p3, 0x20

    if-le p2, p3, :cond_2

    :goto_0
    const/4 p2, 0x1

    goto :goto_1

    :cond_0
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->sample_rate:Lnet/sourceforge/jaad/aac/SampleFrequency;

    invoke-virtual {p2}, Lnet/sourceforge/jaad/aac/SampleFrequency;->getFrequency()I

    move-result p2

    const/16 p3, 0x7d00

    if-gt p2, p3, :cond_1

    iget p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    sub-int p2, p1, p2

    const/16 p3, 0x30

    if-le p2, p3, :cond_2

    goto :goto_0

    :cond_1
    iget p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    sub-int p2, p1, p2

    const/16 p3, 0x2d

    if-le p2, p3, :cond_2

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_1
    if-nez p4, :cond_3

    iget p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    invoke-static {p0, p3, p1, p5}, Lnet/sourceforge/jaad/aac/sbr/FBT;->master_frequency_table_fs0(Lnet/sourceforge/jaad/aac/sbr/SBR;IIZ)I

    move-result p3

    goto :goto_2

    :cond_3
    iget p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->k0:I

    invoke-static {p0, p3, p1, p4, p5}, Lnet/sourceforge/jaad/aac/sbr/FBT;->master_frequency_table(Lnet/sourceforge/jaad/aac/sbr/SBR;IIIZ)I

    move-result p3

    :goto_2
    add-int/2addr p2, p3

    invoke-static {p0, p6, p1}, Lnet/sourceforge/jaad/aac/sbr/FBT;->derived_frequency_table(Lnet/sourceforge/jaad/aac/sbr/SBR;II)I

    move-result p1

    add-int/2addr p2, p1

    if-lez p2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :goto_3
    return v0
.end method

.method public decode(Lnet/sourceforge/jaad/aac/syntax/IBitStream;I)I
    .locals 18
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

    const/4 v0, 0x4

    invoke-interface {v8, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    const/16 v1, 0xe

    if-ne v0, v1, :cond_0

    const/16 v0, 0xa

    invoke-interface {v8, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result v0

    iput v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_sbr_crc_bits:I

    :cond_0
    iget v11, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq:I

    iget v12, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_samplerate_mode:I

    iget v13, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq:I

    iget v14, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    iget-boolean v15, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iget v6, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band:I

    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBool()Z

    move-result v0

    iput-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_header_flag:Z

    if-eqz v0, :cond_1

    invoke-direct/range {p0 .. p1}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_header(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_reset()V

    iget v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-eqz v0, :cond_6

    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-nez v0, :cond_3

    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_header_flag:Z

    if-eqz v0, :cond_2

    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move/from16 v17, v6

    goto :goto_1

    :cond_3
    :goto_0
    iget v1, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq:I

    iget v2, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq:I

    iget v3, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_samplerate_mode:I

    iget v4, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    iget-boolean v5, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iget v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v17, v6

    move/from16 v6, v16

    invoke-virtual/range {v0 .. v6}, Lnet/sourceforge/jaad/aac/sbr/SBR;->calc_sbr_tables(IIIIZI)I

    move-result v0

    if-lez v0, :cond_4

    move-object/from16 v0, p0

    move v1, v11

    move v2, v13

    move v3, v12

    move v4, v14

    move v5, v15

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lnet/sourceforge/jaad/aac/sbr/SBR;->calc_sbr_tables(IIIIZI)I

    :cond_4
    :goto_1
    invoke-direct/range {p0 .. p1}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_data(Lnet/sourceforge/jaad/aac/syntax/IBitStream;)I

    move-result v16

    if-lez v16, :cond_7

    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-nez v0, :cond_5

    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_header_flag:Z

    if-eqz v0, :cond_7

    iget-boolean v0, v7, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    if-eqz v0, :cond_7

    :cond_5
    move-object/from16 v0, p0

    move v1, v11

    move v2, v13

    move v3, v12

    move v4, v14

    move v5, v15

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lnet/sourceforge/jaad/aac/sbr/SBR;->calc_sbr_tables(IIIIZI)I

    goto :goto_2

    :cond_6
    const/16 v16, 0x1

    :cond_7
    :goto_2
    invoke-interface/range {p1 .. p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->getPosition()I

    move-result v0

    int-to-long v0, v0

    sub-long/2addr v0, v9

    long-to-int v1, v0

    const/16 v0, 0x8

    mul-int/lit8 v2, p2, 0x8

    if-lt v2, v1, :cond_9

    sub-int/2addr v2, v1

    :goto_3
    const/4 v1, 0x7

    if-le v2, v1, :cond_8

    invoke-interface {v8, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    add-int/lit8 v2, v2, -0x8

    goto :goto_3

    :cond_8
    invoke-interface {v8, v2}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    return v16

    :cond_9
    new-instance v0, Lnet/sourceforge/jaad/aac/AACException;

    const-string v1, "frame overread"

    invoke-direct {v0, v1}, Lnet/sourceforge/jaad/aac/AACException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public isPSUsed()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps_used:Z

    return v0
.end method

.method public process([FZ)I
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[F

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->stereo:Z

    if-eqz v1, :cond_0

    const/16 p1, 0x15

    return p1

    :cond_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    iget-boolean v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-eqz v4, :cond_3

    const/4 v4, -0x1

    iput v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    :cond_3
    const/4 v4, 0x1

    :goto_1
    if-eqz p2, :cond_4

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    goto :goto_2

    :cond_4
    iput-boolean v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    :goto_2
    invoke-direct {p0, p1, v0, v3, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_process_channel([F[[[FIZ)I

    move-result p2

    add-int/2addr v1, p2

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    iget-boolean p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->downSampledSBR:Z

    if-eqz p2, :cond_5

    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p2, p2, v3

    invoke-virtual {p2, p0, v0, p1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    goto :goto_3

    :cond_5
    iget-object p2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p2, p2, v3

    invoke-virtual {p2, p0, v0, p1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_64(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    :goto_3
    iget-boolean p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_header_flag:Z

    if-eqz p1, :cond_6

    iput-boolean v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    :cond_6
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-eqz p1, :cond_7

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    if-nez p1, :cond_7

    invoke-direct {p0, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_prev_data(I)I

    move-result p1

    if-eqz p1, :cond_7

    return p1

    :cond_7
    invoke-direct {p0, v3}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_matrix(I)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->frame:I

    add-int/2addr p1, v2

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->frame:I

    return v3

    nop

    :array_0
    .array-data 4
        0x20
        0x40
        0x2
    .end array-data
.end method

.method public processPS([F[FZ)I
    .locals 9

    const/4 v0, 0x3

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[F

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[F

    iget-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->stereo:Z

    if-eqz v2, :cond_0

    const/16 p1, 0x15

    return p1

    :cond_0
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_2

    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    if-eqz v2, :cond_3

    const/4 v2, -0x1

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    :cond_3
    const/4 v2, 0x1

    :goto_1
    if-eqz p3, :cond_4

    iput-boolean v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    goto :goto_2

    :cond_4
    iput-boolean v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    :goto_2
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object v5, p3, v3

    if-nez v5, :cond_6

    new-instance v5, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    iget-boolean v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->downSampledSBR:Z

    if-eqz v6, :cond_5

    const/16 v6, 0x20

    goto :goto_3

    :cond_5
    const/16 v6, 0x40

    :goto_3
    invoke-direct {v5, v6}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;-><init>(I)V

    aput-object v5, p3, v3

    :cond_6
    iget p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    invoke-direct {p0, p1, v1, v4, v2}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_process_channel([F[[[FIZ)I

    move-result v2

    add-int/2addr p3, v2

    iput p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    iget p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    :goto_4
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    add-int/lit8 v2, v2, 0x6

    if-ge p3, v2, :cond_8

    const/4 v2, 0x0

    :goto_5
    const/4 v5, 0x5

    if-ge v2, v5, :cond_7

    aget-object v5, v1, p3

    aget-object v5, v5, v2

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v6, v6, v4

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int v8, v7, p3

    aget-object v8, v6, v8

    aget-object v8, v8, v2

    aget v8, v8, v4

    aput v8, v5, v4

    add-int/2addr v7, p3

    aget-object v6, v6, v7

    aget-object v6, v6, v2

    aget v6, v6, v3

    aput v6, v5, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_7
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    :cond_8
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ps:Lnet/sourceforge/jaad/aac/ps/PS;

    invoke-virtual {p3, v1, v0}, Lnet/sourceforge/jaad/aac/ps/PS;->process([[[F[[[F)I

    iget-boolean p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->downSampledSBR:Z

    if-eqz p3, :cond_9

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p3, p3, v4

    invoke-virtual {p3, p0, v1, p1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p1, p1, v3

    invoke-virtual {p1, p0, v0, p2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    goto :goto_6

    :cond_9
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p3, p3, v4

    invoke-virtual {p3, p0, v1, p1}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_64(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    iget-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object p1, p1, v3

    invoke-virtual {p1, p0, v0, p2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->sbr_qmf_synthesis_64(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V

    :goto_6
    iget-boolean p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_header_flag:Z

    if-eqz p1, :cond_a

    iput-boolean v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->just_seeked:Z

    :cond_a
    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    if-eqz p1, :cond_b

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->ret:I

    if-nez p1, :cond_b

    invoke-direct {p0, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_prev_data(I)I

    move-result p1

    if-eqz p1, :cond_b

    return p1

    :cond_b
    invoke-direct {p0, v4}, Lnet/sourceforge/jaad/aac/sbr/SBR;->sbr_save_matrix(I)V

    iget p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->frame:I

    add-int/2addr p1, v3

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->frame:I

    return v4

    :array_0
    .array-data 4
        0x26
        0x40
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x26
        0x40
        0x2
    .end array-data
.end method

.method sbrReset()V
    .locals 9

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->reset()V

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfa:[Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/sbr/AnalysisFilterbank;->reset()V

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->reset()V

    :cond_2
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->qmfs:[Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;

    aget-object v0, v0, v2

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->reset()V

    :cond_3
    const/4 v0, 0x0

    :goto_0
    const/4 v3, 0x5

    const/4 v4, 0x0

    if-ge v0, v3, :cond_8

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    aget-object v3, v3, v1

    aget-object v3, v3, v0

    if-eqz v3, :cond_4

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([FF)V

    :cond_4
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->G_temp_prev:[[[F

    aget-object v3, v3, v2

    aget-object v3, v3, v0

    if-eqz v3, :cond_5

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([FF)V

    :cond_5
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    aget-object v3, v3, v1

    aget-object v3, v3, v0

    if-eqz v3, :cond_6

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([FF)V

    :cond_6
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_temp_prev:[[[F

    aget-object v3, v3, v2

    aget-object v3, v3, v0

    if-eqz v3, :cond_7

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([FF)V

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_8
    const/4 v5, 0x0

    :goto_1
    const/16 v6, 0x28

    if-ge v5, v6, :cond_a

    const/4 v6, 0x0

    :goto_2
    const/16 v7, 0x40

    if-ge v6, v7, :cond_9

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Xsbr:[[[[F

    aget-object v8, v7, v1

    aget-object v8, v8, v5

    aget-object v8, v8, v0

    aput v4, v8, v1

    aput v4, v8, v2

    aget-object v7, v7, v2

    aget-object v7, v7, v5

    aget-object v7, v7, v0

    aput v4, v7, v1

    aput v4, v7, v2

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_a
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->GQ_ringbuf_index:[I

    aput v1, v0, v1

    aput v1, v0, v2

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->header_count:I

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E_prev:[I

    aput v1, v0, v1

    aput v1, v0, v2

    const/4 v0, 0x2

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_limiter_gains:I

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_interpol_freq:Z

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_smoothing_mode:Z

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq:I

    iput-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_amp_res:Z

    iput v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_samplerate_mode:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->prevEnvIsShort:[I

    const/4 v3, -0x1

    aput v3, v0, v1

    aput v3, v0, v2

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco:I

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bsco_prev:I

    iput v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->M_prev:I

    iput v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_prev:[I

    aput v1, v0, v1

    aput v1, v0, v2

    const/4 v0, 0x0

    :goto_3
    const/16 v3, 0x31

    if-ge v0, v3, :cond_b

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_prev:[[I

    aget-object v4, v3, v1

    aput v1, v4, v0

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_prev:[[I

    aget-object v5, v4, v1

    aput v1, v5, v0

    aget-object v3, v3, v2

    aput v1, v3, v0

    aget-object v3, v4, v2

    aput v1, v3, v0

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_prev:[[I

    aget-object v4, v3, v1

    aput v1, v4, v0

    aget-object v3, v3, v2

    aput v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_b
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_add_harmonic_flag_prev:[Z

    aput-boolean v1, v0, v1

    aput-boolean v1, v0, v2

    return-void
.end method

.method sbr_reset()V
    .locals 3

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    if-ne v0, v1, :cond_1

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq_prev:I

    if-ne v1, v2, :cond_1

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale_prev:I

    if-ne v1, v2, :cond_1

    iget-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iget-boolean v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale_prev:Z

    if-ne v1, v2, :cond_1

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band_prev:I

    if-ne v1, v2, :cond_1

    iget v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands_prev:I

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Reset:Z

    :goto_1
    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_start_freq_prev:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_stop_freq_prev:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_freq_scale_prev:I

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale:Z

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_alter_scale_prev:Z

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_xover_band_prev:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_noise_bands_prev:I

    return-void
.end method
