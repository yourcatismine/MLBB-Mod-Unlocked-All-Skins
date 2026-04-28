.class Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;
.super Ljava/lang/Object;
.source "NoiseEnvelope.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/SBRConstants;


# static fields
.field private static final E_deq_tab:[F

.field private static final E_pan_tab:[F

.field private static final Q_div2_tab:[F

.field private static final Q_div2_tab_left:[[F

.field private static final Q_div2_tab_right:[[F

.field private static final Q_div_tab:[F

.field private static final Q_div_tab_left:[[F

.field private static final Q_div_tab_right:[[F


# direct methods
.method static constructor <clinit>()V
    .locals 25

    const/16 v0, 0x40

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->E_deq_tab:[F

    const/16 v0, 0x1f

    new-array v1, v0, [F

    fill-array-data v1, :array_1

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div2_tab:[F

    new-array v1, v0, [[F

    const/16 v2, 0xd

    new-array v3, v2, [F

    fill-array-data v3, :array_2

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [F

    fill-array-data v3, :array_3

    const/4 v5, 0x1

    aput-object v3, v1, v5

    new-array v3, v2, [F

    fill-array-data v3, :array_4

    const/4 v6, 0x2

    aput-object v3, v1, v6

    new-array v3, v2, [F

    fill-array-data v3, :array_5

    const/4 v7, 0x3

    aput-object v3, v1, v7

    new-array v3, v2, [F

    fill-array-data v3, :array_6

    const/4 v8, 0x4

    aput-object v3, v1, v8

    new-array v3, v2, [F

    fill-array-data v3, :array_7

    const/4 v9, 0x5

    aput-object v3, v1, v9

    new-array v3, v2, [F

    fill-array-data v3, :array_8

    const/4 v10, 0x6

    aput-object v3, v1, v10

    new-array v3, v2, [F

    fill-array-data v3, :array_9

    const/4 v11, 0x7

    aput-object v3, v1, v11

    new-array v3, v2, [F

    fill-array-data v3, :array_a

    const/16 v12, 0x8

    aput-object v3, v1, v12

    new-array v3, v2, [F

    fill-array-data v3, :array_b

    const/16 v13, 0x9

    aput-object v3, v1, v13

    new-array v3, v2, [F

    fill-array-data v3, :array_c

    const/16 v14, 0xa

    aput-object v3, v1, v14

    new-array v3, v2, [F

    fill-array-data v3, :array_d

    const/16 v15, 0xb

    aput-object v3, v1, v15

    new-array v3, v2, [F

    fill-array-data v3, :array_e

    const/16 v16, 0xc

    aput-object v3, v1, v16

    new-array v3, v2, [F

    fill-array-data v3, :array_f

    aput-object v3, v1, v2

    new-array v3, v2, [F

    fill-array-data v3, :array_10

    const/16 v17, 0xe

    aput-object v3, v1, v17

    new-array v3, v2, [F

    fill-array-data v3, :array_11

    const/16 v18, 0xf

    aput-object v3, v1, v18

    new-array v3, v2, [F

    fill-array-data v3, :array_12

    const/16 v19, 0x10

    aput-object v3, v1, v19

    new-array v3, v2, [F

    fill-array-data v3, :array_13

    const/16 v20, 0x11

    aput-object v3, v1, v20

    new-array v3, v2, [F

    fill-array-data v3, :array_14

    const/16 v21, 0x12

    aput-object v3, v1, v21

    new-array v3, v2, [F

    fill-array-data v3, :array_15

    const/16 v22, 0x13

    aput-object v3, v1, v22

    new-array v3, v2, [F

    fill-array-data v3, :array_16

    const/16 v23, 0x14

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_17

    const/16 v23, 0x15

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_18

    const/16 v23, 0x16

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_19

    const/16 v23, 0x17

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_1a

    const/16 v23, 0x18

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_1b

    const/16 v15, 0x19

    aput-object v3, v1, v15

    new-array v3, v2, [F

    fill-array-data v3, :array_1c

    const/16 v24, 0x1a

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_1d

    const/16 v24, 0x1b

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_1e

    const/16 v24, 0x1c

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_1f

    const/16 v24, 0x1d

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_20

    const/16 v24, 0x1e

    aput-object v3, v1, v24

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div2_tab_left:[[F

    new-array v1, v0, [[F

    new-array v3, v2, [F

    fill-array-data v3, :array_21

    aput-object v3, v1, v4

    new-array v3, v2, [F

    fill-array-data v3, :array_22

    aput-object v3, v1, v5

    new-array v3, v2, [F

    fill-array-data v3, :array_23

    aput-object v3, v1, v6

    new-array v3, v2, [F

    fill-array-data v3, :array_24

    aput-object v3, v1, v7

    new-array v3, v2, [F

    fill-array-data v3, :array_25

    aput-object v3, v1, v8

    new-array v3, v2, [F

    fill-array-data v3, :array_26

    aput-object v3, v1, v9

    new-array v3, v2, [F

    fill-array-data v3, :array_27

    aput-object v3, v1, v10

    new-array v3, v2, [F

    fill-array-data v3, :array_28

    aput-object v3, v1, v11

    new-array v3, v2, [F

    fill-array-data v3, :array_29

    aput-object v3, v1, v12

    new-array v3, v2, [F

    fill-array-data v3, :array_2a

    aput-object v3, v1, v13

    new-array v3, v2, [F

    fill-array-data v3, :array_2b

    aput-object v3, v1, v14

    new-array v3, v2, [F

    fill-array-data v3, :array_2c

    const/16 v23, 0xb

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_2d

    aput-object v3, v1, v16

    new-array v3, v2, [F

    fill-array-data v3, :array_2e

    aput-object v3, v1, v2

    new-array v3, v2, [F

    fill-array-data v3, :array_2f

    aput-object v3, v1, v17

    new-array v3, v2, [F

    fill-array-data v3, :array_30

    aput-object v3, v1, v18

    new-array v3, v2, [F

    fill-array-data v3, :array_31

    aput-object v3, v1, v19

    new-array v3, v2, [F

    fill-array-data v3, :array_32

    aput-object v3, v1, v20

    new-array v3, v2, [F

    fill-array-data v3, :array_33

    aput-object v3, v1, v21

    new-array v3, v2, [F

    fill-array-data v3, :array_34

    aput-object v3, v1, v22

    new-array v3, v2, [F

    fill-array-data v3, :array_35

    const/16 v24, 0x14

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_36

    const/16 v24, 0x15

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_37

    const/16 v24, 0x16

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_38

    const/16 v24, 0x17

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_39

    const/16 v24, 0x18

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_3a

    aput-object v3, v1, v15

    new-array v3, v2, [F

    fill-array-data v3, :array_3b

    const/16 v24, 0x1a

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_3c

    const/16 v24, 0x1b

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_3d

    const/16 v24, 0x1c

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_3e

    const/16 v24, 0x1d

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_3f

    const/16 v24, 0x1e

    aput-object v3, v1, v24

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div2_tab_right:[[F

    new-array v1, v0, [F

    fill-array-data v1, :array_40

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div_tab:[F

    new-array v1, v0, [[F

    new-array v3, v2, [F

    fill-array-data v3, :array_41

    aput-object v3, v1, v4

    new-array v3, v2, [F

    fill-array-data v3, :array_42

    aput-object v3, v1, v5

    new-array v3, v2, [F

    fill-array-data v3, :array_43

    aput-object v3, v1, v6

    new-array v3, v2, [F

    fill-array-data v3, :array_44

    aput-object v3, v1, v7

    new-array v3, v2, [F

    fill-array-data v3, :array_45

    aput-object v3, v1, v8

    new-array v3, v2, [F

    fill-array-data v3, :array_46

    aput-object v3, v1, v9

    new-array v3, v2, [F

    fill-array-data v3, :array_47

    aput-object v3, v1, v10

    new-array v3, v2, [F

    fill-array-data v3, :array_48

    aput-object v3, v1, v11

    new-array v3, v2, [F

    fill-array-data v3, :array_49

    aput-object v3, v1, v12

    new-array v3, v2, [F

    fill-array-data v3, :array_4a

    aput-object v3, v1, v13

    new-array v3, v2, [F

    fill-array-data v3, :array_4b

    aput-object v3, v1, v14

    new-array v3, v2, [F

    fill-array-data v3, :array_4c

    const/16 v23, 0xb

    aput-object v3, v1, v23

    new-array v3, v2, [F

    fill-array-data v3, :array_4d

    aput-object v3, v1, v16

    new-array v3, v2, [F

    fill-array-data v3, :array_4e

    aput-object v3, v1, v2

    new-array v3, v2, [F

    fill-array-data v3, :array_4f

    aput-object v3, v1, v17

    new-array v3, v2, [F

    fill-array-data v3, :array_50

    aput-object v3, v1, v18

    new-array v3, v2, [F

    fill-array-data v3, :array_51

    aput-object v3, v1, v19

    new-array v3, v2, [F

    fill-array-data v3, :array_52

    aput-object v3, v1, v20

    new-array v3, v2, [F

    fill-array-data v3, :array_53

    aput-object v3, v1, v21

    new-array v3, v2, [F

    fill-array-data v3, :array_54

    aput-object v3, v1, v22

    new-array v3, v2, [F

    fill-array-data v3, :array_55

    const/16 v24, 0x14

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_56

    const/16 v24, 0x15

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_57

    const/16 v24, 0x16

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_58

    const/16 v24, 0x17

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_59

    const/16 v24, 0x18

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_5a

    aput-object v3, v1, v15

    new-array v3, v2, [F

    fill-array-data v3, :array_5b

    const/16 v24, 0x1a

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_5c

    const/16 v24, 0x1b

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_5d

    const/16 v24, 0x1c

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_5e

    const/16 v24, 0x1d

    aput-object v3, v1, v24

    new-array v3, v2, [F

    fill-array-data v3, :array_5f

    const/16 v24, 0x1e

    aput-object v3, v1, v24

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div_tab_left:[[F

    new-array v0, v0, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_60

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_61

    aput-object v1, v0, v5

    new-array v1, v2, [F

    fill-array-data v1, :array_62

    aput-object v1, v0, v6

    new-array v1, v2, [F

    fill-array-data v1, :array_63

    aput-object v1, v0, v7

    new-array v1, v2, [F

    fill-array-data v1, :array_64

    aput-object v1, v0, v8

    new-array v1, v2, [F

    fill-array-data v1, :array_65

    aput-object v1, v0, v9

    new-array v1, v2, [F

    fill-array-data v1, :array_66

    aput-object v1, v0, v10

    new-array v1, v2, [F

    fill-array-data v1, :array_67

    aput-object v1, v0, v11

    new-array v1, v2, [F

    fill-array-data v1, :array_68

    aput-object v1, v0, v12

    new-array v1, v2, [F

    fill-array-data v1, :array_69

    aput-object v1, v0, v13

    new-array v1, v2, [F

    fill-array-data v1, :array_6a

    aput-object v1, v0, v14

    new-array v1, v2, [F

    fill-array-data v1, :array_6b

    const/16 v3, 0xb

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_6c

    aput-object v1, v0, v16

    new-array v1, v2, [F

    fill-array-data v1, :array_6d

    aput-object v1, v0, v2

    new-array v1, v2, [F

    fill-array-data v1, :array_6e

    aput-object v1, v0, v17

    new-array v1, v2, [F

    fill-array-data v1, :array_6f

    aput-object v1, v0, v18

    new-array v1, v2, [F

    fill-array-data v1, :array_70

    aput-object v1, v0, v19

    new-array v1, v2, [F

    fill-array-data v1, :array_71

    aput-object v1, v0, v20

    new-array v1, v2, [F

    fill-array-data v1, :array_72

    aput-object v1, v0, v21

    new-array v1, v2, [F

    fill-array-data v1, :array_73

    aput-object v1, v0, v22

    new-array v1, v2, [F

    fill-array-data v1, :array_74

    const/16 v3, 0x14

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_75

    const/16 v3, 0x15

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_76

    const/16 v3, 0x16

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_77

    const/16 v3, 0x17

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_78

    const/16 v3, 0x18

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_79

    aput-object v1, v0, v15

    new-array v1, v2, [F

    fill-array-data v1, :array_7a

    const/16 v3, 0x1a

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_7b

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_7c

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_7d

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_7e

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div_tab_right:[[F

    new-array v0, v15, [F

    fill-array-data v0, :array_7f

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->E_pan_tab:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x42800000    # 64.0f
        0x43000000    # 128.0f
        0x43800000    # 256.0f
        0x44000000    # 512.0f
        0x44800000    # 1024.0f
        0x45000000    # 2048.0f
        0x45800000    # 4096.0f
        0x46000000    # 8192.0f
        0x46800000    # 16384.0f
        0x47000000    # 32768.0f
        0x47800000    # 65536.0f
        0x48000000    # 131072.0f
        0x48800000    # 262144.0f
        0x49000000    # 524288.0f
        0x49800020    # 1048580.0f
        0x49fffff0    # 2097150.0f
        0x4a7ffff0    # 4194300.0f
        0x4b000002    # 8388610.0f
        0x4b7ffff0    # 1.67772E7f
        0x4bfffff0    # 3.35544E7f
        0x4c800004    # 6.71089E7f
        0x4d000011    # 1.34218E8f
        0x4d7fffe4    # 2.68435E8f
        0x4e000001    # 5.36871E8f
        0x4e7fffe4
        0x4effffe4
        0x4f800005
        0x4ffffff7
        0x5080000f    # 1.71799E10f
        0x50ffffed
        0x51800003
        0x52000003
        0x52800003
        0x53000003
        0x537fffe7
        0x53ffffe7
        0x54800007
        0x54fffffa
        0x55800007
        0x56000007
        0x567ffff5
        0x56ffffc6
        0x57800001
        0x58000001
        0x58800001    # 1.1259E15f
        0x59000001    # 2.2518E15f
        0x59800001
        0x5a000001
        0x5a800001
        0x5b000001
        0x5b800001
        0x5bffffea    # 1.44115E17f
        0x5c7fffea    # 2.8823E17f
        0x5d000004
        0x5d7fffea    # 1.15292E18f
        0x5dffffea
        0x5e800007
        0x5efffffc
        0x5f7fffd8    # 1.84467E19f
        0x60000003
        0x60800003
        0x61000003
        0x61800003
        0x62000003
    .end array-data

    :array_1
    .array-data 4
        0x3f7c0fbb
        0x3f783e10
        0x3f70f0e9
        0x3f638e3b
        0x3f4ccccd    # 0.8f
        0x3f2aaab0
        0x3f000000    # 0.5f
        0x3eaaaa9f
        0x3e4ccccd    # 0.2f
        0x3de38e2a    # 0.111111f
        0x3d70f0e9
        0x3cf83dff    # 0.030303f
        0x3c7c0fb0
        0x3bfe03fc
        0x3b7f00fc
        0x3aff8053
        0x3a7fc014
        0x39ffe006
        0x397fefff
        0x38fff7c7
        0x387ffbf7
        0x37fffde6
        0x377fff30
        0x36ffff88
        0x367fffb4
        0x35ffffb4    # 1.90734E-6f
        0x357fffe9
        0x34fffffa
        0x3480000f
        0x33ffffd7
        0x337ffff3
    .end array-data

    :array_2
    .array-data 4
        0x3cf82f1b
        0x3de35bd5    # 0.111015f
        0x3eaa393f
        0x3f29c843
        0x3f61fc7e
        0x3f76603d
        0x3f7c0fbb
        0x3f7d8634
        0x3f7de482
        0x3f7dfc1a
        0x3f7e0200
        0x3f7e0382
        0x3f7e03d5
    .end array-data

    :array_3
    .array-data 4
        0x3c7c002c
        0x3d70b84a
        0x3e4c297c    # 0.199377f
        0x3efe03f7    # 0.496124f
        0x3f4a4580
        0x3f6d7300
        0x3f783e10
        0x3f7b1887
        0x3f7bd1cc    # 0.98367f
        0x3f7c0043
        0x3f7c0bdd
        0x3f7c0ed0
        0x3f7c0f88
    .end array-data

    :array_4
    .array-data 4
        0x3bfdf437
        0x3cf80205
        0x3de2c4d6
        0x3ea8e842
        0x3f272f01
        0x3f5d67cb
        0x3f70f0e9
        0x3f76603d
        0x3f77c5ef
        0x3f781ffb
        0x3f783687
        0x3f783c29
        0x3f783d9b
    .end array-data

    :array_5
    .array-data 4
        0x3b7ef10c    # 0.0038901f
        0x3c7bd19d    # 0.0153698f
        0x3d700f0c
        0x3e4a4591    # 0.197531f
        0x3ef83dff
        0x3f430c35
        0x3f638e3b
        0x3f6d7300
        0x3f700f02
        0x3f70b84a
        0x3f70e2c1    # 0.94096f
        0x3f70ed5f
        0x3f70f00f
    .end array-data

    :array_6
    .array-data 4
        0x3aff7038
        0x3bfdc4fd
        0x3cf74e4b
        0x3de07033
        0x3ea3d70a    # 0.32f
        0x3f1d89df
        0x3f4ccccd    # 0.8f
        0x3f5d67cb
        0x3f61fc7e
        0x3f63293d
        0x3f6374ef
        0x3f6387df
        0x3f638ca8
    .end array-data

    :array_7
    .array-data 4
        0x3a7fb01b
        0x3b7ec192
        0x3c7b18a5    # 0.0153257f
        0x3d6d7300    # 0.057971f
        0x3e430c24    # 0.190476f
        0x3ee38e2a    # 0.444444f
        0x3f2aaab0
        0x3f430c35
        0x3f4a4580
        0x3f4c297c
        0x3f4ca3d7
        0x3f4cc294
        0x3f4cca3e    # 0.799961f
    .end array-data

    :array_8
    .array-data 4
        0x39ffd00d    # 4.87924E-4f
        0x3aff4092
        0x3bfd08ea
        0x3cf48975
        0x3dd79421
        0x3e92491b    # 0.285714f
        0x3f000000    # 0.5f
        0x3f1d89df
        0x3f272f01
        0x3f29c843
        0x3f2a71de    # 0.6658f
        0x3f2a9c78
        0x3f2aa716
    .end array-data

    :array_9
    .array-data 4
        0x397fdfe3
        0x3a7f8042
        0x3b7e03fc
        0x3c783dff
        0x3d638e45
        0x3e2aaac1    # 0.166667f
        0x3eaaaa9f
        0x3ee38e2a    # 0.444444f
        0x3ef83dff
        0x3efe03f7    # 0.496124f
        0x3eff8034
        0x3effe005
        0x3efff801    # 0.499939f
    .end array-data

    :array_a
    .array-data 4
        0x38ffe836
        0x39ffa023
        0x3afe8251
        0x3bfa2332
        0x3cea0e92
        0x3dba2e8d
        0x3e4ccccd    # 0.2f
        0x3e92491b    # 0.285714f
        0x3ea3d70a    # 0.32f
        0x3ea8e842
        0x3eaa393f
        0x3eaa8e2e
        0x3eaaa38c
    .end array-data

    :array_b
    .array-data 4
        0x387febf8
        0x397fb01b
        0x3a7ec189
        0x3b7b1890
        0x3c6d7336
        0x3d430c24    # 0.047619f
        0x3de38e2a    # 0.111111f
        0x3e2aaac1    # 0.166667f
        0x3e430c24    # 0.190476f
        0x3e4a4591    # 0.197531f
        0x3e4c297c    # 0.199377f
        0x3e4ca3e8
        0x3e4cc294    # 0.199961f
    .end array-data

    :array_c
    .array-data 4
        0x37ffee02
        0x38ffb7e4
        0x39fee147    # 4.86145E-4f
        0x3afb940b
        0x3bef2eb7
        0x3cc7cdf5
        0x3d70f0e9
        0x3dba2e8d
        0x3dd79421
        0x3de07033
        0x3de2c4d6
        0x3de35bd5    # 0.111015f
        0x3de38195
    .end array-data

    :array_d
    .array-data 4
        0x377feede    # 1.52548E-5f
        0x387fbc14
        0x397ef140
        0x3a7bd1c8
        0x3b700ef1    # 0.003663f
        0x3c4a459e
        0x3cf83dff    # 0.030303f
        0x3d430c24    # 0.047619f
        0x3d638e45
        0x3d6d7300    # 0.057971f
        0x3d700f0c
        0x3d70b84a
        0x3d70e2c1    # 0.05881f
    .end array-data

    :array_e
    .array-data 4
        0x36ffef78
        0x37ffbe1f
        0x38fef94d
        0x39fbf0b8
        0x3af07faf
        0x3bcb8727
        0x3c7c0fb0
        0x3cc7cdf5
        0x3cea0e92
        0x3cf48975
        0x3cf74e4b
        0x3cf80205
        0x3cf82f1b
    .end array-data

    :array_f
    .array-data 4
        0x367fefba
        0x377fbf31
        0x387efd0f
        0x397c004a
        0x3a70b853
        0x3b4c2964
        0x3bfe03fc
        0x3c4a459e
        0x3c6d7336
        0x3c783dff
        0x3c7b18a5    # 0.0153257f
        0x3c7bd19d    # 0.0153698f
        0x3c7c002c
    .end array-data

    :array_10
    .array-data 4
        0x35ffefe6
        0x36ffbf89
        0x37fefefe
        0x38fc0813
        0x39f0d4a5
        0x3acc7aed
        0x3b7f00fc
        0x3bcb8727
        0x3bef2eb7
        0x3bfa2332
        0x3bfd08ea
        0x3bfdc4fd
        0x3bfdf437
    .end array-data

    :array_11
    .array-data 4
        0x357feff7
        0x367fbfcb
        0x377f0011
        0x387c0bd5
        0x3970e2df
        0x3a4ca3dd    # 7.8064E-4f
        0x3aff8053
        0x3b4c2964
        0x3b700ef1    # 0.003663f
        0x3b7b1890
        0x3b7e03fc
        0x3b7ec192
        0x3b7ef10c    # 0.0038901f
    .end array-data

    :array_12
    .array-data 4
        0x34fff009
        0x35ffbfcb
        0x36ff007f
        0x37fc0ddf
        0x38f0ea1f
        0x39ccb844
        0x3a7fc014
        0x3acc7aed
        0x3af07faf
        0x3afb940b
        0x3afe8251
        0x3aff4092
        0x3aff7038
    .end array-data

    :array_13
    .array-data 4
        0x347fefe6    # 2.3836E-7f
        0x357fc000
        0x367f00c1
        0x377c0ebb
        0x3870ed73
        0x394cc277
        0x39ffe006
        0x3a4ca3dd    # 7.8064E-4f
        0x3a70b853
        0x3a7bd1c8
        0x3a7ec189
        0x3a7f8042
        0x3a7fb01b
    .end array-data

    :array_14
    .array-data 4
        0x33ffefe6    # 1.1918E-7f
        0x34ffc012
        0x35ff00c1    # 1.89992E-6f
        0x36fc0f3f
        0x37f0ef2b
        0x38ccc7ac
        0x397fefff
        0x39ccb844
        0x39f0d4a5
        0x39fbf0b8
        0x39fee147    # 4.86145E-4f
        0x39ffa023
        0x39ffd00d    # 4.87924E-4f
    .end array-data

    :array_15
    .array-data 4
        0x337ff002    # 5.95901E-8f
        0x347fc012
        0x357f00f6
        0x367c0f97    # 3.756E-6f
        0x3770f006    # 1.4361E-5f
        0x384cca32
        0x38fff7c7
        0x394cc277
        0x3970e2df
        0x397c004a
        0x397ef140
        0x397fb01b
        0x397fdfe3
    .end array-data

    :array_16
    .array-data 4
        0x32ffefe6    # 2.9795E-8f
        0x33ffc012
        0x34ff0107
        0x35fc0f97    # 1.878E-6f
        0x36f0f08a
        0x37cccb98
        0x387ffbf7
        0x38ccc7ac
        0x38f0ea1f
        0x38fc0813
        0x38fef94d
        0x38ffb7e4
        0x38ffe836
    .end array-data

    :array_17
    .array-data 4
        0x327fefe6
        0x337fc012
        0x347f0107
        0x357c0fba
        0x3670f0b6
        0x374ccc3c
        0x37fffde6
        0x384cca32
        0x3870ed73
        0x387c0bd5
        0x387efd0f
        0x387fbc14
        0x387febf8
    .end array-data

    :array_18
    .array-data 4
        0x31ffeffc
        0x32ffbff6
        0x33ff00c1    # 1.18745E-7f
        0x34fc0fba
        0x35f0f0e2
        0x36cccc7e
        0x377fff30
        0x37cccb98
        0x37f0ef2b
        0x37fc0ddf
        0x37fefefe
        0x37ffbe1f
        0x37ffee02
    .end array-data

    :array_19
    .array-data 4
        0x317feffc
        0x327fbff6
        0x337f00f9
        0x347c0fdd    # 2.34751E-7f
        0x3570f0e2
        0x364cccaa
        0x36ffff88
        0x374ccc3c
        0x3770f006    # 1.4361E-5f
        0x377c0ebb
        0x377f0011
        0x377fbf31
        0x377feede    # 1.52548E-5f
    .end array-data

    :array_1a
    .array-data 4
        0x30ffeffc
        0x31ffc00c
        0x32ff0115
        0x33fc0f97
        0x34f0f0f4    # 4.48788E-7f
        0x35ccccd6
        0x367fffb4
        0x36cccc7e
        0x36f0f08a
        0x36fc0f3f
        0x36ff007f
        0x36ffbf89
        0x36ffef78
    .end array-data

    :array_1b
    .array-data 4
        0x307feffc
        0x317fc023
        0x327f0115
        0x337c0fb3
        0x3470f0f4    # 2.24394E-7f
        0x354cccc5
        0x35ffffb4    # 1.90734E-6f
        0x364cccaa
        0x3670f0b6
        0x367c0f97    # 3.756E-6f
        0x367f00c1
        0x367fbfcb
        0x367fefba
    .end array-data

    :array_1c
    .array-data 4
        0x2ffff00e
        0x30ffc023
        0x31ff00ff    # 7.42159E-9f
        0x32fc0fb3
        0x33f0f0f4    # 1.12197E-7f
        0x34ccccd6
        0x357fffe9
        0x35ccccd6
        0x35f0f0e2
        0x35fc0f97    # 1.878E-6f
        0x35ff00c1    # 1.89992E-6f
        0x35ffbfcb
        0x35ffefe6
    .end array-data

    :array_1d
    .array-data 4
        0x2f7ff00e
        0x307fc011
        0x317f00e8
        0x327c0fb3
        0x3370f0f4    # 5.60985E-8f
        0x344cccd6
        0x34fffffa
        0x354cccc5
        0x3570f0e2
        0x357c0fba
        0x357f00f6
        0x357fc000
        0x357feff7
    .end array-data

    :array_1e
    .array-data 4
        0x2efff00e
        0x2fffc011
        0x30ff0115    # 1.8554E-9f
        0x31fc0fc9
        0x32f0f0d8
        0x33ccccc8
        0x3480000f
        0x34ccccd6
        0x34f0f0f4    # 4.48788E-7f
        0x34fc0fba
        0x34ff0107
        0x34ffc012
        0x34fff009
    .end array-data

    :array_1f
    .array-data 4
        0x2e7ff00e
        0x2f7fbfed
        0x307f0103
        0x317c0fc9
        0x3270f0d8
        0x334cccc8
        0x33ffffd7
        0x344cccd6
        0x3470f0f4    # 2.24394E-7f
        0x347c0fdd    # 2.34751E-7f
        0x347f0107
        0x347fc012
        0x347fefe6    # 2.3836E-7f
    .end array-data

    :array_20
    .array-data 4
        0x2dffeff2
        0x2effc035
        0x2fff00f1
        0x30fc0fc9
        0x31f0f0ee
        0x32cccce4
        0x337ffff3
        0x33ccccc8
        0x33f0f0f4    # 1.12197E-7f
        0x33fc0f97
        0x33ff00c1    # 1.18745E-7f
        0x33ffc012
        0x33ffefe6    # 1.1918E-7f
    .end array-data

    :array_21
    .array-data 4
        0x3f7e03d5
        0x3f7e0382
        0x3f7e0200
        0x3f7dfc1a
        0x3f7de482
        0x3f7d8634
        0x3f7c0fbb
        0x3f76603d
        0x3f61fc7e
        0x3f29c843
        0x3eaa393f
        0x3de35bd5    # 0.111015f
        0x3cf82f1b
    .end array-data

    :array_22
    .array-data 4
        0x3f7c0f88
        0x3f7c0ed0
        0x3f7c0bdd
        0x3f7c0043
        0x3f7bd1cc    # 0.98367f
        0x3f7b1887
        0x3f783e10
        0x3f6d7300
        0x3f4a4580
        0x3efe03f7    # 0.496124f
        0x3e4c297c    # 0.199377f
        0x3d70b84a
        0x3c7c002c
    .end array-data

    :array_23
    .array-data 4
        0x3f783d9b
        0x3f783c29
        0x3f783687
        0x3f781ffb
        0x3f77c5ef
        0x3f76603d
        0x3f70f0e9
        0x3f5d67cb
        0x3f272f01
        0x3ea8e842
        0x3de2c4d6
        0x3cf80205
        0x3bfdf437
    .end array-data

    :array_24
    .array-data 4
        0x3f70f00f
        0x3f70ed5f
        0x3f70e2c1    # 0.94096f
        0x3f70b84a
        0x3f700f02
        0x3f6d7300
        0x3f638e3b
        0x3f430c35
        0x3ef83dff
        0x3e4a4591    # 0.197531f
        0x3d700f0c
        0x3c7bd19d    # 0.0153698f
        0x3b7ef10c    # 0.0038901f
    .end array-data

    :array_25
    .array-data 4
        0x3f638ca8
        0x3f6387df
        0x3f6374ef
        0x3f63293d
        0x3f61fc7e
        0x3f5d67cb
        0x3f4ccccd    # 0.8f
        0x3f1d89df
        0x3ea3d70a    # 0.32f
        0x3de07033
        0x3cf74e4b
        0x3bfdc4fd
        0x3aff7038
    .end array-data

    :array_26
    .array-data 4
        0x3f4cca3e    # 0.799961f
        0x3f4cc294
        0x3f4ca3d7
        0x3f4c297c
        0x3f4a4580
        0x3f430c35
        0x3f2aaab0
        0x3ee38e2a    # 0.444444f
        0x3e430c24    # 0.190476f
        0x3d6d7300    # 0.057971f
        0x3c7b18a5    # 0.0153257f
        0x3b7ec192
        0x3a7fb01b
    .end array-data

    :array_27
    .array-data 4
        0x3f2aa716
        0x3f2a9c78
        0x3f2a71de    # 0.6658f
        0x3f29c843
        0x3f272f01
        0x3f1d89df
        0x3f000000    # 0.5f
        0x3e92491b    # 0.285714f
        0x3dd79421
        0x3cf48975
        0x3bfd08ea
        0x3aff4092
        0x39ffd00d    # 4.87924E-4f
    .end array-data

    :array_28
    .array-data 4
        0x3efff801    # 0.499939f
        0x3effe005
        0x3eff8034
        0x3efe03f7    # 0.496124f
        0x3ef83dff
        0x3ee38e2a    # 0.444444f
        0x3eaaaa9f
        0x3e2aaac1    # 0.166667f
        0x3d638e45
        0x3c783dff
        0x3b7e03fc
        0x3a7f8042
        0x397fdfe3
    .end array-data

    :array_29
    .array-data 4
        0x3eaaa38c
        0x3eaa8e2e
        0x3eaa393f
        0x3ea8e842
        0x3ea3d70a    # 0.32f
        0x3e92491b    # 0.285714f
        0x3e4ccccd    # 0.2f
        0x3dba2e8d
        0x3cea0e92
        0x3bfa2332
        0x3afe8251
        0x39ffa023
        0x38ffe836
    .end array-data

    :array_2a
    .array-data 4
        0x3e4cc294    # 0.199961f
        0x3e4ca3e8
        0x3e4c297c    # 0.199377f
        0x3e4a4591    # 0.197531f
        0x3e430c24    # 0.190476f
        0x3e2aaac1    # 0.166667f
        0x3de38e2a    # 0.111111f
        0x3d430c24    # 0.047619f
        0x3c6d7336
        0x3b7b1890
        0x3a7ec189
        0x397fb01b
        0x387febf8
    .end array-data

    :array_2b
    .array-data 4
        0x3de38195
        0x3de35bd5    # 0.111015f
        0x3de2c4d6
        0x3de07033
        0x3dd79421
        0x3dba2e8d
        0x3d70f0e9
        0x3cc7cdf5
        0x3bef2eb7
        0x3afb940b
        0x39fee147    # 4.86145E-4f
        0x38ffb7e4
        0x37ffee02
    .end array-data

    :array_2c
    .array-data 4
        0x3d70e2c1    # 0.05881f
        0x3d70b84a
        0x3d700f0c
        0x3d6d7300    # 0.057971f
        0x3d638e45
        0x3d430c24    # 0.047619f
        0x3cf83dff    # 0.030303f
        0x3c4a459e
        0x3b700ef1    # 0.003663f
        0x3a7bd1c8
        0x397ef140
        0x387fbc14
        0x377feede    # 1.52548E-5f
    .end array-data

    :array_2d
    .array-data 4
        0x3cf82f1b
        0x3cf80205
        0x3cf74e4b
        0x3cf48975
        0x3cea0e92
        0x3cc7cdf5
        0x3c7c0fb0
        0x3bcb8727
        0x3af07faf
        0x39fbf0b8
        0x38fef94d
        0x37ffbe1f
        0x36ffef78
    .end array-data

    :array_2e
    .array-data 4
        0x3c7c002c
        0x3c7bd19d    # 0.0153698f
        0x3c7b18a5    # 0.0153257f
        0x3c783dff
        0x3c6d7336
        0x3c4a459e
        0x3bfe03fc
        0x3b4c2964
        0x3a70b853
        0x397c004a
        0x387efd0f
        0x377fbf31
        0x367fefba
    .end array-data

    :array_2f
    .array-data 4
        0x3bfdf437
        0x3bfdc4fd
        0x3bfd08ea
        0x3bfa2332
        0x3bef2eb7
        0x3bcb8727
        0x3b7f00fc
        0x3acc7aed
        0x39f0d4a5
        0x38fc0813
        0x37fefefe
        0x36ffbf89
        0x35ffefe6
    .end array-data

    :array_30
    .array-data 4
        0x3b7ef10c    # 0.0038901f
        0x3b7ec192
        0x3b7e03fc
        0x3b7b1890
        0x3b700ef1    # 0.003663f
        0x3b4c2964
        0x3aff8053
        0x3a4ca3dd    # 7.8064E-4f
        0x3970e2df
        0x387c0bd5
        0x377f0011
        0x367fbfcb
        0x357feff7
    .end array-data

    :array_31
    .array-data 4
        0x3aff7038
        0x3aff4092
        0x3afe8251
        0x3afb940b
        0x3af07faf
        0x3acc7aed
        0x3a7fc014
        0x39ccb844
        0x38f0ea1f
        0x37fc0ddf
        0x36ff007f
        0x35ffbfcb
        0x34fff009
    .end array-data

    :array_32
    .array-data 4
        0x3a7fb01b
        0x3a7f8042
        0x3a7ec189
        0x3a7bd1c8
        0x3a70b853
        0x3a4ca3dd    # 7.8064E-4f
        0x39ffe006
        0x394cc277
        0x3870ed73
        0x377c0ebb
        0x367f00c1
        0x357fc000
        0x347fefe6    # 2.3836E-7f
    .end array-data

    :array_33
    .array-data 4
        0x39ffd00d    # 4.87924E-4f
        0x39ffa023
        0x39fee147    # 4.86145E-4f
        0x39fbf0b8
        0x39f0d4a5
        0x39ccb844
        0x397fefff
        0x38ccc7ac
        0x37f0ef2b
        0x36fc0f3f
        0x35ff00c1    # 1.89992E-6f
        0x34ffc012
        0x33ffefe6    # 1.1918E-7f
    .end array-data

    :array_34
    .array-data 4
        0x397fdfe3
        0x397fb01b
        0x397ef140
        0x397c004a
        0x3970e2df
        0x394cc277
        0x38fff7c7
        0x384cca32
        0x3770f006    # 1.4361E-5f
        0x367c0f97    # 3.756E-6f
        0x357f00f6
        0x347fc012
        0x337ff002    # 5.95901E-8f
    .end array-data

    :array_35
    .array-data 4
        0x38ffe836
        0x38ffb7e4
        0x38fef94d
        0x38fc0813
        0x38f0ea1f
        0x38ccc7ac
        0x387ffbf7
        0x37cccb98
        0x36f0f08a
        0x35fc0f97    # 1.878E-6f
        0x34ff0107
        0x33ffc012
        0x32ffefe6    # 2.9795E-8f
    .end array-data

    :array_36
    .array-data 4
        0x387febf8
        0x387fbc14
        0x387efd0f
        0x387c0bd5
        0x3870ed73
        0x384cca32
        0x37fffde6
        0x374ccc3c
        0x3670f0b6
        0x357c0fba
        0x347f0107
        0x337fc012
        0x327fefe6
    .end array-data

    :array_37
    .array-data 4
        0x37ffee02
        0x37ffbe1f
        0x37fefefe
        0x37fc0ddf
        0x37f0ef2b
        0x37cccb98
        0x377fff30
        0x36cccc7e
        0x35f0f0e2
        0x34fc0fba
        0x33ff00c1    # 1.18745E-7f
        0x32ffbff6
        0x31ffeffc
    .end array-data

    :array_38
    .array-data 4
        0x377feede    # 1.52548E-5f
        0x377fbf31
        0x377f0011
        0x377c0ebb
        0x3770f006    # 1.4361E-5f
        0x374ccc3c
        0x36ffff88
        0x364cccaa
        0x3570f0e2
        0x347c0fdd    # 2.34751E-7f
        0x337f00f9
        0x327fbff6
        0x317feffc
    .end array-data

    :array_39
    .array-data 4
        0x36ffef78
        0x36ffbf89
        0x36ff007f
        0x36fc0f3f
        0x36f0f08a
        0x36cccc7e
        0x367fffb4
        0x35ccccd6
        0x34f0f0f4    # 4.48788E-7f
        0x33fc0f97
        0x32ff0115
        0x31ffc00c
        0x30ffeffc
    .end array-data

    :array_3a
    .array-data 4
        0x367fefba
        0x367fbfcb
        0x367f00c1
        0x367c0f97    # 3.756E-6f
        0x3670f0b6
        0x364cccaa
        0x35ffffb4    # 1.90734E-6f
        0x354cccc5
        0x3470f0f4    # 2.24394E-7f
        0x337c0fb3
        0x327f0115
        0x317fc023
        0x307feffc
    .end array-data

    :array_3b
    .array-data 4
        0x35ffefe6
        0x35ffbfcb
        0x35ff00c1    # 1.89992E-6f
        0x35fc0f97    # 1.878E-6f
        0x35f0f0e2
        0x35ccccd6
        0x357fffe9
        0x34ccccd6
        0x33f0f0f4    # 1.12197E-7f
        0x32fc0fb3
        0x31ff00ff    # 7.42159E-9f
        0x30ffc023
        0x2ffff00e
    .end array-data

    :array_3c
    .array-data 4
        0x357feff7
        0x357fc000
        0x357f00f6
        0x357c0fba
        0x3570f0e2
        0x354cccc5
        0x34fffffa
        0x344cccd6
        0x3370f0f4    # 5.60985E-8f
        0x327c0fb3
        0x317f00e8
        0x307fc011
        0x2f7ff00e
    .end array-data

    :array_3d
    .array-data 4
        0x34fff009
        0x34ffc012
        0x34ff0107
        0x34fc0fba
        0x34f0f0f4    # 4.48788E-7f
        0x34ccccd6
        0x3480000f
        0x33ccccc8
        0x32f0f0d8
        0x31fc0fc9
        0x30ff0115    # 1.8554E-9f
        0x2fffc011
        0x2efff00e
    .end array-data

    :array_3e
    .array-data 4
        0x347fefe6    # 2.3836E-7f
        0x347fc012
        0x347f0107
        0x347c0fdd    # 2.34751E-7f
        0x3470f0f4    # 2.24394E-7f
        0x344cccd6
        0x33ffffd7
        0x334cccc8
        0x3270f0d8
        0x317c0fc9
        0x307f0103
        0x2f7fbfed
        0x2e7ff00e
    .end array-data

    :array_3f
    .array-data 4
        0x33ffefe6    # 1.1918E-7f
        0x33ffc012
        0x33ff00c1    # 1.18745E-7f
        0x33fc0f97
        0x33f0f0f4    # 1.12197E-7f
        0x33ccccc8
        0x337ffff3
        0x32cccce4
        0x31f0f0ee
        0x30fc0fc9
        0x2fff00f1
        0x2effc035
        0x2dffeff2
    .end array-data

    :array_40
    .array-data 4
        0x3c7c0fb0
        0x3cf83dff    # 0.030303f
        0x3d70f0e9
        0x3de38e2a    # 0.111111f
        0x3e4ccccd    # 0.2f
        0x3eaaaa9f
        0x3f000000    # 0.5f
        0x3f2aaab0
        0x3f4ccccd    # 0.8f
        0x3f638e3b
        0x3f70f0e9
        0x3f783e10
        0x3f7c0fbb
        0x3f7e03f7
        0x3f7f0100
        0x3f7f8045
        0x3f7fc009
        0x3f7fe005
        0x3f7ff002
        0x3f7ff801
        0x3f7ffc01    # 0.999939f
        0x3f7ffdf8    # 0.999969f
        0x3f7fff04    # 0.999985f
        0x3f7fff7a    # 0.999992f
        0x3f7fffbd    # 0.999996f
        0x3f7fffde    # 0.999998f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_41
    .array-data 4
        0x3f783e85
        0x3f639485
        0x3f2ae361
        0x3eac6f7a
        0x3df01c0d
        0x3d19fc2b
        0x3c7c0fb0
        0x3c1e73de
        0x3c06e166
        0x3c00fa06
        0x3bfefffb
        0x3bfe42fc    # 0.00775945f
        0x3bfe13c2
    .end array-data

    :array_42
    .array-data 4
        0x3f7c0ffe
        0x3f70f473    # 0.94123f
        0x3f4cf5a1    # 0.800623f
        0x3f00fe04
        0x3e56e9ff    # 0.209877f
        0x3d9467e7
        0x3cf83dff    # 0.030303f
        0x3c9cef5a
        0x3c85c78a
        0x3c7ff010
        0x3c7d07fe    # 0.0154438f
        0x3c7c4dc4
        0x3c7c1f35
    .end array-data

    :array_43
    .array-data 4
        0x3f7e0419
        0x3f783ff7
        0x3f63a765
        0x3f2b8bdf
        0x3eb1a1fd
        0x3e0a60d4
        0x3d70f0e9
        0x3d19fc2b
        0x3d03a125
        0x3cfc0061
        0x3cf92ec0    # 0.0304178f
        0x3cf87a2f
        0x3cf84d19
    .end array-data

    :array_44
    .array-data 4
        0x3f7f0111
        0x3f7c10b6
        0x3f70ff11
        0x3f4d6e9c
        0x3f03e100
        0x3e73cf2d    # 0.238095f
        0x3de38e2a    # 0.111111f
        0x3d9467e7
        0x3d7f0ffb
        0x3d747b32
        0x3d71d39d
        0x3d7129a3
        0x3d70ff11    # 0.058837f
    .end array-data

    :array_45
    .array-data 4
        0x3f7f8045
        0x3f7e047d
        0x3f784589
        0x3f63f1fa
        0x3f2e147b    # 0.68f
        0x3ec4ec42
        0x3e4ccccd    # 0.2f
        0x3e0a60d4
        0x3df01c0d
        0x3de6b617
        0x3de4588a    # 0.111497f
        0x3de3c105    # 0.111208f
        0x3de39abf
    .end array-data

    :array_46
    .array-data 4
        0x3f7fc01a
        0x3f7f0143
        0x3f7c1398
        0x3f7128d0    # 0.942029f
        0x3f4f3cf7    # 0.809524f
        0x3f0e38eb    # 0.555556f
        0x3eaaaa9f
        0x3e73cf2d    # 0.238095f
        0x3e56e9ff    # 0.209877f
        0x3e4f5a10
        0x3e4d70a4
        0x3e4cf5b2
        0x3e4cd706    # 0.200039f
    .end array-data

    :array_47
    .array-data 4
        0x3f7fe005
        0x3f7f8067
        0x3f7e05ee
        0x3f785baf
        0x3f650d7c
        0x3f36db73
        0x3f000000    # 0.5f
        0x3ec4ec42
        0x3eb1a1fd
        0x3eac6f7a
        0x3eab1c43    # 0.3342f
        0x3eaac711    # 0.33355f
        0x3eaab1d5    # 0.333388f
    .end array-data

    :array_48
    .array-data 4
        0x3f7ff002
        0x3f7fc01a
        0x3f7f01fc
        0x3f7c1f00
        0x3f71c715    # 0.944444f
        0x3f555550
        0x3f2aaab0
        0x3f0e38eb    # 0.555556f
        0x3f03e100
        0x3f00fe04
        0x3f003fe6
        0x3f000ffe
        0x3f0003ff    # 0.500061f
    .end array-data

    :array_49
    .array-data 4
        0x3f7ff801
        0x3f7fe005
        0x3f7f80bb
        0x3f7e0bb3
        0x3f78af92
        0x3f68ba30
        0x3f4ccccd    # 0.8f
        0x3f36db73
        0x3f2e147b    # 0.68f
        0x3f2b8bdf
        0x3f2ae361
        0x3f2ab8e9
        0x3f2aae3a
    .end array-data

    :array_4a
    .array-data 4
        0x3f7ffc01    # 0.999939f
        0x3f7ff002
        0x3f7fc04d
        0x3f7f04ee
        0x3f7c4a30
        0x3f73cf3e
        0x3f638e3b
        0x3f555550
        0x3f4f3cf7    # 0.809524f
        0x3f4d6e9c
        0x3f4cf5a1    # 0.800623f
        0x3f4cd706
        0x3f4ccf5b    # 0.800039f
    .end array-data

    :array_4b
    .array-data 4
        0x3f7ffdf8    # 0.999969f
        0x3f7ff801
        0x3f7fe026
        0x3f7f823d
        0x3f7e21a7
        0x3f79c194
        0x3f70f0e9
        0x3f68ba30
        0x3f650d7c
        0x3f63f1fa
        0x3f63a765
        0x3f639485
        0x3f638fcd
    .end array-data

    :array_4c
    .array-data 4
        0x3f7fff04    # 0.999985f
        0x3f7ffc01    # 0.999939f
        0x3f7ff013
        0x3f7fc105
        0x3f7f0ff1
        0x3f7cd6e4
        0x3f783e10
        0x3f73cf3e
        0x3f71c715    # 0.944444f
        0x3f7128d0    # 0.942029f
        0x3f70ff11
        0x3f70f473    # 0.94123f
        0x3f70f1d4    # 0.94119f
    .end array-data

    :array_4d
    .array-data 4
        0x3f7fff7a    # 0.999992f
        0x3f7ffe09    # 0.99997f
        0x3f7ff801
        0x3f7fe07a
        0x3f7f87be
        0x3f7e68f5
        0x3f7c0fbb
        0x3f79c194
        0x3f78af92
        0x3f785baf
        0x3f784589
        0x3f783ff7
        0x3f783e85
    .end array-data

    :array_4e
    .array-data 4
        0x3f7fffbd    # 0.999996f
        0x3f7fff04    # 0.999985f
        0x3f7ffc01    # 0.999939f
        0x3f7ff045
        0x3f7fc3d7
        0x3f7f33db
        0x3f7e03f7
        0x3f7cd6e4
        0x3f7c4a30
        0x3f7c1f00
        0x3f7c1398
        0x3f7c10b6
        0x3f7c0ffe
    .end array-data

    :array_4f
    .array-data 4
        0x3f7fffde    # 0.999998f
        0x3f7fff7a    # 0.999992f
        0x3f7ffe09    # 0.99997f
        0x3f7ff823
        0x3f7fe1eb
        0x3f7f99c4
        0x3f7f0100
        0x3f7e68f5
        0x3f7e21a7
        0x3f7e0bb3
        0x3f7e05ee
        0x3f7e047d
        0x3f7e0419
    .end array-data

    :array_50
    .array-data 4
        0x3f7fffef    # 0.999999f
        0x3f7fffbd    # 0.999996f
        0x3f7fff04    # 0.999985f
        0x3f7ffc11    # 0.99994f
        0x3f7ff0ed
        0x3f7fccd1    # 0.999219f
        0x3f7f8045
        0x3f7f33db
        0x3f7f0ff1
        0x3f7f04ee
        0x3f7f01fc
        0x3f7f0143
        0x3f7f0111
    .end array-data

    :array_51
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fffde    # 0.999998f
        0x3f7fff7a    # 0.999992f
        0x3f7ffe09    # 0.99997f
        0x3f7ff877
        0x3f7fe671    # 0.99961f
        0x3f7fc009
        0x3f7f99c4
        0x3f7f87be
        0x3f7f823d
        0x3f7f80bb
        0x3f7f8067
        0x3f7f8045
    .end array-data

    :array_52
    .array-data 4
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffbd    # 0.999996f
        0x3f7fff04    # 0.999985f
        0x3f7ffc44    # 0.999943f
        0x3f7ff338
        0x3f7fe005
        0x3f7fccd1    # 0.999219f
        0x3f7fc3d7
        0x3f7fc105
        0x3f7fc04d
        0x3f7fc01a
        0x3f7fc01a
    .end array-data

    :array_53
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffde    # 0.999998f
        0x3f7fff7a    # 0.999992f
        0x3f7ffe19    # 0.999971f
        0x3f7ff994    # 0.999902f
        0x3f7ff002
        0x3f7fe671    # 0.99961f
        0x3f7fe1eb
        0x3f7fe07a
        0x3f7fe026
        0x3f7fe005
        0x3f7fe005
    .end array-data

    :array_54
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffbd    # 0.999996f
        0x3f7fff15    # 0.999986f
        0x3f7ffcca    # 0.999951f
        0x3f7ff801
        0x3f7ff338
        0x3f7ff0ed
        0x3f7ff045
        0x3f7ff013
        0x3f7ff002
        0x3f7ff002
    .end array-data

    :array_55
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffde    # 0.999998f
        0x3f7fff8b    # 0.999993f
        0x3f7ffe6d    # 0.999976f
        0x3f7ffc01    # 0.999939f
        0x3f7ff994    # 0.999902f
        0x3f7ff877
        0x3f7ff823
        0x3f7ff801
        0x3f7ff801
        0x3f7ff801
    .end array-data

    :array_56
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffbd    # 0.999996f
        0x3f7fff37    # 0.999988f
        0x3f7ffdf8    # 0.999969f
        0x3f7ffcca    # 0.999951f
        0x3f7ffc44    # 0.999943f
        0x3f7ffc11    # 0.99994f
        0x3f7ffc01    # 0.999939f
        0x3f7ffc01    # 0.999939f
        0x3f7ffc01    # 0.999939f
    .end array-data

    :array_57
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffde    # 0.999998f
        0x3f7fff9b    # 0.999994f
        0x3f7fff04    # 0.999985f
        0x3f7ffe6d    # 0.999976f
        0x3f7ffe19    # 0.999971f
        0x3f7ffe09    # 0.99997f
        0x3f7ffe09    # 0.99997f
        0x3f7ffe09    # 0.99997f
        0x3f7ffdf8    # 0.999969f
    .end array-data

    :array_58
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffce    # 0.999997f
        0x3f7fff7a    # 0.999992f
        0x3f7fff37    # 0.999988f
        0x3f7fff15    # 0.999986f
        0x3f7fff04    # 0.999985f
        0x3f7fff04    # 0.999985f
        0x3f7fff04    # 0.999985f
        0x3f7fff04    # 0.999985f
    .end array-data

    :array_59
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffde    # 0.999998f
        0x3f7fffbd    # 0.999996f
        0x3f7fff9b    # 0.999994f
        0x3f7fff8b    # 0.999993f
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
    .end array-data

    :array_5a
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffde    # 0.999998f
        0x3f7fffce    # 0.999997f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
    .end array-data

    :array_5b
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
    .end array-data

    :array_5c
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
    .end array-data

    :array_5d
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5f
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_60
    .array-data 4
        0x3bfe13c2
        0x3bfe42fc    # 0.00775945f
        0x3bfefffb
        0x3c00fa06
        0x3c06e166
        0x3c1e73de
        0x3c7c0fb0
        0x3d19fc2b
        0x3df01c0d
        0x3eac6f7a
        0x3f2ae361
        0x3f639485
        0x3f783e85
    .end array-data

    :array_61
    .array-data 4
        0x3c7c1f35
        0x3c7c4dc4
        0x3c7d07fe    # 0.0154438f
        0x3c7ff010
        0x3c85c78a
        0x3c9cef5a
        0x3cf83dff    # 0.030303f
        0x3d9467e7
        0x3e56e9ff    # 0.209877f
        0x3f00fe04
        0x3f4cf5a1    # 0.800623f
        0x3f70f473    # 0.94123f
        0x3f7c0ffe
    .end array-data

    :array_62
    .array-data 4
        0x3cf84d19
        0x3cf87a2f
        0x3cf92ec0    # 0.0304178f
        0x3cfc0061
        0x3d03a125
        0x3d19fc2b
        0x3d70f0e9
        0x3e0a60d4
        0x3eb1a1fd
        0x3f2b8bdf
        0x3f63a765
        0x3f783ff7
        0x3f7e0419
    .end array-data

    :array_63
    .array-data 4
        0x3d70ff11    # 0.058837f
        0x3d7129a3
        0x3d71d39d
        0x3d747b32
        0x3d7f0ffb
        0x3d9467e7
        0x3de38e2a    # 0.111111f
        0x3e73cf2d    # 0.238095f
        0x3f03e100
        0x3f4d6e9c
        0x3f70ff11
        0x3f7c10b6
        0x3f7f0111
    .end array-data

    :array_64
    .array-data 4
        0x3de39abf
        0x3de3c105    # 0.111208f
        0x3de4588a    # 0.111497f
        0x3de6b617
        0x3df01c0d
        0x3e0a60d4
        0x3e4ccccd    # 0.2f
        0x3ec4ec42
        0x3f2e147b    # 0.68f
        0x3f63f1fa
        0x3f784589
        0x3f7e047d
        0x3f7f8045
    .end array-data

    :array_65
    .array-data 4
        0x3e4cd706    # 0.200039f
        0x3e4cf5b2
        0x3e4d70a4
        0x3e4f5a10
        0x3e56e9ff    # 0.209877f
        0x3e73cf2d    # 0.238095f
        0x3eaaaa9f
        0x3f0e38eb    # 0.555556f
        0x3f4f3cf7    # 0.809524f
        0x3f7128d0    # 0.942029f
        0x3f7c1398
        0x3f7f0143
        0x3f7fc01a
    .end array-data

    :array_66
    .array-data 4
        0x3eaab1d5    # 0.333388f
        0x3eaac711    # 0.33355f
        0x3eab1c43    # 0.3342f
        0x3eac6f7a
        0x3eb1a1fd
        0x3ec4ec42
        0x3f000000    # 0.5f
        0x3f36db73
        0x3f650d7c
        0x3f785baf
        0x3f7e05ee
        0x3f7f8067
        0x3f7fe005
    .end array-data

    :array_67
    .array-data 4
        0x3f0003ff    # 0.500061f
        0x3f000ffe
        0x3f003fe6
        0x3f00fe04
        0x3f03e100
        0x3f0e38eb    # 0.555556f
        0x3f2aaab0
        0x3f555550
        0x3f71c715    # 0.944444f
        0x3f7c1f00
        0x3f7f01fc
        0x3f7fc01a
        0x3f7ff002
    .end array-data

    :array_68
    .array-data 4
        0x3f2aae3a
        0x3f2ab8e9
        0x3f2ae361
        0x3f2b8bdf
        0x3f2e147b    # 0.68f
        0x3f36db73
        0x3f4ccccd    # 0.8f
        0x3f68ba30
        0x3f78af92
        0x3f7e0bb3
        0x3f7f80bb
        0x3f7fe005
        0x3f7ff801
    .end array-data

    :array_69
    .array-data 4
        0x3f4ccf5b    # 0.800039f
        0x3f4cd706
        0x3f4cf5a1    # 0.800623f
        0x3f4d6e9c
        0x3f4f3cf7    # 0.809524f
        0x3f555550
        0x3f638e3b
        0x3f73cf3e
        0x3f7c4a30
        0x3f7f04ee
        0x3f7fc04d
        0x3f7ff002
        0x3f7ffc01    # 0.999939f
    .end array-data

    :array_6a
    .array-data 4
        0x3f638fcd
        0x3f639485
        0x3f63a765
        0x3f63f1fa
        0x3f650d7c
        0x3f68ba30
        0x3f70f0e9
        0x3f79c194
        0x3f7e21a7
        0x3f7f823d
        0x3f7fe026
        0x3f7ff801
        0x3f7ffdf8    # 0.999969f
    .end array-data

    :array_6b
    .array-data 4
        0x3f70f1d4    # 0.94119f
        0x3f70f473    # 0.94123f
        0x3f70ff11
        0x3f7128d0    # 0.942029f
        0x3f71c715    # 0.944444f
        0x3f73cf3e
        0x3f783e10
        0x3f7cd6e4
        0x3f7f0ff1
        0x3f7fc105
        0x3f7ff013
        0x3f7ffc01    # 0.999939f
        0x3f7fff04    # 0.999985f
    .end array-data

    :array_6c
    .array-data 4
        0x3f783e85
        0x3f783ff7
        0x3f784589
        0x3f785baf
        0x3f78af92
        0x3f79c194
        0x3f7c0fbb
        0x3f7e68f5
        0x3f7f87be
        0x3f7fe07a
        0x3f7ff801
        0x3f7ffe09    # 0.99997f
        0x3f7fff7a    # 0.999992f
    .end array-data

    :array_6d
    .array-data 4
        0x3f7c0ffe
        0x3f7c10b6
        0x3f7c1398
        0x3f7c1f00
        0x3f7c4a30
        0x3f7cd6e4
        0x3f7e03f7
        0x3f7f33db
        0x3f7fc3d7
        0x3f7ff045
        0x3f7ffc01    # 0.999939f
        0x3f7fff04    # 0.999985f
        0x3f7fffbd    # 0.999996f
    .end array-data

    :array_6e
    .array-data 4
        0x3f7e0419
        0x3f7e047d
        0x3f7e05ee
        0x3f7e0bb3
        0x3f7e21a7
        0x3f7e68f5
        0x3f7f0100
        0x3f7f99c4
        0x3f7fe1eb
        0x3f7ff823
        0x3f7ffe09    # 0.99997f
        0x3f7fff7a    # 0.999992f
        0x3f7fffde    # 0.999998f
    .end array-data

    :array_6f
    .array-data 4
        0x3f7f0111
        0x3f7f0143
        0x3f7f01fc
        0x3f7f04ee
        0x3f7f0ff1
        0x3f7f33db
        0x3f7f8045
        0x3f7fccd1    # 0.999219f
        0x3f7ff0ed
        0x3f7ffc11    # 0.99994f
        0x3f7fff04    # 0.999985f
        0x3f7fffbd    # 0.999996f
        0x3f7fffef    # 0.999999f
    .end array-data

    :array_70
    .array-data 4
        0x3f7f8045
        0x3f7f8067
        0x3f7f80bb
        0x3f7f823d
        0x3f7f87be
        0x3f7f99c4
        0x3f7fc009
        0x3f7fe671    # 0.99961f
        0x3f7ff877
        0x3f7ffe09    # 0.99997f
        0x3f7fff7a    # 0.999992f
        0x3f7fffde    # 0.999998f
        0x3f800000    # 1.0f
    .end array-data

    :array_71
    .array-data 4
        0x3f7fc01a
        0x3f7fc01a
        0x3f7fc04d
        0x3f7fc105
        0x3f7fc3d7
        0x3f7fccd1    # 0.999219f
        0x3f7fe005
        0x3f7ff338
        0x3f7ffc44    # 0.999943f
        0x3f7fff04    # 0.999985f
        0x3f7fffbd    # 0.999996f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
    .end array-data

    :array_72
    .array-data 4
        0x3f7fe005
        0x3f7fe005
        0x3f7fe026
        0x3f7fe07a
        0x3f7fe1eb
        0x3f7fe671    # 0.99961f
        0x3f7ff002
        0x3f7ff994    # 0.999902f
        0x3f7ffe19    # 0.999971f
        0x3f7fff7a    # 0.999992f
        0x3f7fffde    # 0.999998f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_73
    .array-data 4
        0x3f7ff002
        0x3f7ff002
        0x3f7ff013
        0x3f7ff045
        0x3f7ff0ed
        0x3f7ff338
        0x3f7ff801
        0x3f7ffcca    # 0.999951f
        0x3f7fff15    # 0.999986f
        0x3f7fffbd    # 0.999996f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_74
    .array-data 4
        0x3f7ff801
        0x3f7ff801
        0x3f7ff801
        0x3f7ff823
        0x3f7ff877
        0x3f7ff994    # 0.999902f
        0x3f7ffc01    # 0.999939f
        0x3f7ffe6d    # 0.999976f
        0x3f7fff8b    # 0.999993f
        0x3f7fffde    # 0.999998f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_75
    .array-data 4
        0x3f7ffc01    # 0.999939f
        0x3f7ffc01    # 0.999939f
        0x3f7ffc01    # 0.999939f
        0x3f7ffc11    # 0.99994f
        0x3f7ffc44    # 0.999943f
        0x3f7ffcca    # 0.999951f
        0x3f7ffdf8    # 0.999969f
        0x3f7fff37    # 0.999988f
        0x3f7fffbd    # 0.999996f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_76
    .array-data 4
        0x3f7ffdf8    # 0.999969f
        0x3f7ffe09    # 0.99997f
        0x3f7ffe09    # 0.99997f
        0x3f7ffe09    # 0.99997f
        0x3f7ffe19    # 0.999971f
        0x3f7ffe6d    # 0.999976f
        0x3f7fff04    # 0.999985f
        0x3f7fff9b    # 0.999994f
        0x3f7fffde    # 0.999998f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_77
    .array-data 4
        0x3f7fff04    # 0.999985f
        0x3f7fff04    # 0.999985f
        0x3f7fff04    # 0.999985f
        0x3f7fff04    # 0.999985f
        0x3f7fff15    # 0.999986f
        0x3f7fff37    # 0.999988f
        0x3f7fff7a    # 0.999992f
        0x3f7fffce    # 0.999997f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_78
    .array-data 4
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
        0x3f7fff7a    # 0.999992f
        0x3f7fff8b    # 0.999993f
        0x3f7fff9b    # 0.999994f
        0x3f7fffbd    # 0.999996f
        0x3f7fffde    # 0.999998f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_79
    .array-data 4
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffbd    # 0.999996f
        0x3f7fffce    # 0.999997f
        0x3f7fffde    # 0.999998f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_7a
    .array-data 4
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffde    # 0.999998f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_7b
    .array-data 4
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f7fffef    # 0.999999f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_7c
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_7d
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_7e
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_7f
    .array-data 4
        0x397fefff
        0x39ffe006
        0x3a7fc014
        0x3aff8053
        0x3b7f00fc
        0x3bfe03fc
        0x3c7c0fb0
        0x3cf83dff    # 0.030303f
        0x3d70f0e9
        0x3de38e2a    # 0.111111f
        0x3e4ccccd    # 0.2f
        0x3eaaaa9f
        0x3f000000    # 0.5f
        0x3f2aaab0
        0x3f4ccccd    # 0.8f
        0x3f638e3b
        0x3f70f0e9
        0x3f783e10
        0x3f7c0fbb
        0x3f7e03f7
        0x3f7f0100
        0x3f7f8045
        0x3f7fc009
        0x3f7fe005
        0x3f7ff002
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calc_Q_div(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F
    .locals 5

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    const/4 v3, 0x0

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-ltz v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-gt v0, v1, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    const/4 v1, 0x1

    aget-object v0, v0, v1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-ltz v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v1

    aget-object v0, v0, p2

    aget v0, v0, p3

    const/16 v4, 0x18

    if-le v0, v4, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    sget-object p1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div_tab_left:[[F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    aget-object p1, p1, v0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object p0, p0, v1

    aget-object p0, p0, p2

    aget p0, p0, p3

    shr-int/2addr p0, v1

    aget p0, p1, p0

    return p0

    :cond_1
    sget-object p1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div_tab_right:[[F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    aget-object p1, p1, v0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object p0, p0, v1

    aget-object p0, p0, p2

    aget p0, p0, p3

    shr-int/2addr p0, v1

    aget p0, p1, p0

    return p0

    :cond_2
    :goto_0
    return v2

    :cond_3
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-ltz v0, :cond_5

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-le v0, v1, :cond_4

    goto :goto_1

    :cond_4
    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div_tab:[F

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object p0, p0, p1

    aget-object p0, p0, p2

    aget p0, p0, p3

    aget p0, v0, p0

    return p0

    :cond_5
    :goto_1
    return v2
.end method

.method public static calc_Q_div2(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F
    .locals 5

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    const/4 v3, 0x0

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-ltz v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-gt v0, v1, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    const/4 v1, 0x1

    aget-object v0, v0, v1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-ltz v0, :cond_2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v1

    aget-object v0, v0, p2

    aget v0, v0, p3

    const/16 v4, 0x18

    if-le v0, v4, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    sget-object p1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div2_tab_left:[[F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    aget-object p1, p1, v0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object p0, p0, v1

    aget-object p0, p0, p2

    aget p0, p0, p3

    shr-int/2addr p0, v1

    aget p0, p1, p0

    return p0

    :cond_1
    sget-object p1, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div2_tab_right:[[F

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, v3

    aget-object v0, v0, p2

    aget v0, v0, p3

    aget-object p1, p1, v0

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object p0, p0, v1

    aget-object p0, p0, p2

    aget p0, p0, p3

    shr-int/2addr p0, v1

    aget p0, p1, p0

    return p0

    :cond_2
    :goto_0
    return v2

    :cond_3
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-ltz v0, :cond_5

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    aget v0, v0, p3

    if-le v0, v1, :cond_4

    goto :goto_1

    :cond_4
    sget-object v0, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->Q_div2_tab:[F

    iget-object p0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object p0, p0, p1

    aget-object p0, p0, p2

    aget p0, p0, p3

    aget p0, v0, p0

    return p0

    :cond_5
    :goto_1
    return v2
.end method

.method public static dequantChannel(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V
    .locals 7

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_coupling:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aget-boolean v0, v0, p1

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v3, v3, p1

    if-ge v2, v3, :cond_4

    const/4 v3, 0x0

    :goto_1
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v5, v5, p1

    aget v5, v5, v2

    aget v4, v4, v5

    if-ge v3, v4, :cond_3

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, v3

    aget v4, v4, v2

    shr-int/2addr v4, v0

    if-ltz v4, :cond_1

    const/16 v5, 0x40

    if-lt v4, v5, :cond_0

    goto :goto_2

    :cond_0
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v5, v5, p1

    aget-object v5, v5, v3

    sget-object v6, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->E_deq_tab:[F

    aget v4, v6, v4

    aput v4, v5, v2

    if-eqz v0, :cond_2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, v3

    aget v4, v4, v2

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v4, v4, p1

    aget-object v4, v4, v3

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v5, v5, p1

    aget-object v5, v5, v3

    aget v5, v5, v2

    const v6, 0x3fb504f3

    mul-float v5, v5, v6

    aput v5, v4, v2

    goto :goto_3

    :cond_1
    :goto_2
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v4, v4, p1

    aget-object v4, v4, v3

    const/4 v5, 0x0

    aput v5, v4, v2

    :cond_2
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v2, v2, p1

    if-ge v0, v2, :cond_6

    const/4 v2, 0x0

    :goto_5
    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v2, v3, :cond_5

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div:[[[F

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    invoke-static {p0, p1, v2, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->calc_Q_div(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F

    move-result v4

    aput v4, v3, v0

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div2:[[[F

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    invoke-static {p0, p1, v2, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->calc_Q_div2(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F

    move-result v4

    aput v4, v3, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method

.method public static extract_envelope_data(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v2, v2, p1

    if-ge v1, v2, :cond_d

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_env:[[I

    aget-object v2, v2, p1

    aget v2, v2, v1

    const/4 v3, 0x1

    if-nez v2, :cond_1

    :goto_1
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v4, v4, p1

    aget v4, v4, v1

    aget v2, v2, v4

    if-ge v3, v2, :cond_c

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v2, v2, p1

    aget-object v2, v2, v3

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v4, v4, p1

    add-int/lit8 v5, v3, -0x1

    aget-object v4, v4, v5

    aget v4, v4, v1

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v5, v5, p1

    aget-object v5, v5, v3

    aget v5, v5, v1

    add-int/2addr v4, v5

    aput v4, v2, v1

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v2, v2, p1

    aget-object v2, v2, v3

    aget v2, v2, v1

    if-gez v2, :cond_0

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v2, v2, p1

    aget-object v2, v2, v3

    aput v0, v2, v1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    if-nez v1, :cond_2

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_prev:[I

    aget v2, v2, p1

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v2, v2, p1

    add-int/lit8 v4, v1, -0x1

    aget v2, v2, v4

    :goto_2
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v4, v4, p1

    aget v4, v4, v1

    if-ne v4, v2, :cond_4

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v4, v4, p1

    aget v4, v4, v1

    aget v3, v3, v4

    if-ge v2, v3, :cond_c

    if-nez v1, :cond_3

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_prev:[[I

    aget-object v3, v3, p1

    aget v3, v3, v2

    goto :goto_4

    :cond_3
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    add-int/lit8 v4, v1, -0x1

    aget v3, v3, v4

    :goto_4
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, v2

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v5, v5, p1

    aget-object v5, v5, v2

    aget v5, v5, v1

    add-int/2addr v3, v5

    aput v3, v4, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    if-ne v2, v3, :cond_8

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v4, v4, p1

    aget v4, v4, v1

    if-nez v4, :cond_8

    const/4 v2, 0x0

    :goto_5
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v5, v5, p1

    aget v5, v5, v1

    aget v4, v4, v5

    if-ge v2, v4, :cond_c

    const/4 v4, 0x0

    :goto_6
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_high:I

    if-ge v4, v5, :cond_7

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v5, v5, v3

    aget v5, v5, v4

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v6, v6, v0

    aget v6, v6, v2

    if-ne v5, v6, :cond_6

    if-nez v1, :cond_5

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_prev:[[I

    aget-object v5, v5, p1

    aget v5, v5, v4

    goto :goto_7

    :cond_5
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v5, v5, p1

    aget-object v5, v5, v4

    add-int/lit8 v6, v1, -0x1

    aget v5, v5, v6

    :goto_7
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, p1

    aget-object v6, v6, v2

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v7, v7, p1

    aget-object v7, v7, v2

    aget v7, v7, v1

    add-int/2addr v5, v7

    aput v5, v6, v1

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    if-nez v2, :cond_c

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v2, v2, p1

    aget v2, v2, v1

    if-ne v2, v3, :cond_c

    const/4 v2, 0x0

    :goto_8
    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v5, v5, p1

    aget v5, v5, v1

    aget v4, v4, v5

    if-ge v2, v4, :cond_c

    const/4 v4, 0x0

    :goto_9
    iget v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_low:I

    if-ge v4, v5, :cond_b

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v5, v5, v0

    aget v5, v5, v4

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v6, v6, v3

    aget v6, v6, v2

    if-gt v5, v6, :cond_a

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v5, v5, v3

    aget v5, v5, v2

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f_table_res:[[I

    aget-object v6, v6, v0

    add-int/lit8 v7, v4, 0x1

    aget v6, v6, v7

    if-ge v5, v6, :cond_a

    if-nez v1, :cond_9

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_prev:[[I

    aget-object v5, v5, p1

    aget v5, v5, v4

    goto :goto_a

    :cond_9
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v5, v5, p1

    aget-object v5, v5, v4

    add-int/lit8 v6, v1, -0x1

    aget v5, v5, v6

    :goto_a
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, p1

    aget-object v6, v6, v2

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v7, v7, p1

    aget-object v7, v7, v2

    aget v7, v7, v1

    add-int/2addr v5, v7

    aput v5, v6, v1

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method public static extract_noise_floor_data(Lnet/sourceforge/jaad/aac/sbr/SBR;I)V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v2, v2, p1

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->bs_df_noise:[[I

    aget-object v2, v2, p1

    aget v2, v2, v1

    if-nez v2, :cond_0

    const/4 v2, 0x1

    :goto_1
    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, v2

    aget v4, v4, v1

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v5, v5, p1

    add-int/lit8 v6, v2, -0x1

    aget-object v5, v5, v6

    aget v5, v5, v1

    add-int/2addr v4, v5

    aput v4, v3, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    if-nez v1, :cond_1

    const/4 v2, 0x0

    :goto_2
    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_prev:[[I

    aget-object v4, v4, p1

    aget v4, v4, v2

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v5, v5, p1

    aget-object v5, v5, v2

    aget v5, v5, v0

    add-int/2addr v4, v5

    aput v4, v3, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_3
    iget v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v3, v3, p1

    aget-object v3, v3, v2

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v4, v4, p1

    aget-object v4, v4, v2

    add-int/lit8 v5, v1, -0x1

    aget v4, v4, v5

    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q:[[[I

    aget-object v5, v5, p1

    aget-object v5, v5, v2

    aget v5, v5, v1

    add-int/2addr v4, v5

    aput v4, v3, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static unmap(Lnet/sourceforge/jaad/aac/sbr/SBR;)V
    .locals 12

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->amp_res:[Z

    aget-boolean v3, v3, v2

    xor-int/2addr v3, v2

    const/4 v4, 0x0

    :goto_0
    iget-object v5, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_E:[I

    aget v5, v5, v1

    if-ge v4, v5, :cond_4

    const/4 v5, 0x0

    :goto_1
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->n:[I

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->f:[[I

    aget-object v7, v7, v1

    aget v7, v7, v4

    aget v6, v6, v7

    if-ge v5, v6, :cond_3

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v6, v6, v1

    aget-object v6, v6, v5

    aget v6, v6, v4

    shr-int/2addr v6, v0

    add-int/2addr v6, v2

    iget-object v7, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v7, v7, v2

    aget-object v7, v7, v5

    aget v7, v7, v4

    shr-int/2addr v7, v3

    if-ltz v6, :cond_2

    const/16 v8, 0x40

    if-ge v6, v8, :cond_2

    if-ltz v7, :cond_2

    const/16 v8, 0x18

    if-le v7, v8, :cond_0

    goto :goto_2

    :cond_0
    sget-object v8, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->E_deq_tab:[F

    aget v6, v8, v6

    if-eqz v0, :cond_1

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E:[[[I

    aget-object v8, v8, v1

    aget-object v8, v8, v5

    aget v8, v8, v4

    and-int/2addr v8, v2

    if-eqz v8, :cond_1

    float-to-double v8, v6

    const-wide v10, 0x3ff6a09e6665983eL    # 1.414213562

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v10

    double-to-float v6, v8

    :cond_1
    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v8, v8, v1

    aget-object v8, v8, v5

    sget-object v9, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->E_pan_tab:[F

    aget v10, v9, v7

    mul-float v10, v10, v6

    aput v10, v8, v4

    iget-object v8, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v8, v8, v2

    aget-object v8, v8, v5

    rsub-int/lit8 v7, v7, 0x18

    aget v7, v9, v7

    mul-float v6, v6, v7

    aput v6, v8, v4

    goto :goto_3

    :cond_2
    :goto_2
    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v6, v6, v2

    aget-object v6, v6, v5

    const/4 v7, 0x0

    aput v7, v6, v4

    iget-object v6, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->E_orig:[[[F

    aget-object v6, v6, v1

    aget-object v6, v6, v5

    aput v7, v6, v4

    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_4
    iget-object v3, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->L_Q:[I

    aget v3, v3, v1

    if-ge v0, v3, :cond_6

    const/4 v3, 0x0

    :goto_5
    iget v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->N_Q:I

    if-ge v3, v4, :cond_5

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div:[[[F

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    invoke-static {p0, v1, v3, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->calc_Q_div(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F

    move-result v5

    aput v5, v4, v0

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div:[[[F

    aget-object v4, v4, v2

    aget-object v4, v4, v3

    invoke-static {p0, v2, v3, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->calc_Q_div(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F

    move-result v5

    aput v5, v4, v0

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div2:[[[F

    aget-object v4, v4, v1

    aget-object v4, v4, v3

    invoke-static {p0, v1, v3, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->calc_Q_div2(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F

    move-result v5

    aput v5, v4, v0

    iget-object v4, p0, Lnet/sourceforge/jaad/aac/sbr/SBR;->Q_div2:[[[F

    aget-object v4, v4, v2

    aget-object v4, v4, v3

    invoke-static {p0, v2, v3, v0}, Lnet/sourceforge/jaad/aac/sbr/NoiseEnvelope;->calc_Q_div2(Lnet/sourceforge/jaad/aac/sbr/SBR;III)F

    move-result v5

    aput v5, v4, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method
