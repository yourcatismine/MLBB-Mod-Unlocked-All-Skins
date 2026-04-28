.class interface abstract Lnet/sourceforge/jaad/aac/ps/PSTables;
.super Ljava/lang/Object;
.source "PSTables.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/ps/PSConstants;


# static fields
.field public static final Phi_Fract_Qmf:[[F

.field public static final Phi_Fract_SubQmf20:[[F

.field public static final Phi_Fract_SubQmf34:[[F

.field public static final Q_Fract_allpass_Qmf:[[[F

.field public static final Q_Fract_allpass_SubQmf20:[[[F

.field public static final Q_Fract_allpass_SubQmf34:[[[F

.field public static final cos_alphas:[F

.field public static final cos_betas_fine:[[F

.field public static final cos_betas_normal:[[F

.field public static final cos_gammas_fine:[[F

.field public static final cos_gammas_normal:[[F

.field public static final delay_length_d:[I

.field public static final filter_a:[F

.field public static final group_border20:[I

.field public static final group_border34:[I

.field public static final ipdopd_cos_tab:[F

.field public static final ipdopd_sin_tab:[F

.field public static final map_group2bk20:[I

.field public static final map_group2bk34:[I

.field public static final nr_icc_par_tab:[I

.field public static final nr_iid_par_tab:[I

.field public static final nr_ipdopd_par_tab:[I

.field public static final num_env_tab:[[I

.field public static final p12_13_34:[F

.field public static final p2_13_20:[F

.field public static final p4_13_34:[F

.field public static final p8_13_20:[F

.field public static final p8_13_34:[F

.field public static final sf_iid_fine:[F

.field public static final sf_iid_normal:[F

.field public static final sin_alphas:[F

.field public static final sin_betas_fine:[[F

.field public static final sin_betas_normal:[[F

.field public static final sin_gammas_fine:[[F

.field public static final sin_gammas_normal:[[F

.field public static final sincos_alphas_B_fine:[[F

.field public static final sincos_alphas_B_normal:[[F


# direct methods
.method static constructor <clinit>()V
    .locals 25

    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/ps/PSTables;->nr_iid_par_tab:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lnet/sourceforge/jaad/aac/ps/PSTables;->nr_icc_par_tab:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lnet/sourceforge/jaad/aac/ps/PSTables;->nr_ipdopd_par_tab:[I

    const/4 v1, 0x2

    new-array v2, v1, [[I

    const/4 v3, 0x4

    new-array v4, v3, [I

    fill-array-data v4, :array_3

    const/4 v5, 0x0

    aput-object v4, v2, v5

    new-array v4, v3, [I

    fill-array-data v4, :array_4

    const/4 v6, 0x1

    aput-object v4, v2, v6

    sput-object v2, Lnet/sourceforge/jaad/aac/ps/PSTables;->num_env_tab:[[I

    const/4 v2, 0x3

    new-array v4, v2, [F

    fill-array-data v4, :array_5

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->filter_a:[F

    const/16 v4, 0x17

    new-array v7, v4, [I

    fill-array-data v7, :array_6

    sput-object v7, Lnet/sourceforge/jaad/aac/ps/PSTables;->group_border20:[I

    const/16 v7, 0x33

    new-array v7, v7, [I

    fill-array-data v7, :array_7

    sput-object v7, Lnet/sourceforge/jaad/aac/ps/PSTables;->group_border34:[I

    const/16 v7, 0x16

    new-array v8, v7, [I

    fill-array-data v8, :array_8

    sput-object v8, Lnet/sourceforge/jaad/aac/ps/PSTables;->map_group2bk20:[I

    const/16 v8, 0x32

    new-array v8, v8, [I

    fill-array-data v8, :array_9

    sput-object v8, Lnet/sourceforge/jaad/aac/ps/PSTables;->map_group2bk34:[I

    new-array v8, v2, [I

    fill-array-data v8, :array_a

    sput-object v8, Lnet/sourceforge/jaad/aac/ps/PSTables;->delay_length_d:[I

    const/4 v8, 0x7

    new-array v9, v8, [F

    fill-array-data v9, :array_b

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->p8_13_20:[F

    new-array v9, v8, [F

    fill-array-data v9, :array_c

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->p2_13_20:[F

    new-array v9, v8, [F

    fill-array-data v9, :array_d

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->p12_13_34:[F

    new-array v9, v8, [F

    fill-array-data v9, :array_e

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->p8_13_34:[F

    new-array v9, v8, [F

    fill-array-data v9, :array_f

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->p4_13_34:[F

    const/16 v9, 0x40

    new-array v9, v9, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_10

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_11

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_12

    aput-object v10, v9, v1

    new-array v10, v1, [F

    fill-array-data v10, :array_13

    aput-object v10, v9, v2

    new-array v10, v1, [F

    fill-array-data v10, :array_14

    aput-object v10, v9, v3

    new-array v10, v1, [F

    fill-array-data v10, :array_15

    const/4 v11, 0x5

    aput-object v10, v9, v11

    new-array v10, v1, [F

    fill-array-data v10, :array_16

    const/4 v12, 0x6

    aput-object v10, v9, v12

    new-array v10, v1, [F

    fill-array-data v10, :array_17

    aput-object v10, v9, v8

    new-array v10, v1, [F

    fill-array-data v10, :array_18

    aput-object v10, v9, v0

    new-array v10, v1, [F

    fill-array-data v10, :array_19

    const/16 v13, 0x9

    aput-object v10, v9, v13

    new-array v10, v1, [F

    fill-array-data v10, :array_1a

    const/16 v14, 0xa

    aput-object v10, v9, v14

    new-array v10, v1, [F

    fill-array-data v10, :array_1b

    const/16 v15, 0xb

    aput-object v10, v9, v15

    new-array v10, v1, [F

    fill-array-data v10, :array_1c

    const/16 v15, 0xc

    aput-object v10, v9, v15

    new-array v10, v1, [F

    fill-array-data v10, :array_1d

    const/16 v17, 0xd

    aput-object v10, v9, v17

    new-array v10, v1, [F

    fill-array-data v10, :array_1e

    const/16 v18, 0xe

    aput-object v10, v9, v18

    new-array v10, v1, [F

    fill-array-data v10, :array_1f

    const/16 v14, 0xf

    aput-object v10, v9, v14

    new-array v10, v1, [F

    fill-array-data v10, :array_20

    const/16 v14, 0x10

    aput-object v10, v9, v14

    new-array v10, v1, [F

    fill-array-data v10, :array_21

    const/16 v21, 0x11

    aput-object v10, v9, v21

    new-array v10, v1, [F

    fill-array-data v10, :array_22

    const/16 v22, 0x12

    aput-object v10, v9, v22

    new-array v10, v1, [F

    fill-array-data v10, :array_23

    const/16 v23, 0x13

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_24

    const/16 v23, 0x14

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_25

    const/16 v23, 0x15

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_26

    aput-object v10, v9, v7

    new-array v10, v1, [F

    fill-array-data v10, :array_27

    aput-object v10, v9, v4

    new-array v10, v1, [F

    fill-array-data v10, :array_28

    const/16 v23, 0x18

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_29

    const/16 v23, 0x19

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_2a

    const/16 v23, 0x1a

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_2b

    const/16 v23, 0x1b

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_2c

    const/16 v23, 0x1c

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_2d

    const/16 v23, 0x1d

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_2e

    const/16 v23, 0x1e

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_2f

    const/16 v4, 0x1f

    aput-object v10, v9, v4

    new-array v10, v1, [F

    fill-array-data v10, :array_30

    const/16 v24, 0x20

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_31

    const/16 v24, 0x21

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_32

    const/16 v24, 0x22

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_33

    const/16 v24, 0x23

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_34

    const/16 v24, 0x24

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_35

    const/16 v24, 0x25

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_36

    const/16 v24, 0x26

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_37

    const/16 v24, 0x27

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_38

    const/16 v24, 0x28

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_39

    const/16 v24, 0x29

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_3a

    const/16 v24, 0x2a

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_3b

    const/16 v24, 0x2b

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_3c

    const/16 v24, 0x2c

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_3d

    const/16 v24, 0x2d

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_3e

    const/16 v24, 0x2e

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_3f

    const/16 v24, 0x2f

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_40

    const/16 v24, 0x30

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_41

    const/16 v24, 0x31

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_42

    const/16 v24, 0x32

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_43

    const/16 v24, 0x33

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_44

    const/16 v24, 0x34

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_45

    const/16 v24, 0x35

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_46

    const/16 v24, 0x36

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_47

    const/16 v24, 0x37

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_48

    const/16 v24, 0x38

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_49

    const/16 v24, 0x39

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_4a

    const/16 v24, 0x3a

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_4b

    const/16 v24, 0x3b

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_4c

    const/16 v24, 0x3c

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_4d

    const/16 v24, 0x3d

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_4e

    const/16 v24, 0x3e

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_4f

    const/16 v24, 0x3f

    aput-object v10, v9, v24

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->Phi_Fract_Qmf:[[F

    new-array v9, v15, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_50

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_51

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_52

    aput-object v10, v9, v1

    new-array v10, v1, [F

    fill-array-data v10, :array_53

    aput-object v10, v9, v2

    new-array v10, v1, [F

    fill-array-data v10, :array_54

    aput-object v10, v9, v3

    new-array v10, v1, [F

    fill-array-data v10, :array_55

    aput-object v10, v9, v11

    new-array v10, v1, [F

    fill-array-data v10, :array_56

    aput-object v10, v9, v12

    new-array v10, v1, [F

    fill-array-data v10, :array_57

    aput-object v10, v9, v8

    new-array v10, v1, [F

    fill-array-data v10, :array_58

    aput-object v10, v9, v0

    new-array v10, v1, [F

    fill-array-data v10, :array_59

    aput-object v10, v9, v13

    new-array v10, v1, [F

    fill-array-data v10, :array_5a

    const/16 v19, 0xa

    aput-object v10, v9, v19

    new-array v10, v1, [F

    fill-array-data v10, :array_5b

    const/16 v16, 0xb

    aput-object v10, v9, v16

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->Phi_Fract_SubQmf20:[[F

    const/16 v9, 0x20

    new-array v9, v9, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_5c

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_5d

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_5e

    aput-object v10, v9, v1

    new-array v10, v1, [F

    fill-array-data v10, :array_5f

    aput-object v10, v9, v2

    new-array v10, v1, [F

    fill-array-data v10, :array_60

    aput-object v10, v9, v3

    new-array v10, v1, [F

    fill-array-data v10, :array_61

    aput-object v10, v9, v11

    new-array v10, v1, [F

    fill-array-data v10, :array_62

    aput-object v10, v9, v12

    new-array v10, v1, [F

    fill-array-data v10, :array_63

    aput-object v10, v9, v8

    new-array v10, v1, [F

    fill-array-data v10, :array_64

    aput-object v10, v9, v0

    new-array v10, v1, [F

    fill-array-data v10, :array_65

    aput-object v10, v9, v13

    new-array v10, v1, [F

    fill-array-data v10, :array_66

    const/16 v19, 0xa

    aput-object v10, v9, v19

    new-array v10, v1, [F

    fill-array-data v10, :array_67

    const/16 v16, 0xb

    aput-object v10, v9, v16

    new-array v10, v1, [F

    fill-array-data v10, :array_68

    aput-object v10, v9, v15

    new-array v10, v1, [F

    fill-array-data v10, :array_69

    aput-object v10, v9, v17

    new-array v10, v1, [F

    fill-array-data v10, :array_6a

    aput-object v10, v9, v18

    new-array v10, v1, [F

    fill-array-data v10, :array_6b

    const/16 v20, 0xf

    aput-object v10, v9, v20

    new-array v10, v1, [F

    fill-array-data v10, :array_6c

    aput-object v10, v9, v14

    new-array v10, v1, [F

    fill-array-data v10, :array_6d

    aput-object v10, v9, v21

    new-array v10, v1, [F

    fill-array-data v10, :array_6e

    aput-object v10, v9, v22

    new-array v10, v1, [F

    fill-array-data v10, :array_6f

    const/16 v24, 0x13

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_70

    const/16 v24, 0x14

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_71

    const/16 v24, 0x15

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_72

    aput-object v10, v9, v7

    new-array v10, v1, [F

    fill-array-data v10, :array_73

    const/16 v23, 0x17

    aput-object v10, v9, v23

    new-array v10, v1, [F

    fill-array-data v10, :array_74

    const/16 v24, 0x18

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_75

    const/16 v24, 0x19

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_76

    const/16 v24, 0x1a

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_77

    const/16 v24, 0x1b

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_78

    const/16 v24, 0x1c

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_79

    const/16 v24, 0x1d

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_7a

    const/16 v24, 0x1e

    aput-object v10, v9, v24

    new-array v10, v1, [F

    fill-array-data v10, :array_7b

    aput-object v10, v9, v4

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->Phi_Fract_SubQmf34:[[F

    const/16 v9, 0x40

    new-array v9, v9, [[[F

    new-array v10, v2, [[F

    new-array v4, v1, [F

    fill-array-data v4, :array_7c

    aput-object v4, v10, v5

    new-array v4, v1, [F

    fill-array-data v4, :array_7d

    aput-object v4, v10, v6

    new-array v4, v1, [F

    fill-array-data v4, :array_7e

    aput-object v4, v10, v1

    aput-object v10, v9, v5

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_7f

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_80

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_81

    aput-object v10, v4, v1

    aput-object v4, v9, v6

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_82

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_83

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_84

    aput-object v10, v4, v1

    aput-object v4, v9, v1

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_85

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_86

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_87

    aput-object v10, v4, v1

    aput-object v4, v9, v2

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_88

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_89

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_8a

    aput-object v10, v4, v1

    aput-object v4, v9, v3

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_8b

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_8c

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_8d

    aput-object v10, v4, v1

    aput-object v4, v9, v11

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_8e

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_8f

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_90

    aput-object v10, v4, v1

    aput-object v4, v9, v12

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_91

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_92

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_93

    aput-object v10, v4, v1

    aput-object v4, v9, v8

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_94

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_95

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_96

    aput-object v10, v4, v1

    aput-object v4, v9, v0

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_97

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_98

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_99

    aput-object v10, v4, v1

    aput-object v4, v9, v13

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_9a

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_9b

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_9c

    aput-object v10, v4, v1

    const/16 v10, 0xa

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_9d

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_9e

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_9f

    aput-object v10, v4, v1

    const/16 v10, 0xb

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_a0

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_a1

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_a2

    aput-object v10, v4, v1

    aput-object v4, v9, v15

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_a3

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_a4

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_a5

    aput-object v10, v4, v1

    aput-object v4, v9, v17

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_a6

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_a7

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_a8

    aput-object v10, v4, v1

    aput-object v4, v9, v18

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_a9

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_aa

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_ab

    aput-object v10, v4, v1

    const/16 v10, 0xf

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_ac

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_ad

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_ae

    aput-object v10, v4, v1

    aput-object v4, v9, v14

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_af

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_b0

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_b1

    aput-object v10, v4, v1

    aput-object v4, v9, v21

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_b2

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_b3

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_b4

    aput-object v10, v4, v1

    aput-object v4, v9, v22

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_b5

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_b6

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_b7

    aput-object v10, v4, v1

    const/16 v10, 0x13

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_b8

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_b9

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_ba

    aput-object v10, v4, v1

    const/16 v10, 0x14

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_bb

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_bc

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_bd

    aput-object v10, v4, v1

    const/16 v10, 0x15

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_be

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_bf

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_c0

    aput-object v10, v4, v1

    aput-object v4, v9, v7

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_c1

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_c2

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_c3

    aput-object v10, v4, v1

    const/16 v10, 0x17

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_c4

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_c5

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_c6

    aput-object v10, v4, v1

    const/16 v10, 0x18

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_c7

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_c8

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_c9

    aput-object v10, v4, v1

    const/16 v10, 0x19

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_ca

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_cb

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_cc

    aput-object v10, v4, v1

    const/16 v10, 0x1a

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_cd

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_ce

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_cf

    aput-object v10, v4, v1

    const/16 v10, 0x1b

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_d0

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_d1

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_d2

    aput-object v10, v4, v1

    const/16 v10, 0x1c

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_d3

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_d4

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_d5

    aput-object v10, v4, v1

    const/16 v10, 0x1d

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_d6

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_d7

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_d8

    aput-object v10, v4, v1

    const/16 v10, 0x1e

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_d9

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_da

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_db

    aput-object v10, v4, v1

    const/16 v10, 0x1f

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_dc

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_dd

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_de

    aput-object v10, v4, v1

    const/16 v10, 0x20

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_df

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_e0

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_e1

    aput-object v10, v4, v1

    const/16 v10, 0x21

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_e2

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_e3

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_e4

    aput-object v10, v4, v1

    const/16 v10, 0x22

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_e5

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_e6

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_e7

    aput-object v10, v4, v1

    const/16 v10, 0x23

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_e8

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_e9

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_ea

    aput-object v10, v4, v1

    const/16 v10, 0x24

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_eb

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_ec

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_ed

    aput-object v10, v4, v1

    const/16 v10, 0x25

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_ee

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_ef

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_f0

    aput-object v10, v4, v1

    const/16 v10, 0x26

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_f1

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_f2

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_f3

    aput-object v10, v4, v1

    const/16 v10, 0x27

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_f4

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_f5

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_f6

    aput-object v10, v4, v1

    const/16 v10, 0x28

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_f7

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_f8

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_f9

    aput-object v10, v4, v1

    const/16 v10, 0x29

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_fa

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_fb

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_fc

    aput-object v10, v4, v1

    const/16 v10, 0x2a

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_fd

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_fe

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_ff

    aput-object v10, v4, v1

    const/16 v10, 0x2b

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_100

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_101

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_102

    aput-object v10, v4, v1

    const/16 v10, 0x2c

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_103

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_104

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_105

    aput-object v10, v4, v1

    const/16 v10, 0x2d

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_106

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_107

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_108

    aput-object v10, v4, v1

    const/16 v10, 0x2e

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_109

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_10a

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_10b

    aput-object v10, v4, v1

    const/16 v10, 0x2f

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_10c

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_10d

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_10e

    aput-object v10, v4, v1

    const/16 v10, 0x30

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_10f

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_110

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_111

    aput-object v10, v4, v1

    const/16 v10, 0x31

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_112

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_113

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_114

    aput-object v10, v4, v1

    const/16 v10, 0x32

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_115

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_116

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_117

    aput-object v10, v4, v1

    const/16 v10, 0x33

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_118

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_119

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_11a

    aput-object v10, v4, v1

    const/16 v10, 0x34

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_11b

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_11c

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_11d

    aput-object v10, v4, v1

    const/16 v10, 0x35

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_11e

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_11f

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_120

    aput-object v10, v4, v1

    const/16 v10, 0x36

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_121

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_122

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_123

    aput-object v10, v4, v1

    const/16 v10, 0x37

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_124

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_125

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_126

    aput-object v10, v4, v1

    const/16 v10, 0x38

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_127

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_128

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_129

    aput-object v10, v4, v1

    const/16 v10, 0x39

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_12a

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_12b

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_12c

    aput-object v10, v4, v1

    const/16 v10, 0x3a

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_12d

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_12e

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_12f

    aput-object v10, v4, v1

    const/16 v10, 0x3b

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_130

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_131

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_132

    aput-object v10, v4, v1

    const/16 v10, 0x3c

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_133

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_134

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_135

    aput-object v10, v4, v1

    const/16 v10, 0x3d

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_136

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_137

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_138

    aput-object v10, v4, v1

    const/16 v10, 0x3e

    aput-object v4, v9, v10

    new-array v4, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_139

    aput-object v10, v4, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_13a

    aput-object v10, v4, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_13b

    aput-object v10, v4, v1

    const/16 v10, 0x3f

    aput-object v4, v9, v10

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->Q_Fract_allpass_Qmf:[[[F

    new-array v4, v15, [[[F

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_13c

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_13d

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_13e

    aput-object v10, v9, v1

    aput-object v9, v4, v5

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_13f

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_140

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_141

    aput-object v10, v9, v1

    aput-object v9, v4, v6

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_142

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_143

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_144

    aput-object v10, v9, v1

    aput-object v9, v4, v1

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_145

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_146

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_147

    aput-object v10, v9, v1

    aput-object v9, v4, v2

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_148

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_149

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_14a

    aput-object v10, v9, v1

    aput-object v9, v4, v3

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_14b

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_14c

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_14d

    aput-object v10, v9, v1

    aput-object v9, v4, v11

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_14e

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_14f

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_150

    aput-object v10, v9, v1

    aput-object v9, v4, v12

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_151

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_152

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_153

    aput-object v10, v9, v1

    aput-object v9, v4, v8

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_154

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_155

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_156

    aput-object v10, v9, v1

    aput-object v9, v4, v0

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_157

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_158

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_159

    aput-object v10, v9, v1

    aput-object v9, v4, v13

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_15a

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_15b

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_15c

    aput-object v10, v9, v1

    const/16 v10, 0xa

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_15d

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_15e

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_15f

    aput-object v10, v9, v1

    const/16 v10, 0xb

    aput-object v9, v4, v10

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->Q_Fract_allpass_SubQmf20:[[[F

    const/16 v4, 0x20

    new-array v4, v4, [[[F

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_160

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_161

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_162

    aput-object v10, v9, v1

    aput-object v9, v4, v5

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_163

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_164

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_165

    aput-object v10, v9, v1

    aput-object v9, v4, v6

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_166

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_167

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_168

    aput-object v10, v9, v1

    aput-object v9, v4, v1

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_169

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_16a

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_16b

    aput-object v10, v9, v1

    aput-object v9, v4, v2

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_16c

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_16d

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_16e

    aput-object v10, v9, v1

    aput-object v9, v4, v3

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_16f

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_170

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_171

    aput-object v10, v9, v1

    aput-object v9, v4, v11

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_172

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_173

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_174

    aput-object v10, v9, v1

    aput-object v9, v4, v12

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_175

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_176

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_177

    aput-object v10, v9, v1

    aput-object v9, v4, v8

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_178

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_179

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_17a

    aput-object v10, v9, v1

    aput-object v9, v4, v0

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_17b

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_17c

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_17d

    aput-object v10, v9, v1

    aput-object v9, v4, v13

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_17e

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_17f

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_180

    aput-object v10, v9, v1

    const/16 v10, 0xa

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_181

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_182

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_183

    aput-object v10, v9, v1

    const/16 v10, 0xb

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_184

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_185

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_186

    aput-object v10, v9, v1

    aput-object v9, v4, v15

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_187

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_188

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_189

    aput-object v10, v9, v1

    aput-object v9, v4, v17

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_18a

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_18b

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_18c

    aput-object v10, v9, v1

    aput-object v9, v4, v18

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_18d

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_18e

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_18f

    aput-object v10, v9, v1

    const/16 v10, 0xf

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_190

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_191

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_192

    aput-object v10, v9, v1

    aput-object v9, v4, v14

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_193

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_194

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_195

    aput-object v10, v9, v1

    aput-object v9, v4, v21

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_196

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_197

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_198

    aput-object v10, v9, v1

    aput-object v9, v4, v22

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_199

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_19a

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_19b

    aput-object v10, v9, v1

    const/16 v10, 0x13

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_19c

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_19d

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_19e

    aput-object v10, v9, v1

    const/16 v10, 0x14

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_19f

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1a0

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1a1

    aput-object v10, v9, v1

    const/16 v10, 0x15

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1a2

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1a3

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1a4

    aput-object v10, v9, v1

    aput-object v9, v4, v7

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1a5

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1a6

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1a7

    aput-object v10, v9, v1

    const/16 v10, 0x17

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1a8

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1a9

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1aa

    aput-object v10, v9, v1

    const/16 v10, 0x18

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1ab

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1ac

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1ad

    aput-object v10, v9, v1

    const/16 v10, 0x19

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1ae

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1af

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1b0

    aput-object v10, v9, v1

    const/16 v10, 0x1a

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1b1

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1b2

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1b3

    aput-object v10, v9, v1

    const/16 v10, 0x1b

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1b4

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1b5

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1b6

    aput-object v10, v9, v1

    const/16 v10, 0x1c

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1b7

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1b8

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1b9

    aput-object v10, v9, v1

    const/16 v10, 0x1d

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1ba

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1bb

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1bc

    aput-object v10, v9, v1

    const/16 v10, 0x1e

    aput-object v9, v4, v10

    new-array v9, v2, [[F

    new-array v10, v1, [F

    fill-array-data v10, :array_1bd

    aput-object v10, v9, v5

    new-array v10, v1, [F

    fill-array-data v10, :array_1be

    aput-object v10, v9, v6

    new-array v10, v1, [F

    fill-array-data v10, :array_1bf

    aput-object v10, v9, v1

    const/16 v10, 0x1f

    aput-object v9, v4, v10

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->Q_Fract_allpass_SubQmf34:[[[F

    new-array v4, v0, [F

    fill-array-data v4, :array_1c0

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->cos_alphas:[F

    new-array v4, v0, [F

    fill-array-data v4, :array_1c1

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->sin_alphas:[F

    new-array v4, v0, [[F

    new-array v9, v0, [F

    fill-array-data v9, :array_1c2

    aput-object v9, v4, v5

    new-array v9, v0, [F

    fill-array-data v9, :array_1c3

    aput-object v9, v4, v6

    new-array v9, v0, [F

    fill-array-data v9, :array_1c4

    aput-object v9, v4, v1

    new-array v9, v0, [F

    fill-array-data v9, :array_1c5

    aput-object v9, v4, v2

    new-array v9, v0, [F

    fill-array-data v9, :array_1c6

    aput-object v9, v4, v3

    new-array v9, v0, [F

    fill-array-data v9, :array_1c7

    aput-object v9, v4, v11

    new-array v9, v0, [F

    fill-array-data v9, :array_1c8

    aput-object v9, v4, v12

    new-array v9, v0, [F

    fill-array-data v9, :array_1c9

    aput-object v9, v4, v8

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->cos_betas_normal:[[F

    new-array v4, v0, [[F

    new-array v9, v0, [F

    fill-array-data v9, :array_1ca

    aput-object v9, v4, v5

    new-array v9, v0, [F

    fill-array-data v9, :array_1cb

    aput-object v9, v4, v6

    new-array v9, v0, [F

    fill-array-data v9, :array_1cc

    aput-object v9, v4, v1

    new-array v9, v0, [F

    fill-array-data v9, :array_1cd

    aput-object v9, v4, v2

    new-array v9, v0, [F

    fill-array-data v9, :array_1ce

    aput-object v9, v4, v3

    new-array v9, v0, [F

    fill-array-data v9, :array_1cf

    aput-object v9, v4, v11

    new-array v9, v0, [F

    fill-array-data v9, :array_1d0

    aput-object v9, v4, v12

    new-array v9, v0, [F

    fill-array-data v9, :array_1d1

    aput-object v9, v4, v8

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->sin_betas_normal:[[F

    new-array v4, v14, [[F

    new-array v9, v0, [F

    fill-array-data v9, :array_1d2

    aput-object v9, v4, v5

    new-array v9, v0, [F

    fill-array-data v9, :array_1d3

    aput-object v9, v4, v6

    new-array v9, v0, [F

    fill-array-data v9, :array_1d4

    aput-object v9, v4, v1

    new-array v9, v0, [F

    fill-array-data v9, :array_1d5

    aput-object v9, v4, v2

    new-array v9, v0, [F

    fill-array-data v9, :array_1d6

    aput-object v9, v4, v3

    new-array v9, v0, [F

    fill-array-data v9, :array_1d7

    aput-object v9, v4, v11

    new-array v9, v0, [F

    fill-array-data v9, :array_1d8

    aput-object v9, v4, v12

    new-array v9, v0, [F

    fill-array-data v9, :array_1d9

    aput-object v9, v4, v8

    new-array v9, v0, [F

    fill-array-data v9, :array_1da

    aput-object v9, v4, v0

    new-array v9, v0, [F

    fill-array-data v9, :array_1db

    aput-object v9, v4, v13

    new-array v9, v0, [F

    fill-array-data v9, :array_1dc

    const/16 v10, 0xa

    aput-object v9, v4, v10

    new-array v9, v0, [F

    fill-array-data v9, :array_1dd

    const/16 v10, 0xb

    aput-object v9, v4, v10

    new-array v9, v0, [F

    fill-array-data v9, :array_1de

    aput-object v9, v4, v15

    new-array v9, v0, [F

    fill-array-data v9, :array_1df

    aput-object v9, v4, v17

    new-array v9, v0, [F

    fill-array-data v9, :array_1e0

    aput-object v9, v4, v18

    new-array v9, v0, [F

    fill-array-data v9, :array_1e1

    const/16 v10, 0xf

    aput-object v9, v4, v10

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->cos_betas_fine:[[F

    new-array v4, v14, [[F

    new-array v9, v0, [F

    fill-array-data v9, :array_1e2

    aput-object v9, v4, v5

    new-array v9, v0, [F

    fill-array-data v9, :array_1e3

    aput-object v9, v4, v6

    new-array v9, v0, [F

    fill-array-data v9, :array_1e4

    aput-object v9, v4, v1

    new-array v9, v0, [F

    fill-array-data v9, :array_1e5

    aput-object v9, v4, v2

    new-array v9, v0, [F

    fill-array-data v9, :array_1e6

    aput-object v9, v4, v3

    new-array v9, v0, [F

    fill-array-data v9, :array_1e7

    aput-object v9, v4, v11

    new-array v9, v0, [F

    fill-array-data v9, :array_1e8

    aput-object v9, v4, v12

    new-array v9, v0, [F

    fill-array-data v9, :array_1e9

    aput-object v9, v4, v8

    new-array v9, v0, [F

    fill-array-data v9, :array_1ea

    aput-object v9, v4, v0

    new-array v9, v0, [F

    fill-array-data v9, :array_1eb

    aput-object v9, v4, v13

    new-array v9, v0, [F

    fill-array-data v9, :array_1ec

    const/16 v10, 0xa

    aput-object v9, v4, v10

    new-array v9, v0, [F

    fill-array-data v9, :array_1ed

    const/16 v10, 0xb

    aput-object v9, v4, v10

    new-array v9, v0, [F

    fill-array-data v9, :array_1ee

    aput-object v9, v4, v15

    new-array v9, v0, [F

    fill-array-data v9, :array_1ef

    aput-object v9, v4, v17

    new-array v9, v0, [F

    fill-array-data v9, :array_1f0

    aput-object v9, v4, v18

    new-array v9, v0, [F

    fill-array-data v9, :array_1f1

    const/16 v10, 0xf

    aput-object v9, v4, v10

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->sin_betas_fine:[[F

    new-array v4, v10, [[F

    new-array v9, v0, [F

    fill-array-data v9, :array_1f2

    aput-object v9, v4, v5

    new-array v9, v0, [F

    fill-array-data v9, :array_1f3

    aput-object v9, v4, v6

    new-array v9, v0, [F

    fill-array-data v9, :array_1f4

    aput-object v9, v4, v1

    new-array v9, v0, [F

    fill-array-data v9, :array_1f5

    aput-object v9, v4, v2

    new-array v9, v0, [F

    fill-array-data v9, :array_1f6

    aput-object v9, v4, v3

    new-array v9, v0, [F

    fill-array-data v9, :array_1f7

    aput-object v9, v4, v11

    new-array v9, v0, [F

    fill-array-data v9, :array_1f8

    aput-object v9, v4, v12

    new-array v9, v0, [F

    fill-array-data v9, :array_1f9

    aput-object v9, v4, v8

    new-array v9, v0, [F

    fill-array-data v9, :array_1fa

    aput-object v9, v4, v0

    new-array v9, v0, [F

    fill-array-data v9, :array_1fb

    aput-object v9, v4, v13

    new-array v9, v0, [F

    fill-array-data v9, :array_1fc

    const/16 v10, 0xa

    aput-object v9, v4, v10

    new-array v9, v0, [F

    fill-array-data v9, :array_1fd

    const/16 v10, 0xb

    aput-object v9, v4, v10

    new-array v9, v0, [F

    fill-array-data v9, :array_1fe

    aput-object v9, v4, v15

    new-array v9, v0, [F

    fill-array-data v9, :array_1ff

    aput-object v9, v4, v17

    new-array v9, v0, [F

    fill-array-data v9, :array_200

    aput-object v9, v4, v18

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->sincos_alphas_B_normal:[[F

    const/16 v4, 0x1f

    new-array v9, v4, [[F

    new-array v4, v0, [F

    fill-array-data v4, :array_201

    aput-object v4, v9, v5

    new-array v4, v0, [F

    fill-array-data v4, :array_202

    aput-object v4, v9, v6

    new-array v4, v0, [F

    fill-array-data v4, :array_203

    aput-object v4, v9, v1

    new-array v4, v0, [F

    fill-array-data v4, :array_204

    aput-object v4, v9, v2

    new-array v4, v0, [F

    fill-array-data v4, :array_205

    aput-object v4, v9, v3

    new-array v4, v0, [F

    fill-array-data v4, :array_206

    aput-object v4, v9, v11

    new-array v4, v0, [F

    fill-array-data v4, :array_207

    aput-object v4, v9, v12

    new-array v4, v0, [F

    fill-array-data v4, :array_208

    aput-object v4, v9, v8

    new-array v4, v0, [F

    fill-array-data v4, :array_209

    aput-object v4, v9, v0

    new-array v4, v0, [F

    fill-array-data v4, :array_20a

    aput-object v4, v9, v13

    new-array v4, v0, [F

    fill-array-data v4, :array_20b

    const/16 v10, 0xa

    aput-object v4, v9, v10

    new-array v4, v0, [F

    fill-array-data v4, :array_20c

    const/16 v10, 0xb

    aput-object v4, v9, v10

    new-array v4, v0, [F

    fill-array-data v4, :array_20d

    aput-object v4, v9, v15

    new-array v4, v0, [F

    fill-array-data v4, :array_20e

    aput-object v4, v9, v17

    new-array v4, v0, [F

    fill-array-data v4, :array_20f

    aput-object v4, v9, v18

    new-array v4, v0, [F

    fill-array-data v4, :array_210

    const/16 v10, 0xf

    aput-object v4, v9, v10

    new-array v4, v0, [F

    fill-array-data v4, :array_211

    aput-object v4, v9, v14

    new-array v4, v0, [F

    fill-array-data v4, :array_212

    aput-object v4, v9, v21

    new-array v4, v0, [F

    fill-array-data v4, :array_213

    aput-object v4, v9, v22

    new-array v4, v0, [F

    fill-array-data v4, :array_214

    const/16 v10, 0x13

    aput-object v4, v9, v10

    new-array v4, v0, [F

    fill-array-data v4, :array_215

    const/16 v10, 0x14

    aput-object v4, v9, v10

    new-array v4, v0, [F

    fill-array-data v4, :array_216

    const/16 v10, 0x15

    aput-object v4, v9, v10

    new-array v4, v0, [F

    fill-array-data v4, :array_217

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_218

    const/16 v7, 0x17

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_219

    const/16 v7, 0x18

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_21a

    const/16 v7, 0x19

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_21b

    const/16 v7, 0x1a

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_21c

    const/16 v7, 0x1b

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_21d

    const/16 v7, 0x1c

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_21e

    const/16 v7, 0x1d

    aput-object v4, v9, v7

    new-array v4, v0, [F

    fill-array-data v4, :array_21f

    const/16 v7, 0x1e

    aput-object v4, v9, v7

    sput-object v9, Lnet/sourceforge/jaad/aac/ps/PSTables;->sincos_alphas_B_fine:[[F

    new-array v4, v0, [[F

    new-array v7, v0, [F

    fill-array-data v7, :array_220

    aput-object v7, v4, v5

    new-array v7, v0, [F

    fill-array-data v7, :array_221

    aput-object v7, v4, v6

    new-array v7, v0, [F

    fill-array-data v7, :array_222

    aput-object v7, v4, v1

    new-array v7, v0, [F

    fill-array-data v7, :array_223

    aput-object v7, v4, v2

    new-array v7, v0, [F

    fill-array-data v7, :array_224

    aput-object v7, v4, v3

    new-array v7, v0, [F

    fill-array-data v7, :array_225

    aput-object v7, v4, v11

    new-array v7, v0, [F

    fill-array-data v7, :array_226

    aput-object v7, v4, v12

    new-array v7, v0, [F

    fill-array-data v7, :array_227

    aput-object v7, v4, v8

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->cos_gammas_normal:[[F

    new-array v4, v14, [[F

    new-array v7, v0, [F

    fill-array-data v7, :array_228

    aput-object v7, v4, v5

    new-array v7, v0, [F

    fill-array-data v7, :array_229

    aput-object v7, v4, v6

    new-array v7, v0, [F

    fill-array-data v7, :array_22a

    aput-object v7, v4, v1

    new-array v7, v0, [F

    fill-array-data v7, :array_22b

    aput-object v7, v4, v2

    new-array v7, v0, [F

    fill-array-data v7, :array_22c

    aput-object v7, v4, v3

    new-array v7, v0, [F

    fill-array-data v7, :array_22d

    aput-object v7, v4, v11

    new-array v7, v0, [F

    fill-array-data v7, :array_22e

    aput-object v7, v4, v12

    new-array v7, v0, [F

    fill-array-data v7, :array_22f

    aput-object v7, v4, v8

    new-array v7, v0, [F

    fill-array-data v7, :array_230

    aput-object v7, v4, v0

    new-array v7, v0, [F

    fill-array-data v7, :array_231

    aput-object v7, v4, v13

    new-array v7, v0, [F

    fill-array-data v7, :array_232

    const/16 v9, 0xa

    aput-object v7, v4, v9

    new-array v7, v0, [F

    fill-array-data v7, :array_233

    const/16 v9, 0xb

    aput-object v7, v4, v9

    new-array v7, v0, [F

    fill-array-data v7, :array_234

    aput-object v7, v4, v15

    new-array v7, v0, [F

    fill-array-data v7, :array_235

    aput-object v7, v4, v17

    new-array v7, v0, [F

    fill-array-data v7, :array_236

    aput-object v7, v4, v18

    new-array v7, v0, [F

    fill-array-data v7, :array_237

    const/16 v9, 0xf

    aput-object v7, v4, v9

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->cos_gammas_fine:[[F

    new-array v4, v0, [[F

    new-array v7, v0, [F

    fill-array-data v7, :array_238

    aput-object v7, v4, v5

    new-array v7, v0, [F

    fill-array-data v7, :array_239

    aput-object v7, v4, v6

    new-array v7, v0, [F

    fill-array-data v7, :array_23a

    aput-object v7, v4, v1

    new-array v7, v0, [F

    fill-array-data v7, :array_23b

    aput-object v7, v4, v2

    new-array v7, v0, [F

    fill-array-data v7, :array_23c

    aput-object v7, v4, v3

    new-array v7, v0, [F

    fill-array-data v7, :array_23d

    aput-object v7, v4, v11

    new-array v7, v0, [F

    fill-array-data v7, :array_23e

    aput-object v7, v4, v12

    new-array v7, v0, [F

    fill-array-data v7, :array_23f

    aput-object v7, v4, v8

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->sin_gammas_normal:[[F

    new-array v4, v14, [[F

    new-array v7, v0, [F

    fill-array-data v7, :array_240

    aput-object v7, v4, v5

    new-array v5, v0, [F

    fill-array-data v5, :array_241

    aput-object v5, v4, v6

    new-array v5, v0, [F

    fill-array-data v5, :array_242

    aput-object v5, v4, v1

    new-array v1, v0, [F

    fill-array-data v1, :array_243

    aput-object v1, v4, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_244

    aput-object v1, v4, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_245

    aput-object v1, v4, v11

    new-array v1, v0, [F

    fill-array-data v1, :array_246

    aput-object v1, v4, v12

    new-array v1, v0, [F

    fill-array-data v1, :array_247

    aput-object v1, v4, v8

    new-array v1, v0, [F

    fill-array-data v1, :array_248

    aput-object v1, v4, v0

    new-array v1, v0, [F

    fill-array-data v1, :array_249

    aput-object v1, v4, v13

    new-array v1, v0, [F

    fill-array-data v1, :array_24a

    const/16 v2, 0xa

    aput-object v1, v4, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_24b

    const/16 v2, 0xb

    aput-object v1, v4, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_24c

    aput-object v1, v4, v15

    new-array v1, v0, [F

    fill-array-data v1, :array_24d

    aput-object v1, v4, v17

    new-array v1, v0, [F

    fill-array-data v1, :array_24e

    aput-object v1, v4, v18

    new-array v0, v0, [F

    fill-array-data v0, :array_24f

    const/16 v1, 0xf

    aput-object v0, v4, v1

    sput-object v4, Lnet/sourceforge/jaad/aac/ps/PSTables;->sin_gammas_fine:[[F

    new-array v0, v1, [F

    fill-array-data v0, :array_250

    sput-object v0, Lnet/sourceforge/jaad/aac/ps/PSTables;->sf_iid_normal:[F

    const/16 v0, 0x1f

    new-array v0, v0, [F

    fill-array-data v0, :array_251

    sput-object v0, Lnet/sourceforge/jaad/aac/ps/PSTables;->sf_iid_fine:[F

    new-array v0, v13, [F

    fill-array-data v0, :array_252

    sput-object v0, Lnet/sourceforge/jaad/aac/ps/PSTables;->ipdopd_cos_tab:[F

    new-array v0, v13, [F

    fill-array-data v0, :array_253

    sput-object v0, Lnet/sourceforge/jaad/aac/ps/PSTables;->ipdopd_sin_tab:[F

    return-void

    nop

    :array_0
    .array-data 4
        0xa
        0x14
        0x22
        0xa
        0x14
        0x22
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0xa
        0x14
        0x22
        0xa
        0x14
        0x22
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x5
        0xb
        0x11
        0x5
        0xb
        0x11
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x1
        0x2
        0x4
    .end array-data

    :array_4
    .array-data 4
        0x1
        0x2
        0x3
        0x4
    .end array-data

    :array_5
    .array-data 4
        0x3f26c4b6
        0x3f10915e
        0x3efaa534
    .end array-data

    :array_6
    .array-data 4
        0x6
        0x7
        0x0
        0x1
        0x2
        0x3
        0x9
        0x8
        0xa
        0xb
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xb
        0xe
        0x12
        0x17
        0x23
        0x40
    .end array-data

    :array_7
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
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xd
        0xf
        0x11
        0x13
        0x15
        0x18
        0x1b
        0x1e
        0x21
        0x25
        0x29
        0x40
    .end array-data

    :array_8
    .array-data 4
        0x1001
        0x1000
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
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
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
        0x6
        0x7
        0x1002
        0x1001
        0x1000
        0xa
        0xa
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0x9
        0xe
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0xd
        0x10
        0x11
        0x12
        0x13
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
    .end array-data

    :array_a
    .array-data 4
        0x3
        0x4
        0x5
    .end array-data

    :array_b
    .array-data 4
        0x3bf479f9
        0x3cb9fe2e
        0x3d3a3d58
        0x3d94cf5d
        0x3dca7270
        0x3df18902
        0x3e000000    # 0.125f
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x3c9b9b24
        0x0
        -0x426aa2f2
        0x0
        0x3e9ca79e
        0x3f000000    # 0.5f
    .end array-data

    :array_d
    .array-data 4
        0x3d272a46
        0x3d1c2c39
        0x3d52bc46
        0x3d83118c
        0x3d9821c2
        0x3da5e527
        0x3daaaaab
    .end array-data

    :array_e
    .array-data 4
        0x3c804299
        0x3d19b615
        0x3d5deab5
        0x3dac618d
        0x3dd3182b
        0x3dfa50da
        0x3e000000    # 0.125f
    .end array-data

    :array_f
    .array-data 4
        -0x428dffea
        -0x42b876a3
        0x0
        0x3d9f4eeb
        0x3e28d1db
        0x3e6e62bf
        0x3e800000    # 0.25f
    .end array-data

    :array_10
    .array-data 4
        0x3f517243
        0x3f13338b
    .end array-data

    :array_11
    .array-data 4
        -0x4178e5a2
        0x3f76ed3c
    .end array-data

    :array_12
    .array-data 4
        -0x4080ca07
        0x3da0af2a
    .end array-data

    :array_13
    .array-data 4
        -0x412d4dfd
        -0x4096ae46
    .end array-data

    :array_14
    .array-data 4
        0x3f37d720
        -0x40cdd8a9
    .end array-data

    :array_15
    .array-data 4
        0x3f65e523
        0x3ee13fb5
    .end array-data

    :array_16
    .array-data 4
        -0x421f439e
        0x3f7e743a
    .end array-data

    :array_17
    .array-data 4
        -0x408712c4
        0x3e6f0c4d
    .end array-data

    :array_18
    .array-data 4
        -0x40f3733e
        -0x40aa0887
    .end array-data

    :array_19
    .array-data 4
        0x3f19b524
        -0x40b347de
    .end array-data

    :array_1a
    .array-data 4
        0x3f74aeda
        0x3e968c74
    .end array-data

    :array_1b
    .array-data 4
        0x3d40f2b2
        0x3f7fb73f
    .end array-data

    :array_1c
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_1d
    .array-data 4
        -0x40d3b574
        -0x40c2a789
    .end array-data

    :array_1e
    .array-data 4
        0x3eef947f
        -0x409dc189
    .end array-data

    :array_1f
    .array-data 4
        0x3f7d7231
        0x3e10486a
    .end array-data

    :array_20
    .array-data 4
        0x3e4fa779
        0x3f7aae59
    .end array-data

    :array_21
    .array-data 4
        -0x40a5b960
        0x3f05c277
    .end array-data

    :array_22
    .array-data 4
        -0x40b835b6
        -0x40dff019
    .end array-data

    :array_23
    .array-data 4
        0x3ea5d881
        -0x408dcd5a
    .end array-data

    :array_24
    .array-data 4
        0x3f7ff7ea
        -0x437f535e
    .end array-data

    :array_25
    .array-data 4
        0x3eb4faa8
        0x3f6f7943
    .end array-data

    :array_26
    .array-data 4
        -0x40bd5609
        0x3f26423a
    .end array-data

    :array_27
    .array-data 4
        -0x40a1a15d
        -0x4102533e
    .end array-data

    :array_28
    .array-data 4
        0x3e300e2f
        -0x4083cfe0
    .end array-data

    :array_29
    .array-data 4
        0x3f7c3020
        -0x41cff1d1
    .end array-data

    :array_2a
    .array-data 4
        0x3efdacc2
        0x3f5e5ea3
    .end array-data

    :array_2b
    .array-data 4
        -0x40d9bdc6
        0x3f42a9f7
    .end array-data

    :array_2c
    .array-data 4
        -0x409086bd
        -0x414b0558
    .end array-data

    :array_2d
    .array-data 4
        0x3c80aca2
        -0x40800816
    .end array-data

    :array_2e
    .array-data 4
        0x3f7232a6
        -0x415a277f
    .end array-data

    :array_2f
    .array-data 4
        0x3f200fe7
        0x3f47ca4a
    .end array-data

    :array_30
    .array-data 4
        -0x40fa3d89
        0x3f5a46a0
    .end array-data

    :array_31
    .array-data 4
        -0x408551a7
        -0x41b05887
    .end array-data

    :array_32
    .array-data 4
        -0x41efb796
        -0x40828dcf
    .end array-data

    :array_33
    .array-data 4
        0x3f623e77
        -0x41106b81
    .end array-data

    :array_34
    .array-data 4
        0x3f3d5877
        0x3f2c4a8c
    .end array-data

    :array_35
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_36
    .array-data 4
        -0x408048c1
        -0x42bf0d4e
    .end array-data

    :array_37
    .array-data 4
        -0x4169738c
        -0x408b5126
    .end array-data

    :array_38
    .array-data 4
        0x3f4cb822
        -0x40e64adc
    .end array-data

    :array_39
    .array-data 4
        0x3f55f779
        0x3f0c8cc2
    .end array-data

    :array_3a
    .array-data 4
        -0x4190f3b3
        0x3f78ed3c
    .end array-data

    :array_3b
    .array-data 4
        -0x40818bc6
        0x3de0bc62
    .end array-data

    :array_3c
    .array-data 4
        -0x411ec04b
        -0x409a1add
    .end array-data

    :array_3d
    .array-data 4
        0x3f322757
        -0x40c828e0
    .end array-data

    :array_3e
    .array-data 4
        0x3f6951ba
        0x3ed2b203
    .end array-data

    :array_3f
    .array-data 4
        -0x425f50d6
        0x3f7f35f9
    .end array-data

    :array_40
    .array-data 4
        -0x408912c4
        0x3e871a5e
    .end array-data

    :array_41
    .array-data 4
        -0x40eccc75
        -0x40ae8dbd
    .end array-data

    :array_42
    .array-data 4
        0x3f13338b
        -0x40ae8dbd
    .end array-data

    :array_43
    .array-data 4
        0x3f76ed3c
        0x3e871a5e
    .end array-data

    :array_44
    .array-data 4
        0x3da0af2a
        0x3f7f35f9
    .end array-data

    :array_45
    .array-data 4
        -0x4096ae46
        0x3ed2b203
    .end array-data

    :array_46
    .array-data 4
        -0x40cdd8a9
        -0x40c828e0
    .end array-data

    :array_47
    .array-data 4
        0x3ee13fb5
        -0x409a1add
    .end array-data

    :array_48
    .array-data 4
        0x3f7e743a
        0x3de0bc62
    .end array-data

    :array_49
    .array-data 4
        0x3e6f0c4d
        0x3f78ed3c
    .end array-data

    :array_4a
    .array-data 4
        -0x40aa0887
        0x3f0c8cc2
    .end array-data

    :array_4b
    .array-data 4
        -0x40b347de
        -0x40e64adc
    .end array-data

    :array_4c
    .array-data 4
        0x3e968c74
        -0x408b5126
    .end array-data

    :array_4d
    .array-data 4
        0x3f7fb73f
        -0x42bf0d4e
    .end array-data

    :array_4e
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_4f
    .array-data 4
        -0x40c2a789
        0x3f2c4a8c
    .end array-data

    :array_50
    .array-data 4
        0x3f7d00e7
        0x3e1c3748
    .end array-data

    :array_51
    .array-data 4
        0x3f657376
        0x3ee30d7e
    .end array-data

    :array_52
    .array-data 4
        0x3f3889dc
        0x3f316e2c
    .end array-data

    :array_53
    .array-data 4
        0x3ef4e4e1
        0x3f60d12d
    .end array-data

    :array_54
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_55
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_56
    .array-data 4
        0x3f657376
        -0x411cf282
    .end array-data

    :array_57
    .array-data 4
        0x3f7d00e7
        -0x41e3c8b8
    .end array-data

    :array_58
    .array-data 4
        -0x40f5228d
        0x3f57105f
    .end array-data

    :array_59
    .array-data 4
        0x3d20cee7
        0x3f7fcd79
    .end array-data

    :array_5a
    .array-data 4
        -0x4092b987
        0x3ec03678
    .end array-data

    :array_5b
    .array-data 4
        -0x40869c93
        -0x4198c78d
    .end array-data

    :array_5c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_5d
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_5e
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_5f
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_60
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_61
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_62
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_63
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_64
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_65
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_66
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_67
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_68
    .array-data 4
        -0x40babfa5
        0x3f232e38
    .end array-data

    :array_69
    .array-data 4
        -0x40babfa5
        0x3f232e38
    .end array-data

    :array_6a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_6b
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_6c
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_6d
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_6e
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_6f
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_70
    .array-data 4
        -0x40babfa5
        0x3f232e38
    .end array-data

    :array_71
    .array-data 4
        -0x40babfa5
        0x3f232e38
    .end array-data

    :array_72
    .array-data 4
        -0x40a3a669
        -0x40fdaf76
    .end array-data

    :array_73
    .array-data 4
        0x3ead6f0f
        0x3f70dd90
    .end array-data

    :array_74
    .array-data 4
        0x3e3fe0e3
        -0x408488d3
    .end array-data

    :array_75
    .array-data 4
        -0x40babfa5
        0x3f232e38
    .end array-data

    :array_76
    .array-data 4
        -0x40a3a669
        -0x40fdaf76
    .end array-data

    :array_77
    .array-data 4
        -0x40a3a669
        -0x40fdaf76
    .end array-data

    :array_78
    .array-data 4
        0x3e3fe0e3
        -0x408488d3
    .end array-data

    :array_79
    .array-data 4
        0x3e3fe0e3
        -0x408488d3
    .end array-data

    :array_7a
    .array-data 4
        0x3f7cd925
        -0x41dfcfa5
    .end array-data

    :array_7b
    .array-data 4
        -0x40a3a669
        -0x40fdaf76
    .end array-data

    :array_7c
    .array-data 4
        0x3f47ca49
        0x3f200fe7
    .end array-data

    :array_7d
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_7e
    .array-data 4
        0x3f5ae75e
        0x3f04bac4
    .end array-data

    :array_7f
    .array-data 4
        -0x411ec04a
        0x3f65e522
    .end array-data

    :array_80
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_81
    .array-data 4
        -0x427c31cb
        0x3f7f7823
    .end array-data

    :array_82
    .array-data 4
        -0x408712c4
        -0x4190f3af
    .end array-data

    :array_83
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_84
    .array-data 4
        -0x4095dc4e
        0x3ecf061f
    .end array-data

    :array_85
    .array-data 4
        0x3c80accc
        -0x40800816
    .end array-data

    :array_86
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_87
    .array-data 4
        -0x40b7f56a
        -0x40e0407d
    .end array-data

    :array_88
    .array-data 4
        0x3f7aae59
        -0x41b0588e
    .end array-data

    :array_89
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_8a
    .array-data 4
        0x3e449dcb
        -0x4084c368
    .end array-data

    :array_8b
    .array-data 4
        0x3ed2b1ff
        0x3f6951ba
    .end array-data

    :array_8c
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_8d
    .array-data 4
        0x3f757ef3
        -0x416ed75b
    .end array-data

    :array_8e
    .array-data 4
        -0x40b347dc
        0x3f19b522
    .end array-data

    :array_8f
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_90
    .array-data 4
        0x3f31dd5b
        0x3f381eb6
    .end array-data

    :array_91
    .array-data 4
        -0x40bd560b
        -0x40d9bdc4
    .end array-data

    :array_92
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_93
    .array-data 4
        -0x415df6b9
        0x3f72d776
    .end array-data

    :array_94
    .array-data 4
        0x3eef9485
        -0x409dc18b
    .end array-data

    :array_95
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_96
    .array-data 4
        -0x4083370a
        0x3e21c6fe
    .end array-data

    :array_97
    .array-data 4
        0x3f76ed3b
        0x3e871a65
    .end array-data

    :array_98
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_99
    .array-data 4
        -0x40e74245
        -0x40b28f04
    .end array-data

    :array_9a
    .array-data 4
        -0x42bf0d0f
        0x3f7fb73f
    .end array-data

    :array_9b
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_9c
    .array-data 4
        0x3edf1467
        -0x409993a8    # -0.9000907f
    .end array-data

    :array_9d
    .array-data 4
        -0x4083cfdf
        0x3e300e1e
    .end array-data

    :array_9e
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_9f
    .array-data 4
        0x3f7fe2d1
        -0x430b8bbc
    .end array-data

    :array_a0
    .array-data 4
        -0x413c10f3
        -0x40937ca0
    .end array-data

    :array_a1
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_a2
    .array-data 4
        0x3efa2c8d
        0x3f5f5be7
    .end array-data

    :array_a3
    .array-data 4
        0x3f517245
        -0x40eccc79
    .end array-data

    :array_a4
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_a5
    .array-data 4
        -0x40f3c952
        0x3f562feb
    .end array-data

    :array_a6
    .array-data 4
        0x3f3d5873
        0x3f2c4a90
    .end array-data

    :array_a7
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_a8
    .array-data 4
        -0x408140a4
        -0x4235a8f2
    .end array-data

    :array_a9
    .array-data 4
        -0x41025334
        0x3f5e5ea0
    .end array-data

    :array_aa
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_ab
    .array-data 4
        -0x41414772
        -0x40926c87
    .end array-data

    :array_ac
    .array-data 4
        -0x408b5128
        -0x41697380
    .end array-data

    :array_ad
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_ae
    .array-data 4
        0x3f269076
        -0x40bd98f6
    .end array-data

    :array_af
    .array-data 4
        0x3da0af5e
        -0x4080ca07
    .end array-data

    :array_b0
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_b1
    .array-data 4
        0x3f79636d
        0x3e67387d
    .end array-data

    :array_b2
    .array-data 4
        0x3f7d7232
        -0x41efb7b2
    .end array-data

    :array_b3
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_b4
    .array-data 4
        0x3e801ba3
        0x3f77db64
    .end array-data

    :array_b5
    .array-data 4
        0x3eb4fa9a
        0x3f6f7945
    .end array-data

    :array_b6
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_b7
    .array-data 4
        -0x40c1d838
        0x3f2b65a1
    .end array-data

    :array_b8
    .array-data 4
        -0x40aa0883
        0x3f0c8cbc
    .end array-data

    :array_b9
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_ba
    .array-data 4
        -0x40901a43
        -0x414d47a0
    .end array-data

    :array_bb
    .array-data 4
        -0x40c828e6
        -0x40cdd8a3
    .end array-data

    :array_bc
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_bd
    .array-data 4
        -0x42028287
        -0x4081f7f3
    .end array-data

    :array_be
    .array-data 4
        0x3f05c27f
        -0x40a5b964
    .end array-data

    :array_bf
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_c0
    .array-data 4
        0x3f529894
        -0x40ee72be
    .end array-data

    :array_c1
    .array-data 4
        0x3f7232a4
        0x3ea5d892
    .end array-data

    :array_c2
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_c3
    .array-data 4
        0x3f626e8f
        0x3eeede7d
    .end array-data

    :array_c4
    .array-data 4
        -0x421f4355
        0x3f7e7439
    .end array-data

    :array_c5
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_c6
    .array-data 4
        -0x446593ea
        0x3f7fff46    # 0.9999889f
    .end array-data

    :array_c7
    .array-data 4
        -0x40818bc5
        0x3de0bc15
    .end array-data

    :array_c8
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_c9
    .array-data 4
        -0x409c73d8
        0x3eea9718
    .end array-data

    :array_ca
    .array-data 4
        -0x415a2792
        -0x408dcd56
    .end array-data

    :array_cb
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_cc
    .array-data 4
        -0x40aec902
        -0x40ec7844
    .end array-data

    :array_cd
    .array-data 4
        0x3f5a46a6
        -0x40fa3d92
    .end array-data

    :array_ce
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_cf
    .array-data 4
        0x3e085106
        -0x4082474a
    .end array-data

    :array_d0
    .array-data 4
        0x3f322750
        0x3f37d727
    .end array-data

    :array_d1
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_d2
    .array-data 4
        0x3f70ba9f
        -0x4151cf50
    .end array-data

    :array_d3
    .array-data 4
        -0x40f37334
        0x3f55f773
    .end array-data

    :array_d4
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_d5
    .array-data 4
        0x3f3c8811
        0x3f2d2e7e
    .end array-data

    :array_d6
    .array-data 4
        -0x409086c2
        -0x414b0543
    .end array-data

    :array_d7
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_d8
    .array-data 4
        -0x417b39c0
        0x3f773e05
    .end array-data

    :array_d9
    .array-data 4
        0x3e104899
        -0x40828dd1
    .end array-data

    :array_da
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_db
    .array-data 4
        -0x408613f0
        0x3e5dcef1
    .end array-data

    :array_dc
    .array-data 4
        0x3f7f35fa
        -0x425f5138
    .end array-data

    :array_dd
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_de
    .array-data 4
        -0x40db467e
        -0x40bc0948
    .end array-data

    :array_df
    .array-data 4
        0x3e968c5c
        0x3f74aede
    .end array-data

    :array_e0
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_e1
    .array-data 4
        0x3ec330d8
        -0x40935551
    .end array-data

    :array_e2
    .array-data 4
        -0x40a1a157
        0x3efdacac
    .end array-data

    :array_e3
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_e4
    .array-data 4
        0x3f7ef97d
        -0x4248e087
    .end array-data

    :array_e5
    .array-data 4
        -0x40d3b57e
        -0x40c2a780
    .end array-data

    :array_e6
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_e7
    .array-data 4
        0x3f0a304b
        0x3f577fcb
    .end array-data

    :array_e8
    .array-data 4
        0x3f133397
        -0x40ae8dc5
    .end array-data

    :array_e9
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_ea
    .array-data 4
        -0x4101a072
        0x3f5e2b8d
    .end array-data

    :array_eb
    .array-data 4
        0x3f6c8359
        0x3ec3ef2f
    .end array-data

    :array_ec
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_ed
    .array-data 4
        -0x40803287
        -0x42df30bf
    .end array-data

    :array_ee
    .array-data 4
        -0x41cff198
        0x3f7c301d
    .end array-data

    :array_ef
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_f0
    .array-data 4
        -0x41254613
        -0x40988926
    .end array-data

    :array_f1
    .array-data 4
        -0x408048c0
        0x3d40f1c4
    .end array-data

    :array_f2
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_f3
    .array-data 4
        0x3f1aabb0
        -0x40b401e4
    .end array-data

    :array_f4
    .array-data 4
        -0x4178e5bf
        -0x408912c0
    .end array-data

    :array_f5
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_f6
    .array-data 4
        0x3f7c6480
        0x3e2b4cda
    .end array-data

    :array_f7
    .array-data 4
        0x3f623e7e
        -0x41106b9d
    .end array-data

    :array_f8
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_f9
    .array-data 4
        0x3e9d7392
        0x3f73982f
    .end array-data

    :array_fa
    .array-data 4
        0x3f26422e
        0x3f42aa02
    .end array-data

    :array_fb
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_fc
    .array-data 4
        -0x40cc686b
        0x3f366f76
    .end array-data

    :array_fd
    .array-data 4
        -0x40e64acf
        0x3f4cb818
    .end array-data

    :array_fe
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_ff
    .array-data 4
        -0x408b32f7
        -0x416a3855
    .end array-data

    :array_100
    .array-data 4
        -0x4096ae4d
        -0x412d4ddf
    .end array-data

    :array_101
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_102
    .array-data 4
        -0x41c4dd33
        -0x40844faa
    .end array-data

    :array_103
    .array-data 4
        0x3e4fa7bc
        -0x408551ab
    .end array-data

    :array_104
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_105
    .array-data 4
        0x3f4989c2
        -0x40e224f8
    .end array-data

    :array_106
    .array-data 4
        0x3f7ff7eb
        -0x437f558f
    .end array-data

    :array_107
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_108
    .array-data 4
        0x3f692747
        0x3ed36da4
    .end array-data

    :array_109
    .array-data 4
        0x3e6f0c08
        0x3f78ed40
    .end array-data

    :array_10a
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_10b
    .array-data 4
        0x3d6112fe
        0x3f7f9cfc
    .end array-data

    :array_10c
    .array-data 4
        -0x409a1ad5
        0x3ee13f94
    .end array-data

    :array_10d
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_10e
    .array-data 4
        -0x40a3dade
        0x3f02a915
    .end array-data

    :array_10f
    .array-data 4
        -0x40dff027
        -0x40b835ab
    .end array-data

    :array_110
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_111
    .array-data 4
        -0x40a65b60
        -0x40f93692
    .end array-data

    :array_112
    .array-data 4
        0x3f200ff6
        -0x40b835c2
    .end array-data

    :array_113
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_114
    .array-data 4
        0x3d970feb
        -0x4080b286
    .end array-data

    :array_115
    .array-data 4
        0x3f65e51a
        0x3ee13fd8
    .end array-data

    :array_116
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_117
    .array-data 4
        0x3f6b1aca
        -0x4135661b
    .end array-data

    :array_118
    .array-data 4
        -0x4190f366
        0x3f78ed38
    .end array-data

    :array_119
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_11a
    .array-data 4
        0x3f4686df
        0x3f21a05c
    .end array-data

    :array_11b
    .array-data 4
        -0x40800816
        -0x437f50d9
    .end array-data

    :array_11c
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_11d
    .array-data 4
        -0x41b1ebb0
        0x3f7ac323
    .end array-data

    :array_11e
    .array-data 4
        -0x41b058d7
        -0x408551a3
    .end array-data

    :array_11f
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_120
    .array-data 4
        -0x4089d4b9
        0x3e8c8652
    .end array-data

    :array_121
    .array-data 4
        0x3f6951c2
        -0x412d4e24
    .end array-data

    :array_122
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_123
    .array-data 4
        -0x40cfe0ea
        -0x40c6363b
    .end array-data

    :array_124
    .array-data 4
        0x3f19b513
        0x3f4cb82f
    .end array-data

    :array_125
    .array-data 4
        0x3ec3ef15
        0x3f6c835e
    .end array-data

    :array_126
    .array-data 4
        0x3ea69b4d
        -0x408deec8
    .end array-data

    :array_127
    .array-data 4
        -0x40d9bdb5
        0x3f42a9e9
    .end array-data

    :array_128
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_129
    .array-data 4
        0x3f7d27ac
        -0x41e7c28c
    .end array-data

    :array_12a
    .array-data 4
        -0x409dc193
        -0x41106b5a
    .end array-data

    :array_12b
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_12c
    .array-data 4
        0x3f16cc4d
        0x3f4edf2f
    .end array-data

    :array_12d
    .array-data 4
        0x3e871a8a
        -0x408912ca
    .end array-data

    :array_12e
    .array-data 4
        -0x413c10eb
        0x3f6c835e
    .end array-data

    :array_12f
    .array-data 4
        -0x411c9632
        0x3f655c9a
    .end array-data

    :array_130
    .array-data 4
        0x3f7fb73e
        0x3d40f41e
    .end array-data

    :array_131
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_132
    .array-data 4
        -0x40800daa
        0x3ca74477
    .end array-data

    :array_133
    .array-data 4
        0x3e300dd3
        0x3f7c3024
    .end array-data

    :array_134
    .array-data 4
        0x3f6c835e
        0x3ec3ef15
    .end array-data

    :array_135
    .array-data 4
        -0x410a0c25
        -0x409f78d3
    .end array-data

    :array_136
    .array-data 4
        -0x40937c99
        0x3ec3eeea
    .end array-data

    :array_137
    .array-data 4
        -0x40937ca2
        0x3ec3ef15
    .end array-data

    :array_138
    .array-data 4
        0x3f0e39e2
        -0x40ab24d4
    .end array-data

    :array_139
    .array-data 4
        -0x40eccc88
        -0x40ae8db0
    .end array-data

    :array_13a
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_13b
    .array-data 4
        0x3f7e7f70
        0x3ddd8a08
    .end array-data

    :array_13c
    .array-data 4
        0x3f7c5be0
        0x3e2c17bb
    .end array-data

    :array_13d
    .array-data 4
        0x3f74fa0b
        0x3e94a031
    .end array-data

    :array_13e
    .array-data 4
        0x3f7da07c
        0x3e0b1b05
    .end array-data

    :array_13f
    .array-data 4
        0x3f5fd935
        0x3ef86afb
    .end array-data

    :array_140
    .array-data 4
        0x3f226799
        0x3f45e403
    .end array-data

    :array_141
    .array-data 4
        0x3f6ae7be
        0x3ecb8634
    .end array-data

    :array_142
    .array-data 4
        0x3f2a0c72
        0x3f3f5cb5
    .end array-data

    :array_143
    .array-data 4
        0x3dc8bd36
        0x3f7ec46d
    .end array-data

    :array_144
    .array-data 4
        0x3f46d808
        0x3f213c78
    .end array-data

    :array_145
    .array-data 4
        0x3ec21328
        0x3f6ce564
    .end array-data

    :array_146
    .array-data 4
        -0x410ea516
        0x3f61c598
    .end array-data

    :array_147
    .array-data 4
        0x3f141ace
        0x3f50cefb
    .end array-data

    :array_148
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_149
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_14a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_14b
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_14c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_14d
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_14e
    .array-data 4
        0x3f5fd935
        -0x41079505
    .end array-data

    :array_14f
    .array-data 4
        0x3f226799
        -0x40ba1bfd
    .end array-data

    :array_150
    .array-data 4
        0x3f6ae7be
        -0x413479cc
    .end array-data

    :array_151
    .array-data 4
        0x3f7c5be0
        -0x41d3e845
    .end array-data

    :array_152
    .array-data 4
        0x3f74fa0b
        -0x416b5fcf
    .end array-data

    :array_153
    .array-data 4
        0x3f7da07c
        -0x41f4e4fb
    .end array-data

    :array_154
    .array-data 4
        -0x40c99085
        0x3f339790
    .end array-data

    :array_155
    .array-data 4
        -0x40f1c626
        -0x40ab24cf
    .end array-data

    :array_156
    .array-data 4
        -0x4156bc05
        0x3f719b0c
    .end array-data

    :array_157
    .array-data 4
        -0x420f488a
        0x3f7e39bc
    .end array-data

    :array_158
    .array-data 4
        -0x4084eb42
        0x3e47c5c2
    .end array-data

    :array_159
    .array-data 4
        0x3e53971b
        0x3f7a79aa
    .end array-data

    :array_15a
    .array-data 4
        -0x4081554d
        0x3dd0bdbe
    .end array-data

    :array_15b
    .array-data 4
        0x3f0e39da
        -0x40ab24cf
    .end array-data

    :array_15c
    .array-data 4
        -0x40ba5d5b
        0x3f22b71f
    .end array-data

    :array_15d
    .array-data 4
        -0x40a8efa2
        -0x40f5228c
    .end array-data

    :array_15e
    .array-data 4
        0x3f7b14be
        0x3e47c5c2
    .end array-data

    :array_15f
    .array-data 4
        -0x4082a3bf
        0x3e12abce
    .end array-data

    :array_160
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_161
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_162
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_163
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_164
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_165
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_166
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_167
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_168
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_169
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_16a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_16b
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_16c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_16d
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_16e
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_16f
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_170
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_171
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_172
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_173
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_174
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_175
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_176
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_177
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_178
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_179
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_17a
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_17b
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_17c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_17d
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_17e
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_17f
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_180
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_181
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_182
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_183
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_184
    .array-data 4
        -0x40985d41
        0x3ed9ffbd
    .end array-data

    :array_185
    .array-data 4
        -0x80000000
        -0x40800000    # -1.0f
    .end array-data

    :array_186
    .array-data 4
        -0x40ed7516
        0x3f51e861
    .end array-data

    :array_187
    .array-data 4
        -0x40985d41
        0x3ed9ffbd
    .end array-data

    :array_188
    .array-data 4
        -0x80000000
        -0x40800000    # -1.0f
    .end array-data

    :array_189
    .array-data 4
        -0x40ed7516
        0x3f51e861
    .end array-data

    :array_18a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_18b
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_18c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_18d
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_18e
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_18f
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_190
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_191
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_192
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_193
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_194
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_195
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_196
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_197
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_198
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_199
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_19a
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_19b
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_19c
    .array-data 4
        -0x40985d41
        0x3ed9ffbd
    .end array-data

    :array_19d
    .array-data 4
        -0x80000000
        -0x40800000    # -1.0f
    .end array-data

    :array_19e
    .array-data 4
        -0x40ed7516
        0x3f51e861
    .end array-data

    :array_19f
    .array-data 4
        -0x40985d41
        0x3ed9ffbd
    .end array-data

    :array_1a0
    .array-data 4
        -0x80000000
        -0x40800000    # -1.0f
    .end array-data

    :array_1a1
    .array-data 4
        -0x40ed7516
        0x3f51e861
    .end array-data

    :array_1a2
    .array-data 4
        -0x40e31887
        -0x40b5b866
    .end array-data

    :array_1a3
    .array-data 4
        0x3f3504f3
        0x3f3504f3
    .end array-data

    :array_1a4
    .array-data 4
        -0x40821ee6
        -0x41fc77bf
    .end array-data

    :array_1a5
    .array-data 4
        0x3e5f60f0
        0x3f79d5ae
    .end array-data

    :array_1a6
    .array-data 4
        -0x40cafb0d
        0x3f3504f3
    .end array-data

    :array_1a7
    .array-data 4
        0x3eecbb77
        0x3f62fe00
    .end array-data

    :array_1a8
    .array-data 4
        0x3f232e39
        -0x40babfa6
    .end array-data

    :array_1a9
    .array-data 4
        -0x40800000    # -1.0f
        0x0
    .end array-data

    :array_1aa
    .array-data 4
        -0x414f8af8
        -0x408faf23
    .end array-data

    :array_1ab
    .array-data 4
        -0x40985d41
        0x3ed9ffbd
    .end array-data

    :array_1ac
    .array-data 4
        -0x80000000
        -0x40800000    # -1.0f
    .end array-data

    :array_1ad
    .array-data 4
        -0x40ed7516
        0x3f51e861
    .end array-data

    :array_1ae
    .array-data 4
        -0x40e31887
        -0x40b5b866
    .end array-data

    :array_1af
    .array-data 4
        0x3f3504f3
        0x3f3504f3
    .end array-data

    :array_1b0
    .array-data 4
        -0x40821ee6
        -0x41fc77bf
    .end array-data

    :array_1b1
    .array-data 4
        -0x40e31887
        -0x40b5b866
    .end array-data

    :array_1b2
    .array-data 4
        0x3f3504f3
        0x3f3504f3
    .end array-data

    :array_1b3
    .array-data 4
        -0x40821ee6
        -0x41fc77bf
    .end array-data

    :array_1b4
    .array-data 4
        0x3f232e39
        -0x40babfa6
    .end array-data

    :array_1b5
    .array-data 4
        -0x40800000    # -1.0f
        0x0
    .end array-data

    :array_1b6
    .array-data 4
        -0x414f8af8
        -0x408faf23
    .end array-data

    :array_1b7
    .array-data 4
        0x3f232e39
        -0x40babfa6
    .end array-data

    :array_1b8
    .array-data 4
        -0x40800000    # -1.0f
        0x0
    .end array-data

    :array_1b9
    .array-data 4
        -0x414f8af8
        -0x408faf23
    .end array-data

    :array_1ba
    .array-data 4
        0x3f641900
        0x3ee87175
    .end array-data

    :array_1bb
    .array-data 4
        0x3f3504f3
        -0x40cafb0d
    .end array-data

    :array_1bc
    .array-data 4
        0x3f2c4a8d
        -0x40c2a78a
    .end array-data

    :array_1bd
    .array-data 4
        -0x40e31887
        -0x40b5b866
    .end array-data

    :array_1be
    .array-data 4
        0x3f3504f3
        0x3f3504f3
    .end array-data

    :array_1bf
    .array-data 4
        -0x40821ee6
        -0x41fc77bf
    .end array-data

    :array_1c0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7bef8c
        0x3f75a014
        0x3f650a08
        0x3f53b1f4
        0x3f3504f3
        0x3ee819b4
        0x0
    .end array-data

    :array_1c1
    .array-data 4
        0x0
        0x3e35bdf4
        0x3e9047cc
        0x3ee4b5bb
        0x3f0ff2d1
        0x3f3504f3
        0x3f642f56
        0x3f800000    # 1.0f
    .end array-data

    :array_1c2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1c3
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fe4f2
        0x3f7fbaa8
        0x3f7f49d7
        0x3f7ed12a
        0x3f7df473
        0x3f7bfdc3
        0x3f77da2b
    .end array-data

    :array_1c4
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7f9a68
        0x3f7efbb0
        0x3f7d54b6
        0x3f7b9103
        0x3f7858db
        0x3f710d58
        0x3f61d88e
    .end array-data

    :array_1c5
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7ef5eb
        0x3f7d56ad
        0x3f7906bb
        0x3f74701a
        0x3f6c1c50
        0x3f597492
        0x3f33886f
    .end array-data

    :array_1c6
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7e4517
        0x3f7b92b3
        0x3f746c03
        0x3f6cd7bd
        0x3f5f2ac2
        0x3f40e8ca
        0x3f051709
    .end array-data

    :array_1c7
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7d7e32
        0x3f799712    # 0.9749614f
        0x3f6f457a
        0x3f64622e
        0x3f50ddd9
        0x3f264bf4
        0x3ea9a503
    .end array-data

    :array_1c8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7cf0eb
        0x3f782efe
        0x3f6ba19d
        0x3f5e6dc2
        0x3f46dfc0
        0x3f1405fa
        0x3e53f708
    .end array-data

    :array_1c9
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c63ec
        0x3f76c80b
        0x3f680381
        0x3f5887c1
        0x3f3d0980
        0x3f024c96
        0x3db9707e
    .end array-data

    :array_1ca
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1cb
    .array-data 4
        0x0
        -0x4314a205
        -0x42c3a04a
        -0x426768a6
        -0x423b581f
        -0x41fed2bc
        -0x41cb7e5c
        -0x417fdaea
    .end array-data

    :array_1cc
    .array-data 4
        0x0
        -0x429c0425
        -0x4249a4bb
        -0x41ec8456
        -0x41c23ff9
        -0x41877e4a
        -0x41539b4b
        -0x410eec16
    .end array-data

    :array_1cd
    .array-data 4
        0x0
        -0x4247a335
        -0x41ecba56
        -0x41929e15
        -0x4167ddf2
        -0x413a2230
        -0x40f8e917
        -0x40c981a2
    .end array-data

    :array_1ce
    .array-data 4
        0x0
        -0x42124d0d
        -0x41c263bf
        -0x4167c3a8
        -0x413daa3d
        -0x41052441
        -0x40d7b568
        -0x40a550af
    .end array-data

    :array_1cf
    .array-data 4
        0x0
        -0x41f10a86
        -0x419c49ef
        -0x4149f42d
        -0x4118aead
        -0x40ebfa2a
        -0x40bd5e57
        -0x408e75f8
    .end array-data

    :array_1d0
    .array-data 4
        0x0
        -0x41e22c9d
        -0x4184e49a
        -0x4137dc76
        -0x4102884d
        -0x40decd0e
        -0x40af2241
        -0x40858b68
    .end array-data

    :array_1d1
    .array-data 4
        0x0
        -0x41d4a584
        -0x4177d6db
        -0x41279d5e
        -0x40f76ec4
        -0x40d35ed4
        -0x40a3a413
        -0x40810d35
    .end array-data

    :array_1d2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1d3
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fe4f2
        0x3f7fbaa8
        0x3f7f49d7
        0x3f7ed12a
        0x3f7df473
        0x3f7bfdc3
        0x3f77da2b
    .end array-data

    :array_1d4
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7f9a68
        0x3f7efbb0
        0x3f7d54b6
        0x3f7b9103
        0x3f7858db
        0x3f710d58
        0x3f61d88e
    .end array-data

    :array_1d5
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7f30a7
        0x3f7decf3
        0x3f7a8fa0
        0x3f76f9f5
        0x3f707554
        0x3f61cbd9
        0x3f43b868
    .end array-data

    :array_1d6
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7eba0b
        0x3f7cbd90
        0x3f7776ee
        0x3f71dbb7
        0x3f67b419
        0x3f510cae
        0x3f236d09
    .end array-data

    :array_1d7
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7e4517
        0x3f7b92b3
        0x3f746c03
        0x3f6cd7bd
        0x3f5f2ac2
        0x3f40e8ca
        0x3f051709
    .end array-data

    :array_1d8
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7daa7f
        0x3f7a0811
        0x3f706a7e
        0x3f664290
        0x3f54073a
        0x3f2c224c
        0x3ebe6fe1
    .end array-data

    :array_1d9
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7d30ae
        0x3f78d174
        0x3f6d45b4
        0x3f611c5a
        0x3f4b5df3
        0x3f1c34d6
        0x3e86388a
    .end array-data

    :array_1da
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7cd5a6
        0x3f77e98b
        0x3f6aee37
        0x3f5d48dc
        0x3f44f610
        0x3f108e59
        0x3e3c4da6
    .end array-data

    :array_1db
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c9370
        0x3f7740f6
        0x3f693b2b
        0x3f5a835b
        0x3f405648
        0x3f083726
        0x3e040c48
    .end array-data

    :array_1dc
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c63ec
        0x3f76c80b
        0x3f680381
        0x3f5887c1
        0x3f3d0980
        0x3f024c96
        0x3db9707e
    .end array-data

    :array_1dd
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c3120
        0x3f7646d0
        0x3f66b6c9
        0x3f566a7c
        0x3f3986a6
        0x3ef81310
        0x3d4e7c4a    # 0.0504115f
    .end array-data

    :array_1de
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c1472
        0x3f75fde3
        0x3f65fb2e
        0x3f553994
        0x3f378d34
        0x3ef10fea
        0x3ce6cb97
    .end array-data

    :array_1df
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c044d
        0x3f75d4d6
        0x3f6591a1
        0x3f548e20
        0x3f367144
        0x3eed21e7
        0x3c814fc9
    .end array-data

    :array_1e0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7bfb38
        0x3f75bdbf
        0x3f655647
        0x3f542dbd
        0x3f35d1bd
        0x3eeaed76
        0x3c112055
    .end array-data

    :array_1e1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7bf61d
        0x3f75b0c3
        0x3f6534e8
        0x3f53f78e
        0x3f357815
        0x3ee9b07f
        0x3ba30676
    .end array-data

    :array_1e2
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_1e3
    .array-data 4
        0x0
        -0x4314a205
        -0x42c3a04a
        -0x426768a6
        -0x423b581f
        -0x41fed2bc
        -0x41cb7e5c
        -0x417fdaea
    .end array-data

    :array_1e4
    .array-data 4
        0x0
        -0x429c0425
        -0x4249a4bb
        -0x41ec8456
        -0x41c23ff9
        -0x41877e4a
        -0x41539b4b
        -0x410eec16
    .end array-data

    :array_1e5
    .array-data 4
        0x0
        -0x425d3776
        -0x41fde79f
        -0x41ae0a90
        -0x417942c3
        -0x4150521e
        -0x410ebc7f
        -0x40dafc78
    .end array-data

    :array_1e6
    .array-data 4
        0x0
        -0x4233fe49
        -0x41dd1d13
        -0x417ce480
        -0x41582f07
        -0x41264a12
        -0x40ec3c56
        -0x40baf3ad
    .end array-data

    :array_1e7
    .array-data 4
        0x0
        -0x42124d0d
        -0x41c263bf
        -0x4167c3a8
        -0x413daa3d
        -0x41052441
        -0x40d7b568
        -0x40a550af
    .end array-data

    :array_1e8
    .array-data 4
        0x0
        -0x41f60a36
        -0x41a42c4c
        -0x415016d3
        -0x41203f4a
        -0x40f08ae7
        -0x40c282f1
        -0x40925df5
    .end array-data

    :array_1e9
    .array-data 4
        0x0
        -0x41e8b2f4
        -0x418f26a4
        -0x413fc5b8
        -0x410c2ff6
        -0x40e481f7
        -0x40b52e53
        -0x4088f3fc
    .end array-data

    :array_1ea
    .array-data 4
        0x0
        -0x41df7788
        -0x4180a432
        -0x413497b3
        -0x40ff4766
        -0x40dc7823
        -0x40acb822
        -0x40845d99
    .end array-data

    :array_1eb
    .array-data 4
        0x0
        -0x41d9145f
        -0x417b4fa8
        -0x412cea2f
        -0x40faa0d5
        -0x40d70e0a
        -0x40a73f88
        -0x4082232e
    .end array-data

    :array_1ec
    .array-data 4
        0x0
        -0x41d4a584
        -0x4177d6db
        -0x41279d5e
        -0x40f76ec4
        -0x40d35ed4
        -0x40a3a413
        -0x40810d35
    .end array-data

    :array_1ed
    .array-data 4
        0x0
        -0x41d008b5
        -0x41743b30
        -0x4122202e
        -0x40f422f2
        -0x40cf9a36
        -0x40a00e6c
        -0x40805354
    .end array-data

    :array_1ee
    .array-data 4
        0x0
        -0x41cd7bfe
        -0x41723d1e
        -0x411f1a61
        -0x40f253cf
        -0x40cd8c80
        -0x409e2661
        -0x40801a04
    .end array-data

    :array_1ef
    .array-data 4
        0x0
        -0x41cc10b6
        -0x41712163
        -0x411d6ca0
        -0x40f15312
        -0x40cc6a41
        -0x409d1cbc
        -0x4080082a
    .end array-data

    :array_1f0
    .array-data 4
        0x0
        -0x41cb45a5
        -0x417082d7
        -0x411c7cb2
        -0x40f0c3e3
        -0x40cbc8bf
        -0x409c8a20
        -0x40800292    # -0.9999608f
    .end array-data

    :array_1f1
    .array-data 4
        0x0
        -0x41cad3d9
        -0x41702a00
        -0x411bf654
        -0x40f073c0
        -0x40cb6e78
        -0x409c388e
        -0x408000d0    # -0.9999876f
    .end array-data

    :array_1f2
    .array-data 4
        0x3d65f8bb
        0x3d579b8f
        0x3d41b713
        0x3d0a9ced
        0x3ca9c9cc
        0x3b38d934
        0x3b38d934
        0x3b38d934
    .end array-data

    :array_1f3
    .array-data 4
        0x3dffcefc
        0x3df05f90
        0x3dd8a7d0
        0x3d9c0df7
        0x3d3ffe30
        0x3bd19245
        0x3bd19245
        0x3bd19245
    .end array-data

    :array_1f4
    .array-data 4
        0x3e485d89
        0x3e3d0a25
        0x3e2b619a
        0x3df9fbbd
        0x3d9b1b9b
        0x3c2a3388
        0x3c2a3388
        0x3c2a3388
    .end array-data

    :array_1f5
    .array-data 4
        0x3e9a5fb1
        0x3e92f88e
        0x3e870d5f
        0x3e4b386a
        0x3e0119cd
        0x3c8fda04
        0x3c8fda04
        0x3c8fda04
    .end array-data

    :array_1f6
    .array-data 4
        0x3ed0d10e
        0x3ec9355d
        0x3ebc7238
        0x3e950b71
        0x3e461815
        0x3ce44cd7
        0x3ce44cd7
        0x3ce44cd7
    .end array-data

    :array_1f7
    .array-data 4
        0x3f089b22
        0x3f05cd4b
        0x3f00dc8c
        0x3edead58
        0x3ea51a8e
        0x3d55cf91    # 0.052199904f
        0x3d55cf91    # 0.052199904f
        0x3d55cf91    # 0.052199904f
    .end array-data

    :array_1f8
    .array-data 4
        0x3f1f3a4b
        0x3f1dbe48
        0x3f1b10cd
        0x3f10c04d
        0x3ef71950
        0x3dd8b004
        0x3dd8b004
        0x3dd8b004
    .end array-data

    :array_1f9
    .array-data 4
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
    .end array-data

    :array_1fa
    .array-data 4
        0x3f4874b1
        0x3f49a043
        0x3f4bb14a
        0x3f5325a8
        0x3f603691
        0x3f7e9025
        0x3f7e9025
        0x3f7e9025
    .end array-data

    :array_1fb
    .array-data 4
        0x3f588183
        0x3f5a3ffd
        0x3f5d33f0
        0x3f668543
        0x3f725316
        0x3f7fa6a7
        0x3f7fa6a7
        0x3f7fa6a7
    .end array-data

    :array_1fc
    .array-data 4
        0x3f69bdb9
        0x3f6b6749
        0x3f6e0788
        0x3f74e9c0
        0x3f7b2a04
        0x3f7fe68c
        0x3f7fe68c
        0x3f7fe68c
    .end array-data

    :array_1fd
    .array-data 4
        0x3f741620
        0x3f7539e8
        0x3f76ef03
        0x3f7ae875
        0x3f7df512
        0x3f7ff5e5
        0x3f7ff5e5
        0x3f7ff5e5
    .end array-data

    :array_1fe
    .array-data 4
        0x3f7b0d2f
        0x3f7b9992
        0x3f7c639f
        0x3f7e15f3
        0x3f7f43c6
        0x3f7ffc77    # 0.99994606f
        0x3f7ffc77    # 0.99994606f
        0x3f7ffc77    # 0.99994606f
    .end array-data

    :array_1ff
    .array-data 4
        0x3f7dfec1
        0x3f7e3b08
        0x3f7e9041
        0x3f7f4177
        0x3f7fb7f7
        0x3f7ffea9    # 0.99997956f
        0x3f7ffea9    # 0.99997956f
        0x3f7ffea9    # 0.99997956f
    .end array-data

    :array_200
    .array-data 4
        0x3f7f98a0
        0x3f7fa525
        0x3f7fb6ab
        0x3f7fda76
        0x3f7ff1ec
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
    .end array-data

    :array_201
    .array-data 4
        0x3b4f3d2d
        0x3b422f32
        0x3b2e5337
        0x3af9127e
        0x3a986286
        0x3925b444
        0x3925b444
        0x3925b444
    .end array-data

    :array_202
    .array-data 4
        0x3bb84363
        0x3baca76e
        0x3b9b007c
        0x3b5d7529
        0x3b077d3e
        0x39936a22    # 2.81171E-4f
        0x39936a22    # 2.81171E-4f
        0x39936a22    # 2.81171E-4f
    .end array-data

    :array_203
    .array-data 4
        0x3c23d49e    # 0.009999422f
        0x3c19833e
        0x3c09d167
        0x3bc4ea54
        0x3b70f321
        0x3a031510    # 5.000392E-4f
        0x3a031510    # 5.000392E-4f
        0x3a031510    # 5.000392E-4f
    .end array-data

    :array_204
    .array-data 4
        0x3c91a732
        0x3c887c0b
        0x3c7512fa
        0x3c2f1af7
        0x3bd6473e
        0x3a69250f
        0x3a69250f
        0x3a69250f
    .end array-data

    :array_205
    .array-data 4
        0x3d01764f
        0x3cf2a812
        0x3cd9e594
        0x3c9bbdc2
        0x3c3ea0b7
        0x3acf7283
        0x3acf7283
        0x3acf7283
    .end array-data

    :array_206
    .array-data 4
        0x3d65f8bb
        0x3d579b8f
        0x3d41b713
        0x3d0a9ced
        0x3ca9c9cc
        0x3b38d934
        0x3b38d934
        0x3b38d934
    .end array-data

    :array_207
    .array-data 4
        0x3da22ae9
        0x3d982003
        0x3d88c994
        0x3d4413e3
        0x3cf06f91
        0x3b82f68b
        0x3b82f68b
        0x3b82f68b
    .end array-data

    :array_208
    .array-data 4
        0x3de45b39
        0x3dd67466    # 0.1047142f
        0x3dc12325
        0x3d8ae10c
        0x3d2aaaed
        0x3bba2a61
        0x3bba2a61
        0x3bba2a61
    .end array-data

    :array_209
    .array-data 4
        0x3e204ad8
        0x3e16dc96
        0x3e084960
        0x3dc547bb
        0x3d7382cc
        0x3c052a71
        0x3c052a71
        0x3c052a71
    .end array-data

    :array_20a
    .array-data 4
        0x3e5fb520
        0x3e5369b7
        0x3e40212c
        0x3e0ce04f
        0x3daf7e11
        0x3c41082c
        0x3c41082c
        0x3c41082c
    .end array-data

    :array_20b
    .array-data 4
        0x3e9a5fb1
        0x3e92f88e
        0x3e870d5f
        0x3e4b386a
        0x3e0119cd
        0x3c8fda04
        0x3c8fda04
        0x3c8fda04
    .end array-data

    :array_20c
    .array-data 4
        0x3ebd6024
        0x3eb5a4c5
        0x3ea8deda
        0x3e82e17d
        0x3e2a98ee
        0x3cc19d0b
        0x3cc19d0b
        0x3cc19d0b
    .end array-data

    :array_20d
    .array-data 4
        0x3ee5686f
        0x3ede2d84
        0x3ed1d95a
        0x3eaa1f6a
        0x3e681e67
        0x3d08d84f
        0x3d08d84f
        0x3d08d84f
    .end array-data

    :array_20e
    .array-data 4
        0x3f089b22
        0x3f05cd4b
        0x3f00dc8c
        0x3edead58
        0x3ea51a8e
        0x3d55cf91    # 0.052199904f
        0x3d55cf91    # 0.052199904f
        0x3d55cf91    # 0.052199904f
    .end array-data

    :array_20f
    .array-data 4
        0x3f1f3a4b
        0x3f1dbe48
        0x3f1b10cd
        0x3f10c04d
        0x3ef71950
        0x3dd8b004
        0x3dd8b004
        0x3dd8b004
    .end array-data

    :array_210
    .array-data 4
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
        0x3f3504f3
    .end array-data

    :array_211
    .array-data 4
        0x3f4874b1
        0x3f49a043
        0x3f4bb14a
        0x3f5325a8
        0x3f603691
        0x3f7e9025
        0x3f7e9025
        0x3f7e9025
    .end array-data

    :array_212
    .array-data 4
        0x3f588183
        0x3f5a3ffd
        0x3f5d33f0
        0x3f668543
        0x3f725316
        0x3f7fa6a7
        0x3f7fa6a7
        0x3f7fa6a7
    .end array-data

    :array_213
    .array-data 4
        0x3f64dd54
        0x3f66a416
        0x3f698284
        0x3f717481
        0x3f795613
        0x3f7fdb6a
        0x3f7fdb6a
        0x3f7fdb6a
    .end array-data

    :array_214
    .array-data 4
        0x3f6dd84f
        0x3f6f590d
        0x3f71acbd
        0x3f777e9b
        0x3f7c6c1e
        0x3f7fedb2
        0x3f7fedb2
        0x3f7fedb2
    .end array-data

    :array_215
    .array-data 4
        0x3f741620
        0x3f7539e8
        0x3f76ef03
        0x3f7ae875
        0x3f7df512
        0x3f7ff5e5
        0x3f7ff5e5
        0x3f7ff5e5
    .end array-data

    :array_216
    .array-data 4
        0x3f79d0f9
        0x3f7a7c0f
        0x3f7b741c
        0x3f7d90d9
        0x3f7f0ef3
        0x3f7ffb74    # 0.9999306f
        0x3f7ffb74    # 0.9999306f
        0x3f7ffb74    # 0.9999306f
    .end array-data

    :array_217
    .array-data 4
        0x3f7cd818
        0x3f7d34df
        0x3f7db8f8
        0x3f7ecf3c
        0x3f7f8c15
        0x3f7ffdd6    # 0.999967f
        0x3f7ffdd6    # 0.999967f
        0x3f7ffdd6    # 0.999967f
    .end array-data

    :array_218
    .array-data 4
        0x3f7e6754
        0x3f7e97b5
        0x3f7edbed
        0x3f7f6925
        0x3f7fc716
        0x3f7ffef1    # 0.99998385f
        0x3f7ffef1    # 0.99998385f
        0x3f7ffef1    # 0.99998385f
    .end array-data

    :array_219
    .array-data 4
        0x3f7f3239
        0x3f7f4af4
        0x3f7f6da9
        0x3f7fb4de
        0x3f7fe3c4
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
    .end array-data

    :array_21a
    .array-data 4
        0x3f7f98a0
        0x3f7fa525
        0x3f7fb6ab
        0x3f7fda76
        0x3f7ff1ec
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
    .end array-data

    :array_21b
    .array-data 4
        0x3f7fdf42
        0x3f7fe33e
        0x3f7fe8d0
        0x3f7ff428
        0x3f7ffb90    # 0.9999323f
        0x3f7fffeb    # 0.99999875f
        0x3f7fffeb    # 0.99999875f
        0x3f7fffeb    # 0.99999875f
    .end array-data

    :array_21c
    .array-data 4
        0x3f7ff5a4
        0x3f7ff6e7
        0x3f7ff8ab
        0x3f7ffc42    # 0.9999429f
        0x3f7ffe99    # 0.9999786f
        0x3f7ffff9    # 0.9999996f
        0x3f7ffff9    # 0.9999996f
        0x3f7ffff9    # 0.9999996f
    .end array-data

    :array_21d
    .array-data 4
        0x3f7ffcb9    # 0.99995f
        0x3f7ffd20    # 0.99995613f
        0x3f7ffdae    # 0.9999646f
        0x3f7ffed1    # 0.99998194f
        0x3f7fff8f    # 0.99999326f
        0x3f7ffffe    # 0.9999999f
        0x3f7ffffe    # 0.9999999f
        0x3f7ffffe    # 0.9999999f
    .end array-data

    :array_21e
    .array-data 4
        0x3f7ffef7    # 0.9999842f
        0x3f7fff17    # 0.9999861f
        0x3f7fff44    # 0.9999888f
        0x3f7fffa0    # 0.9999943f
        0x3f7fffdc    # 0.99999785f
        0x3f7fffff    # 0.99999994f
        0x3f7fffff    # 0.99999994f
        0x3f7fffff    # 0.99999994f
    .end array-data

    :array_21f
    .array-data 4
        0x3f7fffac    # 0.999995f
        0x3f7fffb6    # 0.9999956f
        0x3f7fffc5    # 0.9999965f
        0x3f7fffe2    # 0.9999982f
        0x3f7ffff5    # 0.99999934f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_220
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7bef8c
        0x3f75a014
        0x3f650a08
        0x3f53b1f4
        0x3f397d58
        0x3f397d58
        0x3f397d58
    .end array-data

    :array_221
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c26ef
        0x3f763710
        0x3f66efa4
        0x3f57fb9d
        0x3f48e101
        0x3f48e101
        0x3f48e101
    .end array-data

    :array_222
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7cb6e3
        0x3f77b9b6
        0x3f6b7f3e
        0x3f60e5d1
        0x3f58af31
        0x3f58af31
        0x3f58af31
    .end array-data

    :array_223
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7dc956
        0x3f7a8588    # 0.9786f
        0x3f731967
        0x3f6d7ec7
        0x3f69d059
        0x3f69d059
        0x3f69d059
    .end array-data

    :array_224
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7eb145
        0x3f7ccee4
        0x3f78bcf0
        0x3f75e20d
        0x3f741ecd
        0x3f741ecd
        0x3f741ecd
    .end array-data

    :array_225
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7f6bee
        0x3f7e9a54
        0x3f7ce54a
        0x3f7bbff9
        0x3f7b1084
        0x3f7b1084
        0x3f7b1084
    .end array-data

    :array_226
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fc271
        0x3f7f6c01
        0x3f7eba71
        0x3f7e4553
        0x3f7e0010
        0x3f7e0010
        0x3f7e0010
    .end array-data

    :array_227
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7ff36e
        0x3f7fe1db
        0x3f7fbe0c
        0x3f7fa6a5
        0x3f7f98e2
        0x3f7f98e2
        0x3f7f98e2
    .end array-data

    :array_228
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7bef8c
        0x3f75a014
        0x3f650a08
        0x3f53b1f4
        0x3f397d58
        0x3f397d58
        0x3f397d58
    .end array-data

    :array_229
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7c26ef
        0x3f763710
        0x3f66efa4
        0x3f57fb9d
        0x3f48e101
        0x3f48e101
        0x3f48e101
    .end array-data

    :array_22a
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7cb6e3
        0x3f77b9b6
        0x3f6b7f3e
        0x3f60e5d1
        0x3f58af31
        0x3f58af31
        0x3f58af31
    .end array-data

    :array_22b
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7d6e00
        0x3f799a3f
        0x3f70b323
        0x3f69b865
        0x3f64f5dd
        0x3f64f5dd
        0x3f64f5dd
    .end array-data

    :array_22c
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7e1f04
        0x3f7b5fbd
        0x3f75408a
        0x3f70c491
        0x3f6de6a2
        0x3f6de6a2
        0x3f6de6a2
    .end array-data

    :array_22d
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7eb145
        0x3f7ccee4
        0x3f78bcf0
        0x3f75e20d
        0x3f741ecd
        0x3f741ecd
        0x3f741ecd
    .end array-data

    :array_22e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7f48fd
        0x3f7e4512
        0x3f7c23b4
        0x3f7ab2ec
        0x3f79d530
        0x3f79d530
        0x3f79d530
    .end array-data

    :array_22f
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fa011
        0x3f7f18ef
        0x3f7e01b6
        0x3f7d484e
        0x3f7cda2e
        0x3f7cda2e
        0x3f7cda2e
    .end array-data

    :array_230
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fced0
        0x3f7f89d2
        0x3f7efc64
        0x3f7e9f53
        0x3f7e685e
        0x3f7e685e
        0x3f7e685e
    .end array-data

    :array_231
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fe710
        0x3f7fc429
        0x3f7f7ce7    # 0.9979996f
        0x3f7f4e3a
        0x3f7f32bd
        0x3f7f32bd
        0x3f7f32bd
    .end array-data

    :array_232
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7ff36e
        0x3f7fe1db
        0x3f7fbe0c
        0x3f7fa6a5
        0x3f7f98e2
        0x3f7f98e2
        0x3f7f98e2
    .end array-data

    :array_233
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7ffc02    # 0.9999391f
        0x3f7ff66f
        0x3f7feb17
        0x3f7fe3b0
        0x3f7fdf57
        0x3f7fdf57
        0x3f7fdf57
    .end array-data

    :array_234
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7ffebc    # 0.9999807f
        0x3f7ffcf9    # 0.9999538f
        0x3f7ff962
        0x3f7ff70a
        0x3f7ff5ab
        0x3f7ff5ab
        0x3f7ff5ab
    .end array-data

    :array_235
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fff9a    # 0.9999939f
        0x3f7fff0b    # 0.9999854f
        0x3f7ffde8    # 0.99996805f
        0x3f7ffd2b    # 0.9999568f
        0x3f7ffcbb    # 0.9999501f
        0x3f7ffcbb    # 0.9999501f
        0x3f7ffcbb    # 0.9999501f
    .end array-data

    :array_236
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fffe0    # 0.9999981f
        0x3f7fffb2    # 0.99999535f
        0x3f7fff56    # 0.99998987f
        0x3f7fff1b    # 0.99998635f
        0x3f7ffef7    # 0.9999842f
        0x3f7ffef7    # 0.9999842f
        0x3f7ffef7    # 0.9999842f
    .end array-data

    :array_237
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7ffff6    # 0.9999994f
        0x3f7fffe8    # 0.99999857f
        0x3f7fffca    # 0.9999968f
        0x3f7fffb7    # 0.99999565f
        0x3f7fffac    # 0.999995f
        0x3f7fffac    # 0.999995f
        0x3f7fffac    # 0.999995f
    .end array-data

    :array_238
    .array-data 4
        0x0
        0x3e35bdf4
        0x3e9047cc
        0x3ee4b5bb
        0x3f0ff2d1
        0x3f306f92
        0x3f306f92
        0x3f306f92
    .end array-data

    :array_239
    .array-data 4
        0x0
        0x3e30e05d
        0x3e8c33a5
        0x3edcf2b7
        0x3f096e74
        0x3f1eb190
        0x3f1eb190
        0x3f1eb190
    .end array-data

    :array_23a
    .array-data 4
        0x0
        0x3e23885f    # 0.1596999f
        0x3e811f2e
        0x3ec8c51e
        0x3ef49908
        0x3f0852a0
        0x3f0852a0
        0x3f0852a0
    .end array-data

    :array_23b
    .array-data 4
        0x0
        0x3e065e4a
        0x3e52b5d3
        0x3ea07bdf
        0x3ebf1f89
        0x3ed07d94
        0x3ed07d94
        0x3ed07d94
    .end array-data

    :array_23c
    .array-data 4
        0x0
        0x3dceba00
        0x3e21326c
        0x3e722b72
        0x3e8e8386
        0x3e9a28ca
        0x3e9a28ca
        0x3e9a28ca
    .end array-data

    :array_23d
    .array-data 4
        0x0
        0x3d899792
        0x3dd5acb8
        0x3e1efc70
        0x3e39d10b
        0x3e481abc
        0x3e481abc
        0x3e481abc
    .end array-data

    :array_23e
    .array-data 4
        0x0
        0x3d317d68
        0x3d898ea6
        0x3dcbe1bb
        0x3deda2da
        0x3dff7bd0
        0x3dff7bd0
        0x3dff7bd0
    .end array-data

    :array_23f
    .array-data 4
        0x0
        0x3ca072f1
        0x3cf8704c
        0x3d37b6a8
        0x3d55d1fa
        0x3d65aee7
        0x3d65aee7
        0x3d65aee7
    .end array-data

    :array_240
    .array-data 4
        0x0
        0x3e35bdf4
        0x3e9047cc
        0x3ee4b5bb
        0x3f0ff2d1
        0x3f306f92
        0x3f306f92
        0x3f306f92
    .end array-data

    :array_241
    .array-data 4
        0x0
        0x3e30e05d
        0x3e8c33a5
        0x3edcf2b7
        0x3f096e74
        0x3f1eb190
        0x3f1eb190
        0x3f1eb190
    .end array-data

    :array_242
    .array-data 4
        0x0
        0x3e23885f    # 0.1596999f
        0x3e811f2e
        0x3ec8c51e
        0x3ef49908
        0x3f0852a0
        0x3f0852a0
        0x3f0852a0
    .end array-data

    :array_243
    .array-data 4
        0x0
        0x3e10bdf8
        0x3e637e51
        0x3eae5a0b
        0x3ed0e8e9
        0x3ee50671
        0x3ee50671
        0x3ee50671
    .end array-data

    :array_244
    .array-data 4
        0x0
        0x3df7ab57
        0x3e41c9e4
        0x3e92cc45
        0x3eadf9ab
        0x3ebd181e
        0x3ebd181e
        0x3ebd181e
    .end array-data

    :array_245
    .array-data 4
        0x0
        0x3dceba00
        0x3e21326c
        0x3e722b72
        0x3e8e8386
        0x3e9a28ca
        0x3e9a28ca
        0x3e9a28ca
    .end array-data

    :array_246
    .array-data 4
        0x0
        0x3d98f26d
        0x3dedb45a
        0x3e3129fd
        0x3e4f4efa
        0x3e5f69bf
        0x3e5f69bf
        0x3e5f69bf
    .end array-data

    :array_247
    .array-data 4
        0x0
        0x3d5d8ae3
        0x3dabd39e
        0x3dff12d3
        0x3e14cf0f
        0x3e201634
        0x3e201634
        0x3e201634
    .end array-data

    :array_248
    .array-data 4
        0x0
        0x3d1eaacd
        0x3d75df83
        0x3db61c54
        0x3dd42e8c
        0x3de41137
        0x3de41137
        0x3de41137
    .end array-data

    :array_249
    .array-data 4
        0x0
        0x3ce1f91f
        0x3d2efea5
        0x3d817964
        0x3d96befc
        0x3da1f6ab
        0x3da1f6ab
        0x3da1f6ab
    .end array-data

    :array_24a
    .array-data 4
        0x0
        0x3ca072f1
        0x3cf8704c
        0x3d37b6a8
        0x3d55d1fa
        0x3d65aee7
        0x3d65aee7
        0x3d65aee7
    .end array-data

    :array_24b
    .array-data 4
        0x0
        0x3c34d1ff
        0x3c8bf784
        0x3cceec68
        0x3cf0c6a8
        0x3d014cb8
        0x3d014cb8
        0x3d014cb8
    .end array-data

    :array_24c
    .array-data 4
        0x0
        0x3bcb7e55
        0x3c1d8349
        0x3c68d51b
        0x3c87737f
        0x3c917874
        0x3c917874
        0x3c917874
    .end array-data

    :array_24d
    .array-data 4
        0x0
        0x3b64f261
        0x3bb12e33
        0x3c02f45e
        0x3c185c87
        0x3c23a133
        0x3c23a133
        0x3c23a133
    .end array-data

    :array_24e
    .array-data 4
        0x0
        0x3b00bf82
        0x3b475c22
        0x3b934c0f
        0x3bab5996
        0x3bb80be0
        0x3bb80be0
        0x3bb80be0
    .end array-data

    :array_24f
    .array-data 4
        0x0
        0x3a90e2e1
        0x3ae00016
        0x3b25b2f6
        0x3b40aa96
        0x3b4eebda
        0x3b4eebda
        0x3b4eebda
    .end array-data

    :array_250
    .array-data 4
        0x3fb4bbda
        0x3fb39a08
        0x3fb1852d
        0x3fac985d
        0x3fa547a9
        0x3f9917c1
        0x3f8dbe61
        0x3f800000    # 1.0f
        0x3f612e97
        0x3f4130a6
        0x3f13a7d9
        0x3eda514a
        0x3e8dae05
        0x3e34e254
        0x3da29d52
    .end array-data

    :array_251
    .array-data 4
        0x3fb504b8
        0x3fb50438
        0x3fb502a2
        0x3fb4fda0
        0x3fb4edcc
        0x3fb4bbda
        0x3fb47371
        0x3fb3e3fa
        0x3fb2c9ad
        0x3fb0a594
        0x3fac985d
        0x3fa82e89
        0x3fa1d4ea
        0x3f9917c1
        0x3f8dbe61
        0x3f800000    # 1.0f
        0x3f612e97
        0x3f4130a6
        0x3f223749
        0x3f05e8a4
        0x3eda514a
        0x3e9e2f67
        0x3e62b009
        0x3e2178ef
        0x3de556f3
        0x3da29d52
        0x3d371651
        0x3ccdfc3e
        0x3c67b173
        0x3c024b8b
        0x3b928acf
    .end array-data

    :array_252
    .array-data 4
        0x3f800000    # 1.0f
        0x3f3504f3
        0x0
        -0x40cafb0d
        -0x40800000    # -1.0f
        -0x40cafb0d
        -0x80000000
        0x3f3504f3
        0x3f800000    # 1.0f
    .end array-data

    :array_253
    .array-data 4
        0x0
        0x3f3504f3
        0x3f800000    # 1.0f
        0x3f3504f3
        0x0
        -0x40cafb0d
        -0x40800000    # -1.0f
        -0x40cafb0d
        -0x80000000
    .end array-data
.end method
