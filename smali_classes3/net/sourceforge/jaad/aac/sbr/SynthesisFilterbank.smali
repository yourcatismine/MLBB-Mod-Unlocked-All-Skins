.class Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;
.super Ljava/lang/Object;
.source "SynthesisFilterbank.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/sbr/FilterbankTable;


# static fields
.field private static final qmf32_pre_twiddle:[[F


# instance fields
.field private final channels:I

.field private v:[F

.field private v_index:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x20

    new-array v0, v0, [[F

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_2

    aput-object v2, v0, v1

    new-array v2, v1, [F

    fill-array-data v2, :array_3

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_4

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_5

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_6

    const/4 v3, 0x6

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_7

    const/4 v3, 0x7

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_8

    const/16 v3, 0x8

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_9

    const/16 v3, 0x9

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_a

    const/16 v3, 0xa

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_b

    const/16 v3, 0xb

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_c

    const/16 v3, 0xc

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_d

    const/16 v3, 0xd

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_e

    const/16 v3, 0xe

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_f

    const/16 v3, 0xf

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_10

    const/16 v3, 0x10

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_11

    const/16 v3, 0x11

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_12

    const/16 v3, 0x12

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_13

    const/16 v3, 0x13

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_14

    const/16 v3, 0x14

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_15

    const/16 v3, 0x15

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_16

    const/16 v3, 0x16

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_17

    const/16 v3, 0x17

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_18

    const/16 v3, 0x18

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_19

    const/16 v3, 0x19

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1a

    const/16 v3, 0x1a

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1b

    const/16 v3, 0x1b

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1c

    const/16 v3, 0x1c

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1d

    const/16 v3, 0x1d

    aput-object v2, v0, v3

    new-array v2, v1, [F

    fill-array-data v2, :array_1e

    const/16 v3, 0x1e

    aput-object v2, v0, v3

    new-array v1, v1, [F

    fill-array-data v1, :array_1f

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf32_pre_twiddle:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3f7ffb11    # 0.9999247f
        -0x43b6f170
    .end array-data

    :array_1
    .array-data 4
        0x3f7fd397
        -0x42e93cd4
    .end array-data

    :array_2
    .array-data 4
        0x3f7f84ab
        -0x4284d48c
    .end array-data

    :array_3
    .array-data 4
        0x3f7f0e58
        -0x42504980
    .end array-data

    :array_4
    .array-data 4
        0x3f7e70b0
        -0x421e43d2
    .end array-data

    :array_5
    .array-data 4
        0x3f7dabcc
        -0x41f6307a
    .end array-data

    :array_6
    .array-data 4
        0x3f7cbfc9
        -0x41dd544a
    .end array-data

    :array_7
    .array-data 4
        0x3f7baccd
        -0x41c49131
    .end array-data

    :array_8
    .array-data 4
        0x3f7a7302
        -0x41abeaff
    .end array-data

    :array_9
    .array-data 4
        0x3f791298
        -0x41936581
    .end array-data

    :array_a
    .array-data 4
        0x3f778bc5
        -0x417d8240
    .end array-data

    :array_b
    .array-data 4
        0x3f75dec6
        -0x417165de
    .end array-data

    :array_c
    .array-data 4
        0x3f740bdd
        -0x41655f7a
    .end array-data

    :array_d
    .array-data 4
        0x3f721352
        -0x415970ee
    .end array-data

    :array_e
    .array-data 4
        0x3f6ff573
        -0x414d9c11
    .end array-data

    :array_f
    .array-data 4
        0x3f6db293
        -0x4141e2b6
    .end array-data

    :array_10
    .array-data 4
        0x3f6b4b0c
        -0x413646ad
    .end array-data

    :array_11
    .array-data 4
        0x3f68bf3c
        -0x412ac9bf
    .end array-data

    :array_12
    .array-data 4
        0x3f660f88
        -0x411f6db1
    .end array-data

    :array_13
    .array-data 4
        0x3f633c5a
        -0x41143445
    .end array-data

    :array_14
    .array-data 4
        0x3f604621
        -0x41091f35
    .end array-data

    :array_15
    .array-data 4
        0x3f5d2d53
        -0x40ff181c
    .end array-data

    :array_16
    .array-data 4
        0x3f59f26a
        -0x40f9b47e
    .end array-data

    :array_17
    .array-data 4
        0x3f5695e5
        -0x40f46595
    .end array-data

    :array_18
    .array-data 4
        0x3f531849
        -0x40ef2c33
    .end array-data

    :array_19
    .array-data 4
        0x3f4f7a1f    # 0.81045717f
        -0x40ea0927
    .end array-data

    :array_1a
    .array-data 4
        0x3f4bbbf8
        -0x40e4fd3a
    .end array-data

    :array_1b
    .array-data 4
        0x3f47de65
        -0x40e00935
    .end array-data

    :array_1c
    .array-data 4
        0x3f43e200
        -0x40db2ddb
    .end array-data

    :array_1d
    .array-data 4
        0x3f3fc767
        -0x40d66beb
    .end array-data

    :array_1e
    .array-data 4
        0x3f3b8f3b
        -0x40d1c422    # -0.680601f
    .end array-data

    :array_1f
    .array-data 4
        0x3f373a23
        -0x40cd3737
    .end array-data
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->channels:I

    mul-int/lit8 p1, p1, 0x2

    mul-int/lit8 p1, p1, 0x14

    new-array p1, p1, [F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    const/4 p1, 0x0

    iput p1, p0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    return-void
.end method

.method private DCT4_32([F[F)V
    .locals 52

    const/16 v0, 0xf

    aget v1, p2, v0

    const/16 v2, 0x10

    aget v3, p2, v2

    sub-float v4, v1, v3

    add-float/2addr v1, v3

    const v3, 0x3f3504f3

    mul-float v1, v1, v3

    mul-float v4, v4, v3

    const/16 v5, 0x8

    aget v6, p2, v5

    const/16 v7, 0x17

    aget v8, p2, v7

    sub-float v9, v6, v8

    add-float/2addr v6, v8

    mul-float v6, v6, v3

    mul-float v9, v9, v3

    const/16 v8, 0xc

    aget v10, p2, v8

    const/16 v11, 0x13

    aget v12, p2, v11

    sub-float v13, v10, v12

    add-float/2addr v10, v12

    mul-float v10, v10, v3

    mul-float v13, v13, v3

    const/16 v12, 0xb

    aget v14, p2, v12

    const/16 v15, 0x14

    aget v16, p2, v15

    sub-float v17, v14, v16

    add-float v14, v14, v16

    mul-float v14, v14, v3

    mul-float v17, v17, v3

    const/16 v16, 0xe

    aget v18, p2, v16

    const/16 v19, 0x11

    aget v20, p2, v19

    sub-float v21, v18, v20

    add-float v18, v18, v20

    mul-float v18, v18, v3

    mul-float v21, v21, v3

    const/16 v20, 0x9

    aget v22, p2, v20

    const/16 v23, 0x16

    aget v24, p2, v23

    sub-float v25, v22, v24

    add-float v22, v22, v24

    mul-float v22, v22, v3

    mul-float v25, v25, v3

    const/16 v24, 0xd

    aget v26, p2, v24

    const/16 v27, 0x12

    aget v28, p2, v27

    sub-float v29, v26, v28

    add-float v26, v26, v28

    mul-float v26, v26, v3

    mul-float v29, v29, v3

    const/16 v28, 0xa

    aget v28, p2, v28

    const/16 v30, 0x15

    aget v30, p2, v30

    sub-float v31, v28, v30

    add-float v28, v28, v30

    mul-float v28, v28, v3

    mul-float v31, v31, v3

    const/4 v3, 0x0

    aget v3, p2, v3

    sub-float v30, v3, v1

    add-float/2addr v3, v1

    const/16 v1, 0x1f

    aget v1, p2, v1

    sub-float v32, v1, v4

    add-float/2addr v1, v4

    const/4 v4, 0x7

    aget v4, p2, v4

    sub-float v33, v4, v6

    add-float/2addr v4, v6

    const/16 v6, 0x18

    aget v6, p2, v6

    sub-float v34, v6, v9

    add-float/2addr v6, v9

    const/4 v9, 0x3

    aget v9, p2, v9

    sub-float v35, v9, v10

    add-float/2addr v9, v10

    const/16 v10, 0x1c

    aget v10, p2, v10

    sub-float v36, v10, v13

    add-float/2addr v10, v13

    const/4 v13, 0x4

    aget v13, p2, v13

    sub-float v37, v13, v14

    add-float/2addr v13, v14

    const/16 v14, 0x1b

    aget v14, p2, v14

    sub-float v38, v14, v17

    add-float v14, v14, v17

    const/16 v17, 0x1

    aget v17, p2, v17

    sub-float v39, v17, v18

    add-float v17, v17, v18

    const/16 v18, 0x1e

    aget v18, p2, v18

    sub-float v40, v18, v21

    add-float v18, v18, v21

    const/16 v21, 0x6

    aget v21, p2, v21

    sub-float v41, v21, v22

    add-float v21, v21, v22

    const/16 v22, 0x19

    aget v22, p2, v22

    sub-float v42, v22, v25

    add-float v22, v22, v25

    const/16 v25, 0x2

    aget v25, p2, v25

    sub-float v43, v25, v26

    add-float v25, v25, v26

    const/16 v26, 0x1d

    aget v26, p2, v26

    sub-float v44, v26, v29

    add-float v26, v26, v29

    const/16 v29, 0x5

    aget v29, p2, v29

    sub-float v45, v29, v28

    add-float v29, v29, v28

    const/16 v28, 0x1a

    aget v28, p2, v28

    sub-float v46, v28, v31

    add-float v28, v28, v31

    add-float v31, v6, v4

    const v47, -0x40f5742c

    mul-float v6, v6, v47

    const v48, 0x3f6c835e

    mul-float v31, v31, v48

    const v49, 0x3fa73d75

    mul-float v4, v4, v49

    add-float v6, v6, v31

    sub-float v4, v4, v31

    add-float v31, v34, v33

    mul-float v34, v34, v49

    const v50, -0x413c10eb

    mul-float v31, v31, v50

    const v51, 0x3f0a8bd4

    mul-float v33, v33, v51

    add-float v34, v34, v31

    sub-float v33, v33, v31

    add-float v31, v14, v13

    mul-float v14, v14, v47

    mul-float v31, v31, v48

    mul-float v13, v13, v49

    add-float v14, v14, v31

    sub-float v13, v13, v31

    add-float v31, v38, v37

    mul-float v38, v38, v49

    mul-float v31, v31, v50

    mul-float v37, v37, v51

    add-float v38, v38, v31

    sub-float v37, v37, v31

    add-float v31, v22, v21

    mul-float v22, v22, v47

    mul-float v31, v31, v48

    mul-float v21, v21, v49

    add-float v22, v22, v31

    sub-float v21, v21, v31

    add-float v31, v42, v41

    mul-float v42, v42, v49

    mul-float v31, v31, v50

    mul-float v41, v41, v51

    add-float v42, v42, v31

    sub-float v41, v41, v31

    add-float v31, v28, v29

    mul-float v28, v28, v47

    mul-float v31, v31, v48

    mul-float v29, v29, v49

    add-float v28, v28, v31

    sub-float v29, v29, v31

    add-float v31, v46, v45

    mul-float v46, v46, v49

    mul-float v31, v31, v50

    mul-float v45, v45, v51

    add-float v46, v46, v31

    sub-float v45, v45, v31

    sub-float v31, v3, v6

    add-float/2addr v3, v6

    sub-float v6, v1, v4

    add-float/2addr v1, v4

    sub-float v4, v30, v34

    add-float v30, v30, v34

    sub-float v34, v32, v33

    add-float v32, v32, v33

    sub-float v33, v9, v14

    add-float/2addr v9, v14

    sub-float v14, v10, v13

    add-float/2addr v10, v13

    sub-float v13, v35, v38

    add-float v35, v35, v38

    sub-float v38, v36, v37

    add-float v36, v36, v37

    sub-float v37, v17, v22

    add-float v17, v17, v22

    sub-float v22, v18, v21

    add-float v18, v18, v21

    sub-float v21, v39, v42

    add-float v39, v39, v42

    sub-float v42, v40, v41

    add-float v40, v40, v41

    sub-float v41, v25, v28

    add-float v25, v25, v28

    sub-float v28, v26, v29

    add-float v26, v26, v29

    sub-float v29, v43, v46

    add-float v43, v43, v46

    sub-float v46, v44, v45

    add-float v44, v44, v45

    add-float v45, v10, v9

    const v47, -0x40b6dcb2

    mul-float v10, v10, v47

    const v47, 0x3f7b14be

    mul-float v45, v45, v47

    const v47, 0x3f968317

    mul-float v9, v9, v47

    add-float v10, v10, v45

    sub-float v9, v9, v45

    add-float v45, v36, v35

    const v48, 0x3e8d42af

    mul-float v36, v36, v48

    const v48, 0x3f0e39da

    mul-float v45, v45, v48

    const v48, 0x3fb18a86

    mul-float v35, v35, v48

    add-float v36, v36, v45

    sub-float v35, v35, v45

    add-float v45, v14, v33

    mul-float v14, v14, v47

    const v49, -0x41b83a3e

    mul-float v45, v45, v49

    const v49, 0x3f49234e

    mul-float v33, v33, v49

    add-float v14, v14, v45

    sub-float v33, v33, v45

    add-float v45, v38, v13

    mul-float v38, v38, v48

    const v49, -0x40ab24cf

    mul-float v45, v45, v49

    const v49, -0x4172bd51

    mul-float v13, v13, v49

    add-float v38, v38, v45

    sub-float v13, v13, v45

    add-float v45, v26, v25

    const v49, -0x40b6dcb2

    mul-float v26, v26, v49

    const v49, 0x3f7b14be

    mul-float v45, v45, v49

    mul-float v25, v25, v47

    add-float v26, v26, v45

    sub-float v25, v25, v45

    add-float v45, v44, v43

    const v49, 0x3e8d42af

    mul-float v44, v44, v49

    const v49, 0x3f0e39da

    mul-float v45, v45, v49

    mul-float v43, v43, v48

    add-float v44, v44, v45

    sub-float v43, v43, v45

    add-float v45, v28, v41

    mul-float v28, v28, v47

    const v47, -0x41b83a3e

    mul-float v45, v45, v47

    const v47, 0x3f49234e

    mul-float v41, v41, v47

    add-float v28, v28, v45

    sub-float v41, v41, v45

    add-float v45, v46, v29

    mul-float v46, v46, v48

    const v47, -0x40ab24cf

    mul-float v45, v45, v47

    const v47, -0x4172bd51

    mul-float v29, v29, v47

    add-float v46, v46, v45

    sub-float v29, v29, v45

    sub-float v45, v3, v10

    add-float/2addr v3, v10

    sub-float v10, v1, v9

    add-float/2addr v1, v9

    sub-float v9, v30, v36

    add-float v30, v30, v36

    sub-float v36, v32, v35

    add-float v32, v32, v35

    sub-float v35, v31, v14

    add-float v31, v31, v14

    sub-float v14, v6, v33

    add-float v6, v6, v33

    sub-float v33, v4, v38

    add-float v4, v4, v38

    sub-float v38, v34, v13

    add-float v34, v34, v13

    sub-float v13, v17, v26

    add-float v17, v17, v26

    sub-float v26, v18, v25

    add-float v18, v18, v25

    sub-float v25, v39, v44

    add-float v39, v39, v44

    sub-float v44, v40, v43

    add-float v40, v40, v43

    sub-float v43, v37, v28

    add-float v37, v37, v28

    sub-float v28, v22, v41

    add-float v22, v22, v41

    sub-float v41, v21, v46

    add-float v21, v21, v46

    sub-float v46, v42, v29

    add-float v42, v42, v29

    add-float v29, v18, v17

    const v47, -0x409a533a

    mul-float v18, v18, v47

    const v47, 0x3f7ec46d

    mul-float v29, v29, v47

    const v47, 0x3f8bee0a

    mul-float v17, v17, v47

    add-float v18, v18, v29

    sub-float v17, v17, v29

    add-float v29, v40, v39

    const v47, -0x412dcfbb

    mul-float v40, v40, v47

    const v47, 0x3f61c598

    mul-float v29, v29, v47

    const v47, 0x3fad3986

    mul-float v39, v39, v47

    add-float v40, v40, v29

    sub-float v39, v39, v29

    add-float v29, v22, v37

    const v47, 0x3e0df1a9

    mul-float v22, v22, v47

    const v47, 0x3f226799

    mul-float v29, v29, v47

    const v47, 0x3fb425ce

    mul-float v37, v37, v47

    add-float v22, v22, v29

    sub-float v37, v37, v29

    add-float v29, v42, v21

    const v47, 0x3f2aa9f2

    mul-float v42, v42, v47

    const v47, 0x3e94a031

    mul-float v29, v29, v47

    const v47, 0x3f9fa512

    mul-float v21, v21, v47

    add-float v42, v42, v29

    sub-float v21, v21, v29

    add-float v29, v26, v13

    const v47, 0x3f8bee0a

    mul-float v26, v26, v47

    const v47, -0x423742ca

    mul-float v29, v29, v47

    const v47, 0x3f65acc6

    mul-float v13, v13, v47

    add-float v26, v26, v29

    sub-float v13, v13, v29

    add-float v29, v44, v25

    const v47, 0x3fad3986

    mul-float v44, v44, v47

    const v47, -0x410ea516

    mul-float v29, v29, v47

    const v47, 0x3ed23045

    mul-float v25, v25, v47

    add-float v44, v44, v29

    sub-float v25, v25, v29

    add-float v29, v28, v43

    const v47, 0x3fb425ce

    mul-float v28, v28, v47

    const v47, -0x40ba1bfd

    mul-float v29, v29, v47

    const v47, -0x41f20e57

    mul-float v43, v43, v47

    add-float v28, v28, v29

    sub-float v43, v43, v29

    add-float v29, v46, v41

    const v47, 0x3f9fa512

    mul-float v46, v46, v47

    const v47, -0x408b05f5

    mul-float v29, v29, v47

    const v47, -0x40d5560e

    mul-float v41, v41, v47

    add-float v46, v46, v29

    sub-float v41, v41, v29

    sub-float v29, v3, v18

    add-float v3, v3, v18

    sub-float v18, v1, v17

    add-float v1, v1, v17

    sub-float v17, v30, v40

    add-float v30, v30, v40

    sub-float v40, v32, v39

    add-float v32, v32, v39

    sub-float v39, v31, v22

    add-float v31, v31, v22

    sub-float v22, v6, v37

    add-float v6, v6, v37

    sub-float v37, v4, v42

    add-float v4, v4, v42

    sub-float v42, v34, v21

    add-float v34, v34, v21

    sub-float v21, v45, v26

    add-float v45, v45, v26

    sub-float v26, v10, v13

    add-float/2addr v10, v13

    sub-float v13, v9, v44

    add-float v9, v9, v44

    sub-float v44, v36, v25

    add-float v36, v36, v25

    sub-float v25, v35, v28

    add-float v35, v35, v28

    sub-float v28, v14, v43

    add-float v14, v14, v43

    sub-float v43, v33, v46

    add-float v33, v33, v46

    sub-float v46, v38, v41

    add-float v38, v38, v41

    add-float v41, v1, v3

    const v47, -0x40865c12

    mul-float v1, v1, v47

    const v47, 0x3f7fec43

    mul-float v41, v41, v47

    const v47, 0x3f831a4c

    mul-float v3, v3, v47

    const/16 v47, 0x0

    add-float v1, v1, v41

    aput v1, p1, v47

    const/16 v1, 0x1f

    sub-float v3, v3, v41

    aput v3, p1, v1

    add-float v1, v32, v30

    const v3, -0x40a1432b

    mul-float v32, v32, v3

    const v3, 0x3f7e1324

    mul-float v1, v1, v3

    const v3, 0x3f8eb4b9

    mul-float v30, v30, v3

    const/4 v3, 0x2

    add-float v32, v32, v1

    aput v32, p1, v3

    const/16 v3, 0x1d

    sub-float v30, v30, v1

    aput v30, p1, v3

    add-float v1, v6, v31

    const v3, -0x40be4f67

    mul-float v6, v6, v3

    const v3, 0x3f79c79d

    mul-float v1, v1, v3

    const v3, 0x3f98ef51

    mul-float v31, v31, v3

    const/4 v3, 0x4

    add-float/2addr v6, v1

    aput v6, p1, v3

    const/16 v3, 0x1b

    sub-float v31, v31, v1

    aput v31, p1, v3

    add-float v1, v34, v4

    const v3, -0x40dd392b

    mul-float v34, v34, v3

    const v3, 0x3f731447

    mul-float v1, v1, v3

    const v3, 0x3fa1b0dd

    mul-float v4, v4, v3

    const/4 v3, 0x6

    add-float v34, v34, v1

    aput v34, p1, v3

    const/16 v3, 0x19

    sub-float/2addr v4, v1

    aput v4, p1, v3

    add-float v1, v10, v45

    const v3, -0x40fdb43f

    mul-float v10, v10, v3

    const v3, 0x3f6a09a7

    mul-float v1, v1, v3

    const v3, 0x3fa8e3c6

    mul-float v45, v45, v3

    add-float/2addr v10, v1

    aput v10, p1, v5

    sub-float v45, v45, v1

    aput v45, p1, v7

    add-float v1, v36, v9

    const v3, -0x413ee11c

    mul-float v36, v36, v3

    const v3, 0x3f5ebe05

    mul-float v1, v1, v3

    const v3, 0x3fae764c

    mul-float v9, v9, v3

    const/16 v3, 0xa

    add-float v36, v36, v1

    aput v36, p1, v3

    const/16 v3, 0x15

    sub-float/2addr v9, v1

    aput v9, p1, v3

    add-float v1, v14, v35

    const v3, -0x41886bb6

    mul-float v14, v14, v3

    const v3, 0x3f514d3d

    mul-float v1, v1, v3

    const v3, 0x3fb25ab4

    mul-float v35, v35, v3

    add-float/2addr v14, v1

    aput v14, p1, v8

    sub-float v35, v35, v1

    aput v35, p1, v11

    add-float v1, v38, v33

    const v3, -0x422aef2c

    mul-float v38, v38, v3

    const v3, 0x3f41d870

    mul-float v1, v1, v3

    const v3, 0x3fb48763

    mul-float v33, v33, v3

    add-float v38, v38, v1

    aput v38, p1, v16

    sub-float v33, v33, v1

    aput v33, p1, v19

    add-float v1, v18, v29

    const v3, 0x3d0e2871

    mul-float v18, v18, v3

    const v3, 0x3f3085bb

    mul-float v1, v1, v3

    const v3, 0x3fb4f6fe

    mul-float v29, v29, v3

    add-float v18, v18, v1

    aput v18, p1, v2

    sub-float v29, v29, v1

    aput v29, p1, v0

    add-float v0, v40, v17

    const v1, 0x3e314504

    mul-float v40, v40, v1

    const v1, 0x3f1d7fd1

    mul-float v0, v0, v1

    const v1, 0x3fb3a872

    mul-float v17, v17, v1

    add-float v40, v40, v0

    aput v40, p1, v27

    sub-float v17, v17, v0

    aput v17, p1, v24

    add-float v0, v22, v39

    const v1, 0x3e9ea570

    mul-float v22, v22, v1

    const v1, 0x3f08f59b

    mul-float v0, v0, v1

    const v1, 0x3fb09ef7

    mul-float v39, v39, v1

    add-float v22, v22, v0

    aput v22, p1, v15

    sub-float v39, v39, v0

    aput v39, p1, v12

    add-float v0, v42, v37

    const v1, 0x3ee3213d

    mul-float v42, v42, v1

    const v1, 0x3ee63375

    mul-float v0, v0, v1

    const v1, 0x3fabe20a

    mul-float v37, v37, v1

    add-float v42, v42, v0

    aput v42, p1, v23

    sub-float v37, v37, v0

    aput v37, p1, v20

    add-float v0, v26, v21

    const v1, 0x3f12b689

    mul-float v26, v26, v1

    const v1, 0x3eb8442a

    mul-float v0, v0, v1

    const v1, 0x3fa57d59

    mul-float v21, v21, v1

    const/16 v1, 0x18

    add-float v26, v26, v0

    aput v26, p1, v1

    const/4 v1, 0x7

    sub-float v21, v21, v0

    aput v21, p1, v1

    add-float v0, v44, v13

    const v1, 0x3f3272be

    mul-float v44, v44, v1

    const v1, 0x3e888e93

    mul-float v0, v0, v1

    const v1, 0x3f9d80a8

    mul-float v13, v13, v1

    const/16 v1, 0x1a

    add-float v44, v44, v0

    aput v44, p1, v1

    const/4 v1, 0x5

    sub-float/2addr v13, v0

    aput v13, p1, v1

    add-float v0, v28, v25

    const v1, 0x3f5076ff

    mul-float v28, v28, v1

    const v1, 0x3e2f10a2

    mul-float v0, v0, v1

    const v1, 0x3f93ffa8

    mul-float v25, v25, v1

    const/16 v1, 0x1c

    add-float v28, v28, v0

    aput v28, p1, v1

    const/4 v1, 0x3

    sub-float v25, v25, v0

    aput v25, p1, v1

    add-float v0, v46, v43

    const v1, 0x3f6c794d

    mul-float v46, v46, v1

    const v1, 0x3d96a905

    mul-float v0, v0, v1

    const v1, 0x3f8911c7

    mul-float v43, v43, v1

    const/16 v1, 0x1e

    add-float v46, v46, v0

    aput v46, p1, v1

    const/4 v1, 0x1

    sub-float v43, v43, v0

    aput v43, p1, v1

    return-void
.end method

.method private DST4_32([F[F)V
    .locals 56

    const/4 v0, 0x0

    aget v1, p2, v0

    const/4 v2, 0x1

    aget v3, p2, v2

    sub-float v4, v1, v3

    const/4 v5, 0x2

    aget v6, p2, v5

    sub-float v3, v6, v3

    const/4 v7, 0x3

    aget v8, p2, v7

    sub-float/2addr v6, v8

    const/4 v9, 0x4

    aget v10, p2, v9

    sub-float v8, v10, v8

    const/4 v11, 0x5

    aget v12, p2, v11

    sub-float/2addr v10, v12

    const/4 v13, 0x6

    aget v14, p2, v13

    sub-float v12, v14, v12

    const/4 v15, 0x7

    aget v16, p2, v15

    sub-float v14, v14, v16

    const/16 v17, 0x8

    aget v18, p2, v17

    sub-float v16, v18, v16

    const/16 v19, 0x9

    aget v20, p2, v19

    sub-float v18, v18, v20

    const/16 v21, 0xa

    aget v22, p2, v21

    sub-float v20, v22, v20

    const/16 v23, 0xb

    aget v24, p2, v23

    sub-float v22, v22, v24

    const/16 v25, 0xc

    aget v26, p2, v25

    sub-float v24, v26, v24

    const/16 v27, 0xd

    aget v28, p2, v27

    sub-float v26, v26, v28

    const/16 v29, 0xe

    aget v30, p2, v29

    sub-float v28, v30, v28

    const/16 v31, 0xf

    aget v32, p2, v31

    sub-float v30, v30, v32

    const/16 v33, 0x10

    aget v33, p2, v33

    sub-float v32, v33, v32

    const/16 v34, 0x11

    aget v34, p2, v34

    sub-float v33, v33, v34

    const/16 v35, 0x12

    aget v35, p2, v35

    sub-float v34, v35, v34

    const/16 v36, 0x13

    aget v36, p2, v36

    sub-float v35, v35, v36

    const/16 v37, 0x14

    aget v37, p2, v37

    sub-float v36, v37, v36

    const/16 v38, 0x15

    aget v38, p2, v38

    sub-float v37, v37, v38

    const/16 v39, 0x16

    aget v39, p2, v39

    sub-float v38, v39, v38

    const/16 v40, 0x17

    aget v40, p2, v40

    sub-float v39, v39, v40

    const/16 v41, 0x18

    aget v41, p2, v41

    sub-float v40, v41, v40

    const/16 v42, 0x19

    aget v42, p2, v42

    sub-float v41, v41, v42

    const/16 v43, 0x1a

    aget v43, p2, v43

    sub-float v42, v43, v42

    const/16 v44, 0x1b

    aget v44, p2, v44

    sub-float v43, v43, v44

    const/16 v45, 0x1c

    aget v45, p2, v45

    sub-float v44, v45, v44

    const/16 v46, 0x1d

    aget v46, p2, v46

    sub-float v45, v45, v46

    const/16 v47, 0x1e

    aget v47, p2, v47

    sub-float v46, v47, v46

    const/16 v48, 0x1f

    aget v48, p2, v48

    sub-float v47, v47, v48

    const v48, 0x3f3504f3

    mul-float v32, v32, v48

    sub-float v49, v1, v32

    add-float v1, v1, v32

    add-float v32, v16, v40

    const v50, 0x3fa73d75

    mul-float v16, v16, v50

    const v51, -0x40937ca2

    mul-float v32, v32, v51

    const v52, -0x40f5742c

    mul-float v40, v40, v52

    add-float v16, v16, v32

    sub-float v40, v40, v32

    sub-float v32, v1, v40

    add-float v1, v1, v40

    sub-float v40, v49, v16

    add-float v49, v49, v16

    sub-float v16, v24, v36

    add-float v24, v24, v36

    mul-float v24, v24, v48

    sub-float v36, v8, v24

    add-float v8, v8, v24

    mul-float v16, v16, v48

    sub-float v24, v16, v44

    add-float v16, v16, v44

    add-float v44, v16, v8

    const v53, -0x40b6dcb2

    mul-float v16, v16, v53

    const v53, 0x3f7b14be

    mul-float v44, v44, v53

    const v53, 0x3f968317

    mul-float v8, v8, v53

    add-float v16, v16, v44

    sub-float v8, v8, v44

    add-float v44, v24, v36

    const v54, -0x4172bd51

    mul-float v24, v24, v54

    const v54, 0x3f54db31

    mul-float v44, v44, v54

    const v54, 0x3fb18a86

    mul-float v36, v36, v54

    add-float v24, v24, v44

    sub-float v36, v36, v44

    sub-float v44, v1, v16

    add-float v1, v1, v16

    sub-float v16, v49, v24

    add-float v49, v49, v24

    sub-float v24, v40, v36

    add-float v40, v40, v36

    sub-float v36, v32, v8

    add-float v32, v32, v8

    sub-float v8, v12, v20

    add-float v12, v12, v20

    sub-float v20, v28, v34

    add-float v28, v28, v34

    sub-float v34, v38, v42

    add-float v38, v38, v42

    mul-float v28, v28, v48

    sub-float v42, v3, v28

    add-float v3, v3, v28

    add-float v28, v12, v38

    mul-float v12, v12, v50

    mul-float v28, v28, v51

    mul-float v38, v38, v52

    add-float v12, v12, v28

    sub-float v38, v38, v28

    sub-float v28, v3, v38

    add-float v3, v3, v38

    sub-float v38, v42, v12

    add-float v42, v42, v12

    mul-float v20, v20, v48

    sub-float v12, v46, v20

    add-float v46, v46, v20

    add-float v20, v34, v8

    mul-float v34, v34, v50

    mul-float v20, v20, v51

    mul-float v8, v8, v52

    add-float v34, v34, v20

    sub-float v8, v8, v20

    sub-float v20, v46, v8

    add-float v46, v46, v8

    sub-float v8, v12, v34

    add-float v12, v12, v34

    add-float v34, v46, v3

    const v55, -0x409a533a

    mul-float v46, v46, v55

    const v55, 0x3f7ec46d

    mul-float v34, v34, v55

    const v55, 0x3f8bee0a

    mul-float v3, v3, v55

    add-float v46, v46, v34

    sub-float v3, v3, v34

    sub-float v34, v42, v12

    const v55, -0x40d5560e

    mul-float v12, v12, v55

    const v55, 0x3f74fa0b

    mul-float v34, v34, v55

    const v55, 0x3f9fa512

    mul-float v42, v42, v55

    sub-float v12, v34, v12

    sub-float v42, v42, v34

    add-float v34, v8, v38

    const v55, -0x412dcfbb

    mul-float v8, v8, v55

    const v55, 0x3f61c598

    mul-float v34, v34, v55

    const v55, 0x3fad3986

    mul-float v38, v38, v55

    add-float v8, v8, v34

    sub-float v38, v38, v34

    sub-float v34, v28, v20

    const v55, -0x41f20e57

    mul-float v20, v20, v55

    const v55, 0x3f45e403

    mul-float v34, v34, v55

    const v55, 0x3fb425ce

    mul-float v28, v28, v55

    sub-float v20, v34, v20

    sub-float v28, v28, v34

    sub-float v34, v1, v46

    add-float v1, v1, v46

    sub-float v46, v49, v12

    add-float v49, v49, v12

    sub-float v12, v40, v8

    add-float v40, v40, v8

    sub-float v8, v32, v20

    add-float v32, v32, v20

    sub-float v20, v36, v28

    add-float v36, v36, v28

    sub-float v28, v24, v38

    add-float v24, v24, v38

    sub-float v38, v16, v42

    add-float v16, v16, v42

    sub-float v42, v44, v3

    add-float v44, v44, v3

    add-float v3, v4, v47

    const v55, 0x3f862061

    mul-float v4, v4, v55

    const v55, -0x40804ef1

    mul-float v3, v3, v55

    const v55, -0x408cdea4

    mul-float v47, v47, v55

    add-float/2addr v4, v3

    sub-float v47, v47, v3

    add-float v3, v10, v43

    const v55, 0x3f9b43f5

    mul-float v10, v10, v55

    const v55, -0x4087ac08

    mul-float v3, v3, v55

    const v55, -0x40c5dffb

    mul-float v43, v43, v55

    add-float/2addr v10, v3

    sub-float v43, v43, v3

    add-float v3, v18, v39

    const v55, 0x3faa700c

    mul-float v18, v18, v55

    const v55, -0x40989428

    mul-float v3, v3, v55

    const v55, -0x410c10d1

    mul-float v39, v39, v55

    add-float v18, v18, v3

    sub-float v39, v39, v3

    add-float v3, v26, v35

    const v55, 0x3fb30f61

    mul-float v26, v26, v55

    const v55, -0x40b260fe

    mul-float v3, v3, v55

    const v55, -0x41ab82f7

    mul-float v35, v35, v55

    add-float v26, v26, v3

    sub-float v35, v35, v3

    add-float v3, v33, v30

    const v55, 0x3fb4cd21

    mul-float v33, v33, v55

    const v55, -0x40d414b6

    mul-float v3, v3, v55

    const v55, 0x3d8e1d7b

    mul-float v30, v30, v55

    add-float v33, v33, v3

    sub-float v30, v30, v3

    add-float v3, v37, v22

    const v55, 0x3faf982b

    mul-float v37, v37, v55

    const v55, -0x40fc63c3

    mul-float v3, v3, v55

    const v55, 0x3eafefbb

    mul-float v22, v22, v55

    add-float v37, v37, v3

    sub-float v22, v22, v3

    add-float v3, v41, v14

    const v55, 0x3fa3a3b9

    mul-float v41, v41, v55

    const v55, -0x4153832c

    mul-float v3, v3, v55

    const v55, 0x3f1aca9e

    mul-float v14, v14, v55

    add-float v41, v41, v3

    sub-float/2addr v14, v3

    add-float v3, v45, v6

    const v55, 0x3f916566

    mul-float v45, v45, v55

    const v55, -0x41e9bf7d

    mul-float v3, v3, v55

    const v55, 0x3f57aa8b

    mul-float v6, v6, v55

    add-float v45, v45, v3

    sub-float/2addr v6, v3

    sub-float v3, v47, v30

    add-float v47, v47, v30

    sub-float v30, v4, v33

    add-float v4, v4, v33

    sub-float v33, v43, v22

    add-float v43, v43, v22

    sub-float v22, v10, v37

    add-float v10, v10, v37

    sub-float v37, v39, v14

    add-float v39, v39, v14

    sub-float v14, v18, v41

    add-float v18, v18, v41

    sub-float v41, v35, v6

    add-float v35, v35, v6

    sub-float v6, v26, v45

    add-float v26, v26, v45

    add-float v45, v3, v30

    mul-float v3, v3, v53

    const v55, -0x4084eb42

    mul-float v45, v45, v55

    const v55, -0x40b6dcb2

    mul-float v30, v30, v55

    add-float v3, v3, v45

    sub-float v30, v30, v45

    add-float v45, v33, v22

    mul-float v33, v33, v54

    const v55, -0x40f1c626

    mul-float v45, v45, v55

    const v55, 0x3e8d42af

    mul-float v22, v22, v55

    add-float v33, v33, v45

    sub-float v22, v22, v45

    add-float v45, v37, v14

    const v55, 0x3f49234e

    mul-float v37, v37, v55

    const v55, 0x3e47c5c2

    mul-float v45, v45, v55

    mul-float v14, v14, v53

    add-float v37, v37, v45

    sub-float v14, v14, v45

    add-float v45, v41, v6

    const v53, -0x4172bd51

    mul-float v41, v41, v53

    const v53, 0x3f54db31

    mul-float v45, v45, v53

    mul-float v6, v6, v54

    add-float v41, v41, v45

    sub-float v6, v6, v45

    sub-float v45, v47, v39

    add-float v47, v47, v39

    sub-float v39, v4, v18

    add-float v4, v4, v18

    sub-float v18, v43, v35

    add-float v43, v43, v35

    sub-float v35, v10, v26

    add-float v10, v10, v26

    sub-float v26, v30, v14

    add-float v30, v30, v14

    sub-float v14, v3, v37

    add-float v3, v3, v37

    sub-float v37, v22, v6

    add-float v22, v22, v6

    sub-float v6, v33, v41

    add-float v33, v33, v41

    add-float v41, v45, v39

    mul-float v45, v45, v50

    mul-float v41, v41, v51

    mul-float v39, v39, v52

    add-float v45, v45, v41

    sub-float v39, v39, v41

    add-float v41, v18, v35

    const v53, 0x3f0a8bd4

    mul-float v18, v18, v53

    const v53, 0x3ec3ef15

    mul-float v41, v41, v53

    mul-float v35, v35, v50

    add-float v18, v18, v41

    sub-float v35, v35, v41

    add-float v41, v26, v14

    mul-float v26, v26, v50

    mul-float v41, v41, v51

    mul-float v14, v14, v52

    add-float v26, v26, v41

    sub-float v14, v14, v41

    add-float v41, v37, v6

    const v51, 0x3f0a8bd4

    mul-float v37, v37, v51

    const v51, 0x3ec3ef15

    mul-float v41, v41, v51

    mul-float v6, v6, v50

    add-float v37, v37, v41

    sub-float v6, v6, v41

    sub-float v41, v47, v43

    add-float v47, v47, v43

    sub-float v43, v4, v10

    add-float/2addr v4, v10

    sub-float v10, v39, v35

    add-float v39, v39, v35

    sub-float v35, v45, v18

    add-float v45, v45, v18

    sub-float v18, v30, v22

    add-float v30, v30, v22

    sub-float v22, v3, v33

    add-float v3, v3, v33

    sub-float v33, v14, v6

    add-float/2addr v14, v6

    sub-float v6, v26, v37

    add-float v26, v26, v37

    sub-float v37, v41, v43

    add-float v41, v41, v43

    mul-float v37, v37, v48

    mul-float v41, v41, v48

    sub-float v43, v10, v35

    add-float v10, v10, v35

    mul-float v43, v43, v48

    mul-float v10, v10, v48

    sub-float v35, v18, v22

    add-float v18, v18, v22

    mul-float v35, v35, v48

    mul-float v18, v18, v48

    sub-float v22, v33, v6

    add-float v33, v33, v6

    mul-float v22, v22, v48

    mul-float v33, v33, v48

    sub-float v6, v1, v47

    add-float v1, v1, v47

    sub-float v47, v49, v30

    add-float v49, v49, v30

    sub-float v30, v40, v14

    add-float v40, v40, v14

    sub-float v14, v32, v39

    add-float v32, v32, v39

    sub-float v39, v36, v10

    add-float v36, v36, v10

    sub-float v10, v24, v33

    add-float v24, v24, v33

    sub-float v33, v16, v18

    add-float v16, v16, v18

    sub-float v18, v44, v41

    add-float v44, v44, v41

    sub-float v41, v42, v37

    add-float v42, v42, v37

    sub-float v37, v38, v35

    add-float v38, v38, v35

    sub-float v35, v28, v22

    add-float v28, v28, v22

    sub-float v22, v20, v43

    add-float v20, v20, v43

    sub-float v43, v8, v45

    add-float v8, v8, v45

    sub-float v45, v12, v26

    add-float v12, v12, v26

    sub-float v26, v46, v3

    add-float v46, v46, v3

    sub-float v3, v34, v4

    add-float v34, v34, v4

    const v4, 0x3f0009df

    mul-float v1, v1, v4

    const/16 v4, 0x1f

    aput v1, p1, v4

    const v1, 0x3f005907

    mul-float v49, v49, v1

    const/16 v1, 0x1e

    aput v49, p1, v1

    const v1, 0x3f00f84c

    mul-float v40, v40, v1

    const/16 v1, 0x1d

    aput v40, p1, v1

    const v1, 0x3f01e9a1

    mul-float v32, v32, v1

    const/16 v1, 0x1c

    aput v32, p1, v1

    const v1, 0x3f033005

    mul-float v36, v36, v1

    const/16 v1, 0x1b

    aput v36, p1, v1

    const v1, 0x3f04cf99

    mul-float v24, v24, v1

    const/16 v1, 0x1a

    aput v24, p1, v1

    const v1, 0x3f06cdc5

    mul-float v16, v16, v1

    const/16 v1, 0x19

    aput v16, p1, v1

    const v1, 0x3f093163

    mul-float v44, v44, v1

    const/16 v1, 0x18

    aput v44, p1, v1

    const v1, 0x3f0c02fa

    mul-float v42, v42, v1

    const/16 v1, 0x17

    aput v42, p1, v1

    const v1, 0x3f0f4d13

    mul-float v38, v38, v1

    const/16 v1, 0x16

    aput v38, p1, v1

    const v1, 0x3f131c9a

    mul-float v28, v28, v1

    const/16 v1, 0x15

    aput v28, p1, v1

    const v1, 0x3f17816b

    mul-float v20, v20, v1

    const/16 v1, 0x14

    aput v20, p1, v1

    const v1, 0x3f1c8f06

    mul-float v8, v8, v1

    const/16 v1, 0x13

    aput v8, p1, v1

    const v1, 0x3f225d7c

    mul-float v12, v12, v1

    const/16 v1, 0x12

    aput v12, p1, v1

    const v1, 0x3f290ab8

    mul-float v46, v46, v1

    const/16 v1, 0x11

    aput v46, p1, v1

    const v1, 0x3f30bc3a

    mul-float v34, v34, v1

    const/16 v1, 0x10

    aput v34, p1, v1

    const v1, 0x3f39a180

    mul-float v3, v3, v1

    aput v3, p1, v31

    const v1, 0x3f43f76d

    mul-float v26, v26, v1

    aput v26, p1, v29

    const v1, 0x3f500d3f

    mul-float v45, v45, v1

    aput v45, p1, v27

    const v1, 0x3f5e4bd7

    mul-float v43, v43, v1

    aput v43, p1, v25

    const v1, 0x3f6f40df

    mul-float v22, v22, v1

    aput v22, p1, v23

    const v1, 0x3f81d821

    mul-float v35, v35, v1

    aput v35, p1, v21

    const v1, 0x3f8e585d

    mul-float v37, v37, v1

    aput v37, p1, v19

    const v1, 0x3f9dee3b

    mul-float v41, v41, v1

    aput v41, p1, v17

    const v1, 0x3fb1d462

    mul-float v18, v18, v1

    aput v18, p1, v15

    const v1, 0x3fcc0749

    mul-float v33, v33, v1

    aput v33, p1, v13

    const v1, 0x3feff562

    mul-float v10, v10, v1

    aput v10, p1, v11

    const v1, 0x40120d1c

    mul-float v39, v39, v1

    aput v39, p1, v9

    const v1, 0x403b2d1d

    mul-float v14, v14, v1

    aput v14, p1, v7

    const v1, 0x4082b522

    mul-float v30, v30, v1

    aput v30, p1, v5

    const v1, 0x40d97efb

    mul-float v47, v47, v1

    aput v47, p1, v2

    const v1, 0x41a2fdb4

    mul-float v6, v6, v1

    aput v6, p1, v0

    return-void
.end method


# virtual methods
.method public reset()V
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    return-void
.end method

.method sbr_qmf_synthesis_32(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V
    .locals 16

    move-object/from16 v0, p0

    const/16 v1, 0x20

    new-array v2, v1, [F

    new-array v3, v1, [F

    const/4 v4, 0x0

    move-object/from16 v5, p1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    iget v8, v5, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    if-ge v6, v8, :cond_4

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v1, :cond_0

    aget-object v9, p2, v6

    aget-object v9, v9, v8

    aget v10, v9, v4

    sget-object v11, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf32_pre_twiddle:[[F

    aget-object v11, v11, v8

    aget v12, v11, v4

    mul-float v10, v10, v12

    const/4 v12, 0x1

    aget v13, v9, v12

    aget v14, v11, v12

    mul-float v13, v13, v14

    sub-float/2addr v10, v13

    aput v10, v2, v8

    aget v10, v9, v12

    aget v13, v11, v4

    mul-float v10, v10, v13

    aget v9, v9, v4

    aget v11, v11, v12

    mul-float v9, v9, v11

    add-float/2addr v10, v9

    aput v10, v3, v8

    aget v9, v2, v8

    const/high16 v10, 0x3c800000    # 0.015625f

    mul-float v9, v9, v10

    aput v9, v2, v8

    aget v9, v3, v8

    mul-float v9, v9, v10

    aput v9, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_0
    invoke-direct {v0, v2, v2}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->DCT4_32([F[F)V

    invoke-direct {v0, v3, v3}, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->DST4_32([F[F)V

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v1, :cond_1

    iget-object v9, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v10, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int v11, v10, v8

    add-int/lit16 v12, v10, 0x280

    add-int/2addr v12, v8

    aget v13, v2, v8

    neg-float v13, v13

    aget v14, v3, v8

    add-float/2addr v13, v14

    aput v13, v9, v12

    aput v13, v9, v11

    add-int/lit8 v11, v10, 0x3f

    sub-int/2addr v11, v8

    add-int/lit16 v10, v10, 0x280

    add-int/lit8 v10, v10, 0x3f

    sub-int/2addr v10, v8

    aget v12, v2, v8

    aget v13, v3, v8

    add-float/2addr v12, v13

    aput v12, v9, v10

    aput v12, v9, v11

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_1
    const/4 v8, 0x0

    :goto_3
    const/16 v9, 0x240

    if-ge v8, v1, :cond_2

    add-int/lit8 v10, v7, 0x1

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/2addr v12, v8

    aget v11, v11, v12

    sget-object v12, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    mul-int/lit8 v13, v8, 0x2

    aget v12, v12, v13

    mul-float v11, v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit8 v14, v14, 0x60

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit8 v15, v13, 0x40

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x80

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0x80

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0xe0

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0xc0

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x100

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0x100

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x160

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0x140

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x180

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0x180

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x1e0

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0x1c0

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x200

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v15, v13, 0x200

    aget v14, v14, v15

    mul-float v12, v12, v14

    add-float/2addr v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    iget v14, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v14, 0x260

    add-int/2addr v14, v8

    aget v12, v12, v14

    sget-object v14, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/2addr v13, v9

    aget v9, v14, v13

    mul-float v12, v12, v9

    add-float/2addr v11, v12

    aput v11, p3, v7

    add-int/lit8 v8, v8, 0x1

    move v7, v10

    goto/16 :goto_3

    :cond_2
    iget v8, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit8 v8, v8, -0x40

    iput v8, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    if-gez v8, :cond_3

    iput v9, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method sbr_qmf_synthesis_64(Lnet/sourceforge/jaad/aac/sbr/SBR;[[[F[F)V
    .locals 27

    move-object/from16 v0, p0

    const/16 v1, 0x20

    new-array v2, v1, [F

    new-array v3, v1, [F

    new-array v4, v1, [F

    new-array v5, v1, [F

    new-array v6, v1, [F

    new-array v7, v1, [F

    new-array v8, v1, [F

    new-array v9, v1, [F

    const/4 v10, 0x0

    move-object/from16 v11, p1

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    iget v14, v11, Lnet/sourceforge/jaad/aac/sbr/SBR;->numTimeSlotsRate:I

    if-ge v12, v14, :cond_4

    aget-object v14, p2, v12

    const/4 v15, 0x1

    aget-object v16, v14, v15

    aget v16, v16, v10

    const/high16 v17, 0x3c800000    # 0.015625f

    mul-float v16, v16, v17

    const/16 v1, 0x1f

    aput v16, v3, v1

    aget-object v16, v14, v10

    aget v16, v16, v10

    mul-float v16, v16, v17

    aput v16, v2, v10

    const/16 v16, 0x3e

    aget-object v18, v14, v16

    aget v18, v18, v15

    mul-float v18, v18, v17

    aput v18, v7, v1

    const/16 v18, 0x3f

    aget-object v19, v14, v18

    aget v19, v19, v15

    mul-float v19, v19, v17

    aput v19, v6, v10

    :goto_1
    if-ge v15, v1, :cond_0

    rsub-int/lit8 v20, v15, 0x1f

    mul-int/lit8 v21, v15, 0x2

    add-int/lit8 v22, v21, 0x1

    aget-object v23, v14, v22

    aget v23, v23, v10

    mul-float v23, v23, v17

    aput v23, v3, v20

    aget-object v23, v14, v21

    aget v23, v23, v10

    mul-float v23, v23, v17

    aput v23, v2, v15

    rsub-int/lit8 v22, v22, 0x3f

    aget-object v22, v14, v22

    const/16 v19, 0x1

    aget v22, v22, v19

    mul-float v22, v22, v17

    aput v22, v7, v20

    rsub-int/lit8 v20, v21, 0x3f

    aget-object v20, v14, v20

    aget v20, v20, v19

    mul-float v20, v20, v17

    aput v20, v6, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_0
    aget-object v15, v14, v18

    aget v15, v15, v10

    mul-float v15, v15, v17

    aput v15, v3, v10

    aget-object v15, v14, v16

    aget v15, v15, v10

    mul-float v15, v15, v17

    aput v15, v2, v1

    aget-object v15, v14, v10

    const/16 v16, 0x1

    aget v15, v15, v16

    mul-float v15, v15, v17

    aput v15, v7, v10

    aget-object v14, v14, v16

    aget v14, v14, v16

    mul-float v17, v17, v14

    aput v17, v6, v1

    invoke-static {v2, v3, v4, v5}, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_kernel([F[F[F[F)V

    invoke-static {v6, v7, v8, v9}, Lnet/sourceforge/jaad/aac/sbr/DCT;->dct4_kernel([F[F[F[F)V

    iget v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit16 v14, v1, 0x500

    const/16 v10, 0x20

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v10, :cond_1

    iget-object v10, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    mul-int/lit8 v17, v15, 0x2

    add-int v18, v1, v17

    add-int v20, v14, v17

    aget v21, v8, v15

    aget v22, v4, v15

    sub-float v21, v21, v22

    aput v21, v10, v20

    aput v21, v10, v18

    add-int/lit8 v21, v1, 0x7f

    sub-int v22, v21, v17

    add-int/lit8 v23, v14, 0x7f

    sub-int v24, v23, v17

    aget v25, v8, v15

    aget v26, v4, v15

    add-float v25, v25, v26

    aput v25, v10, v24

    aput v25, v10, v22

    const/16 v19, 0x1

    add-int/lit8 v18, v18, 0x1

    add-int/lit8 v20, v20, 0x1

    rsub-int/lit8 v22, v15, 0x1f

    aget v24, v9, v22

    aget v25, v5, v22

    add-float v24, v24, v25

    aput v24, v10, v20

    aput v24, v10, v18

    add-int/lit8 v17, v17, 0x1

    sub-int v21, v21, v17

    sub-int v23, v23, v17

    aget v17, v9, v22

    aget v18, v5, v22

    sub-float v17, v17, v18

    aput v17, v10, v23

    aput v17, v10, v21

    add-int/lit8 v15, v15, 0x1

    const/16 v10, 0x20

    goto :goto_2

    :cond_1
    iget v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    const/4 v10, 0x0

    :goto_3
    const/16 v14, 0x40

    if-ge v10, v14, :cond_2

    add-int/lit8 v14, v13, 0x1

    iget-object v15, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    move-object/from16 v17, v2

    add-int v2, v1, v10

    add-int/lit8 v18, v2, 0x0

    aget v15, v15, v18

    sget-object v18, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit8 v19, v10, 0x0

    aget v18, v18, v19

    mul-float v15, v15, v18

    move/from16 v18, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    move-object/from16 v19, v3

    add-int/lit16 v3, v2, 0xc0

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit8 v20, v10, 0x40

    aget v3, v3, v20

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x100

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    move-object/from16 v20, v4

    add-int/lit16 v4, v10, 0x80

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x1c0

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v4, v10, 0xc0

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x200

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v4, v10, 0x100

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x2c0

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v4, v10, 0x140

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x300

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v4, v10, 0x180

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x3c0

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v4, v10, 0x1c0

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v3, v2, 0x400

    aget v1, v1, v3

    sget-object v3, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v4, v10, 0x200

    aget v3, v3, v4

    mul-float v1, v1, v3

    add-float/2addr v15, v1

    iget-object v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v:[F

    add-int/lit16 v2, v2, 0x4c0

    aget v1, v1, v2

    sget-object v2, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->qmf_c:[F

    add-int/lit16 v3, v10, 0x240

    aget v2, v2, v3

    mul-float v1, v1, v2

    add-float/2addr v15, v1

    aput v15, p3, v13

    add-int/lit8 v10, v10, 0x1

    move v13, v14

    move-object/from16 v2, v17

    move/from16 v1, v18

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    goto/16 :goto_3

    :cond_2
    move-object/from16 v17, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    iget v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    add-int/lit8 v1, v1, -0x80

    iput v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    if-gez v1, :cond_3

    const/16 v1, 0x480

    iput v1, v0, Lnet/sourceforge/jaad/aac/sbr/SynthesisFilterbank;->v_index:I

    :cond_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, v17

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    const/16 v1, 0x20

    const/4 v10, 0x0

    goto/16 :goto_0

    :cond_4
    return-void
.end method
