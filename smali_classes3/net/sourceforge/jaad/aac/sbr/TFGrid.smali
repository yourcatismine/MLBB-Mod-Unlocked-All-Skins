.class Lnet/sourceforge/jaad/aac/sbr/TFGrid;
.super Ljava/lang/Object;
.source "TFGrid.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/SBRConstants;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static envelope_time_border_vector(Lnet/sourceforge/jaad/aac/sbr/SBR;I)I
    .locals 10

    const/4 v0, 0x6

    new-array v1, v0, [I

    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aget v3, v3, p1

    mul-int v2, v2, v3

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    aget v5, v5, p1

    mul-int v4, v4, v5

    aput v4, v1, v2

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v2, v2, p1

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_8

    if-eq v2, v6, :cond_6

    if-eq v2, v5, :cond_4

    if-eq v2, v4, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    aget v2, v2, p1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aget v2, v2, p1

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_0
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_0:[I

    aget v7, v7, p1

    if-ge v4, v7, :cond_2

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_0:[[I

    aget-object v7, v7, p1

    aget v7, v7, v4

    add-int/2addr v2, v7

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v7, v7, v2

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v7, v8

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    iget v9, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFGen:I

    add-int/2addr v8, v9

    if-le v7, v8, :cond_1

    return v6

    :cond_1
    add-int/lit8 v7, v5, 0x1

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v8, v8, v2

    aput v8, v1, v5

    add-int/lit8 v4, v4, 0x1

    move v5, v7

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    aget v2, v2, p1

    if-eqz v2, :cond_b

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    aget v4, v4, p1

    const/4 v5, 0x0

    :goto_1
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_num_rel_1:[I

    aget v7, v7, p1

    if-ge v5, v7, :cond_b

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_1:[[I

    aget-object v7, v7, p1

    aget v7, v7, v5

    if-ge v4, v7, :cond_3

    return v6

    :cond_3
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord_1:[[I

    aget-object v7, v7, p1

    aget v7, v7, v5

    sub-int/2addr v4, v7

    add-int/lit8 v2, v2, -0x1

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v7, v7, v4

    aput v7, v1, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    if-le v2, v6, :cond_b

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_lead:[I

    aget v2, v2, p1

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_2
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v7, v7, p1

    sub-int/2addr v7, v6

    if-ge v4, v7, :cond_b

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord:[[I

    aget-object v7, v7, p1

    aget v7, v7, v4

    add-int/2addr v2, v7

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v7, v7, v2

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFAdj:I

    add-int/2addr v7, v8

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    iget v9, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->tHFGen:I

    add-int/2addr v8, v9

    if-le v7, v8, :cond_5

    return v6

    :cond_5
    add-int/lit8 v7, v5, 0x1

    iget v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v8, v8, v2

    aput v8, v1, v5

    add-int/lit8 v4, v4, 0x1

    move v5, v7

    goto :goto_2

    :cond_6
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    if-le v2, v6, :cond_b

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->abs_bord_trail:[I

    aget v4, v4, p1

    const/4 v5, 0x0

    :goto_3
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v7, v7, p1

    sub-int/2addr v7, v6

    if-ge v5, v7, :cond_b

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord:[[I

    aget-object v7, v7, p1

    aget v7, v7, v5

    if-ge v4, v7, :cond_7

    return v6

    :cond_7
    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_rel_bord:[[I

    aget-object v7, v7, p1

    aget v7, v7, v5

    sub-int/2addr v4, v7

    add-int/lit8 v2, v2, -0x1

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v7, v7, v4

    aput v7, v1, v2

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_8
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    if-eq v2, v5, :cond_a

    const/4 v7, 0x4

    if-eq v2, v7, :cond_9

    goto :goto_4

    :cond_9
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    div-int/2addr v2, v7

    iget v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int/lit8 v7, v7, 0x3

    mul-int v7, v7, v2

    aput v7, v1, v4

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int/lit8 v4, v4, 0x2

    mul-int v4, v4, v2

    aput v4, v1, v5

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    mul-int v4, v4, v2

    aput v4, v1, v6

    goto :goto_4

    :cond_a
    iget v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->rate:I

    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlots:I

    div-int/2addr v4, v5

    mul-int v2, v2, v4

    aput v2, v1, v6

    :cond_b
    :goto_4
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v0, :cond_c

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v4, v4, p1

    aget v5, v1, v2

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_c
    return v3
.end method

.method private static middleBorder(Lnet/sourceforge/jaad/aac/sbr/SBR;I)I
    .locals 4

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_frame_class:[I

    aget v0, v0, p1

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v0, v0, p1

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v0, v0, p1

    if-ne v0, v3, :cond_2

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget p0, p0, p1

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget p0, p0, p1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget v0, v0, p1

    if-le v0, v3, :cond_4

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v0, v0, p1

    add-int/2addr v0, v3

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_pointer:[I

    aget p0, p0, p1

    sub-int v3, v0, p0

    goto :goto_1

    :cond_4
    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget p0, p0, p1

    :goto_0
    add-int/lit8 v3, p0, -0x1

    goto :goto_1

    :cond_5
    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget p0, p0, p1

    div-int/lit8 v3, p0, 0x2

    :goto_1
    if-lez v3, :cond_6

    move v2, v3

    :cond_6
    return v2
.end method

.method public static noise_floor_time_border_vector(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V
    .locals 5

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v0, v0, p1

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v1, v1, p1

    const/4 v2, 0x0

    aget v1, v1, v2

    aput v1, v0, v2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v0, v0, p1

    const/4 v1, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v0, v0, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v4, v4, p1

    aget v4, v4, v3

    aput v4, v0, v3

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object p0, p0, p1

    aput v2, p0, v1

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Lnet/sourceforge/jaad/aac/sbr/TFGrid;->middleBorder(Lnet/sourceforge/jaad/aac/sbr/SBR;I)I

    move-result v0

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v2, v2, p1

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v4, v4, p1

    aget v0, v4, v0

    aput v0, v2, v3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_Q:[[I

    aget-object v0, v0, p1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->t_E:[[I

    aget-object v2, v2, p1

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget p0, p0, p1

    aget p0, v2, p0

    aput p0, v0, v1

    :goto_0
    return-void
.end method
