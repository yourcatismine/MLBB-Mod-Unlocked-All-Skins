.class Lnet/sourceforge/jaad/aac/gain/FFT;
.super Ljava/lang/Object;
.source "FFT.java"


# static fields
.field private static final FFT_TABLE_128:[[F

.field private static final FFT_TABLE_16:[[F


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/16 v0, 0x40

    new-array v0, v0, [[F

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    const/4 v4, 0x1

    aput-object v2, v0, v4

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    const/4 v5, 0x3

    aput-object v2, v0, v5

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    const/4 v6, 0x4

    aput-object v2, v0, v6

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    const/4 v7, 0x5

    aput-object v2, v0, v7

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    const/4 v8, 0x6

    aput-object v2, v0, v8

    new-array v2, v1, [F

    fill-array-data v2, :array_7

    const/4 v9, 0x7

    aput-object v2, v0, v9

    new-array v2, v1, [F

    fill-array-data v2, :array_8

    const/16 v10, 0x8

    aput-object v2, v0, v10

    new-array v2, v1, [F

    fill-array-data v2, :array_9

    const/16 v11, 0x9

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_a

    const/16 v11, 0xa

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_b

    const/16 v11, 0xb

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_c

    const/16 v11, 0xc

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_d

    const/16 v11, 0xd

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_e

    const/16 v11, 0xe

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_f

    const/16 v11, 0xf

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_10

    const/16 v11, 0x10

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_11

    const/16 v11, 0x11

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_12

    const/16 v11, 0x12

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_13

    const/16 v11, 0x13

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_14

    const/16 v11, 0x14

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_15

    const/16 v11, 0x15

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_16

    const/16 v11, 0x16

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_17

    const/16 v11, 0x17

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_18

    const/16 v11, 0x18

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_19

    const/16 v11, 0x19

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_1a

    const/16 v11, 0x1a

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_1b

    const/16 v11, 0x1b

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_1c

    const/16 v11, 0x1c

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_1d

    const/16 v11, 0x1d

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_1e

    const/16 v11, 0x1e

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_1f

    const/16 v11, 0x1f

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_20

    const/16 v11, 0x20

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_21

    const/16 v11, 0x21

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_22

    const/16 v11, 0x22

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_23

    const/16 v11, 0x23

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_24

    const/16 v11, 0x24

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_25

    const/16 v11, 0x25

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_26

    const/16 v11, 0x26

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_27

    const/16 v11, 0x27

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_28

    const/16 v11, 0x28

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_29

    const/16 v11, 0x29

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_2a

    const/16 v11, 0x2a

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_2b

    const/16 v11, 0x2b

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_2c

    const/16 v11, 0x2c

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_2d

    const/16 v11, 0x2d

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_2e

    const/16 v11, 0x2e

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_2f

    const/16 v11, 0x2f

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_30

    const/16 v11, 0x30

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_31

    const/16 v11, 0x31

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_32

    const/16 v11, 0x32

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_33

    const/16 v11, 0x33

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_34

    const/16 v11, 0x34

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_35

    const/16 v11, 0x35

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_36

    const/16 v11, 0x36

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_37

    const/16 v11, 0x37

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_38

    const/16 v11, 0x38

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_39

    const/16 v11, 0x39

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_3a

    const/16 v11, 0x3a

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_3b

    const/16 v11, 0x3b

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_3c

    const/16 v11, 0x3c

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_3d

    const/16 v11, 0x3d

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_3e

    const/16 v11, 0x3e

    aput-object v2, v0, v11

    new-array v2, v1, [F

    fill-array-data v2, :array_3f

    const/16 v11, 0x3f

    aput-object v2, v0, v11

    sput-object v0, Lnet/sourceforge/jaad/aac/gain/FFT;->FFT_TABLE_128:[[F

    new-array v0, v10, [[F

    new-array v2, v1, [F

    fill-array-data v2, :array_40

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_41

    aput-object v2, v0, v4

    new-array v2, v1, [F

    fill-array-data v2, :array_42

    aput-object v2, v0, v1

    new-array v2, v1, [F

    fill-array-data v2, :array_43

    aput-object v2, v0, v5

    new-array v2, v1, [F

    fill-array-data v2, :array_44

    aput-object v2, v0, v6

    new-array v2, v1, [F

    fill-array-data v2, :array_45

    aput-object v2, v0, v7

    new-array v2, v1, [F

    fill-array-data v2, :array_46

    aput-object v2, v0, v8

    new-array v1, v1, [F

    fill-array-data v1, :array_47

    aput-object v1, v0, v9

    sput-object v0, Lnet/sourceforge/jaad/aac/gain/FFT;->FFT_TABLE_16:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        -0x80000000
    .end array-data

    :array_1
    .array-data 4
        0x3f7fb10f
        -0x42b704d0
    .end array-data

    :array_2
    .array-data 4
        0x3f7ec46d
        -0x423742ca
    .end array-data

    :array_3
    .array-data 4
        0x3f7d3aac
        -0x41e9bf7d
    .end array-data

    :array_4
    .array-data 4
        0x3f7b14be
        -0x41b83a3e
    .end array-data

    :array_5
    .array-data 4
        0x3f7853f8
        -0x41873034
    .end array-data

    :array_6
    .array-data 4
        0x3f74fa0b
        -0x416b5fcf
    .end array-data

    :array_7
    .array-data 4
        0x3f710908
        -0x4153832c
    .end array-data

    :array_8
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_9
    .array-data 4
        0x3f676bd8
        -0x41251780
    .end array-data

    :array_a
    .array-data 4
        0x3f61c598
        -0x410ea516
    .end array-data

    :array_b
    .array-data 4
        0x3f5b941a
        -0x40fc63c3
    .end array-data

    :array_c
    .array-data 4
        0x3f54db31
        -0x40f1c626
    .end array-data

    :array_d
    .array-data 4
        0x3f4d9f02
        -0x40e78040
    .end array-data

    :array_e
    .array-data 4
        0x3f45e403
        -0x40dd9867
    .end array-data

    :array_f
    .array-data 4
        0x3f3daef9
        -0x40d414b6
    .end array-data

    :array_10
    .array-data 4
        0x3f3504f3
        -0x40cafb0d
    .end array-data

    :array_11
    .array-data 4
        0x3f2beb4a
        -0x40c25107
    .end array-data

    :array_12
    .array-data 4
        0x3f226799
        -0x40ba1bfd
    .end array-data

    :array_13
    .array-data 4
        0x3f187fc0
        -0x40b260fe
    .end array-data

    :array_14
    .array-data 4
        0x3f0e39da
        -0x40ab24cf
    .end array-data

    :array_15
    .array-data 4
        0x3f039c3d
        -0x40a46be6
    .end array-data

    :array_16
    .array-data 4
        0x3ef15aea
        -0x409e3a68
    .end array-data

    :array_17
    .array-data 4
        0x3edae880
        -0x40989428
    .end array-data

    :array_18
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_19
    .array-data 4
        0x3eac7cd4
        -0x408ef6f8
    .end array-data

    :array_1a
    .array-data 4
        0x3e94a031
        -0x408b05f5
    .end array-data

    :array_1b
    .array-data 4
        0x3e78cfcc
        -0x4087ac08
    .end array-data

    :array_1c
    .array-data 4
        0x3e47c5c2
        -0x4084eb42
    .end array-data

    :array_1d
    .array-data 4
        0x3e164083
        -0x4082c554
    .end array-data

    :array_1e
    .array-data 4
        0x3dc8bd36
        -0x40813b93
    .end array-data

    :array_1f
    .array-data 4
        0x3d48fb30
        -0x40804ef1
    .end array-data

    :array_20
    .array-data 4
        0x248d3132
        -0x40800000    # -1.0f
    .end array-data

    :array_21
    .array-data 4
        -0x42b704d0
        -0x40804ef1
    .end array-data

    :array_22
    .array-data 4
        -0x423742ca
        -0x40813b93
    .end array-data

    :array_23
    .array-data 4
        -0x41e9bf7d
        -0x4082c554
    .end array-data

    :array_24
    .array-data 4
        -0x41b83a3e
        -0x4084eb42
    .end array-data

    :array_25
    .array-data 4
        -0x41873034
        -0x4087ac08
    .end array-data

    :array_26
    .array-data 4
        -0x416b5fcf
        -0x408b05f5
    .end array-data

    :array_27
    .array-data 4
        -0x4153832c
        -0x408ef6f8
    .end array-data

    :array_28
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_29
    .array-data 4
        -0x41251780
        -0x40989428
    .end array-data

    :array_2a
    .array-data 4
        -0x410ea516
        -0x409e3a68
    .end array-data

    :array_2b
    .array-data 4
        -0x40fc63c3
        -0x40a46be6
    .end array-data

    :array_2c
    .array-data 4
        -0x40f1c626
        -0x40ab24cf
    .end array-data

    :array_2d
    .array-data 4
        -0x40e78040
        -0x40b260fe
    .end array-data

    :array_2e
    .array-data 4
        -0x40dd9867
        -0x40ba1bfd
    .end array-data

    :array_2f
    .array-data 4
        -0x40d414b6
        -0x40c25107
    .end array-data

    :array_30
    .array-data 4
        -0x40cafb0d
        -0x40cafb0d
    .end array-data

    :array_31
    .array-data 4
        -0x40c25107
        -0x40d414b6
    .end array-data

    :array_32
    .array-data 4
        -0x40ba1bfd
        -0x40dd9867
    .end array-data

    :array_33
    .array-data 4
        -0x40b260fe
        -0x40e78040
    .end array-data

    :array_34
    .array-data 4
        -0x40ab24cf
        -0x40f1c626
    .end array-data

    :array_35
    .array-data 4
        -0x40a46be6
        -0x40fc63c3
    .end array-data

    :array_36
    .array-data 4
        -0x409e3a68
        -0x410ea516
    .end array-data

    :array_37
    .array-data 4
        -0x40989428
        -0x41251780
    .end array-data

    :array_38
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data

    :array_39
    .array-data 4
        -0x408ef6f8
        -0x4153832c
    .end array-data

    :array_3a
    .array-data 4
        -0x408b05f5
        -0x416b5fcf
    .end array-data

    :array_3b
    .array-data 4
        -0x4087ac08
        -0x41873034
    .end array-data

    :array_3c
    .array-data 4
        -0x4084eb42
        -0x41b83a3e
    .end array-data

    :array_3d
    .array-data 4
        -0x4082c554
        -0x41e9bf7d
    .end array-data

    :array_3e
    .array-data 4
        -0x40813b93
        -0x423742ca
    .end array-data

    :array_3f
    .array-data 4
        -0x40804ef1
        -0x42b704d0
    .end array-data

    :array_40
    .array-data 4
        0x3f800000    # 1.0f
        -0x80000000
    .end array-data

    :array_41
    .array-data 4
        0x3f6c835e
        -0x413c10eb
    .end array-data

    :array_42
    .array-data 4
        0x3f3504f3
        -0x40cafb0d
    .end array-data

    :array_43
    .array-data 4
        0x3ec3ef15
        -0x40937ca2
    .end array-data

    :array_44
    .array-data 4
        0x248d3132
        -0x40800000    # -1.0f
    .end array-data

    :array_45
    .array-data 4
        -0x413c10eb
        -0x40937ca2
    .end array-data

    :array_46
    .array-data 4
        -0x40cafb0d
        -0x40cafb0d
    .end array-data

    :array_47
    .array-data 4
        -0x40937ca2
        -0x413c10eb
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static process([[FI)V
    .locals 20

    move/from16 v0, p1

    int-to-double v1, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->log(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    const/16 v1, 0x80

    if-ne v0, v1, :cond_0

    sget-object v1, Lnet/sourceforge/jaad/aac/gain/FFT;->FFT_TABLE_128:[[F

    goto :goto_0

    :cond_0
    sget-object v1, Lnet/sourceforge/jaad/aac/gain/FFT;->FFT_TABLE_16:[[F

    :goto_0
    const/4 v3, 0x2

    new-array v4, v3, [I

    const/4 v5, 0x1

    aput v3, v4, v5

    const/4 v6, 0x0

    aput v0, v4, v6

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[F

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    if-ge v7, v0, :cond_2

    aget-object v9, v4, v7

    aget-object v10, p0, v8

    aget v11, v10, v6

    aput v11, v9, v6

    aget v10, v10, v5

    aput v10, v9, v5

    shr-int/lit8 v9, v0, 0x1

    :goto_2
    if-lt v8, v9, :cond_1

    if-lez v9, :cond_1

    sub-int/2addr v8, v9

    shr-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_1
    add-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_3
    if-ge v7, v0, :cond_3

    aget-object v8, p0, v7

    aget-object v9, v4, v7

    aget v10, v9, v6

    aput v10, v8, v6

    aget v9, v9, v5

    aput v9, v8, v5

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_3
    div-int/2addr v0, v3

    new-array v4, v3, [F

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v2, :cond_6

    div-int/lit8 v8, v3, 0x2

    move v11, v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_5
    if-ge v9, v0, :cond_5

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_6
    if-ge v12, v8, :cond_4

    aget-object v14, p0, v11

    aget v15, v14, v6

    aget-object v16, v1, v13

    aget v17, v16, v6

    mul-float v15, v15, v17

    aget v17, v14, v5

    aget v18, v16, v5

    mul-float v19, v17, v18

    sub-float v15, v15, v19

    aput v15, v4, v6

    aget v19, v14, v6

    mul-float v19, v19, v18

    aget v16, v16, v6

    mul-float v17, v17, v16

    add-float v19, v19, v17

    aput v19, v4, v5

    aget-object v16, p0, v10

    aget v17, v16, v6

    sub-float v17, v17, v15

    aput v17, v14, v6

    aget v15, v16, v5

    sub-float v15, v15, v19

    aput v15, v14, v5

    aget v14, v16, v6

    aget v15, v4, v6

    add-float/2addr v14, v15

    aput v14, v16, v6

    aget v14, v16, v5

    aget v15, v4, v5

    add-float/2addr v14, v15

    aput v14, v16, v5

    add-int/2addr v13, v0

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    :cond_4
    add-int/2addr v10, v8

    add-int/2addr v11, v8

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_5
    div-int/lit8 v0, v0, 0x2

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method
