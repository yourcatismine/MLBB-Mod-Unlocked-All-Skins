.class Lnet/sourceforge/jaad/aac/ps/PSFilterbank;
.super Ljava/lang/Object;
.source "PSFilterbank.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/ps/PSTables;


# instance fields
.field private buffer:[[[F

.field private frame_len:I

.field private resolution20:[I

.field private resolution34:[I

.field private temp:[[[F

.field private work:[[F


# direct methods
.method constructor <init>(I)V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v1, v0, [I

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->resolution20:[I

    const/4 v2, 0x5

    new-array v2, v2, [I

    iput-object v2, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->resolution34:[I

    const/4 v3, 0x0

    const/16 v4, 0xc

    aput v4, v2, v3

    const/4 v5, 0x1

    const/16 v6, 0x8

    aput v6, v2, v5

    const/4 v7, 0x2

    const/4 v8, 0x4

    aput v8, v2, v7

    aput v8, v2, v0

    aput v8, v2, v8

    aput v6, v1, v3

    aput v7, v1, v5

    aput v7, v1, v7

    iput p1, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    add-int/2addr p1, v4

    new-array v1, v7, [I

    aput v7, v1, v5

    aput p1, v1, v3

    sget-object p1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    new-array p1, v0, [I

    fill-array-data p1, :array_0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->buffer:[[[F

    iget p1, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    new-array v0, v0, [I

    aput v7, v0, v7

    aput v4, v0, v5

    aput p1, v0, v3

    sget-object p1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[[F

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->temp:[[[F

    return-void

    :array_0
    .array-data 4
        0x5
        0x2
        0x2
    .end array-data
.end method

.method static DCT3_4_unscaled([F[F)V
    .locals 9

    const/4 v0, 0x2

    aget v1, p1, v0

    const v2, 0x3f3504f3

    mul-float v1, v1, v2

    const/4 v2, 0x0

    aget v3, p1, v2

    sub-float v4, v3, v1

    add-float/2addr v3, v1

    const/4 v1, 0x1

    aget v5, p1, v1

    const/4 v6, 0x3

    aget p1, p1, v6

    add-float v7, v5, p1

    const v8, 0x3fa73d75

    mul-float v5, v5, v8

    const v8, -0x40937ca2

    mul-float v7, v7, v8

    const v8, -0x40f5742c

    mul-float p1, p1, v8

    add-float/2addr v5, v7

    sub-float/2addr p1, v7

    sub-float v7, v3, p1

    aput v7, p0, v6

    add-float/2addr v3, p1

    aput v3, p0, v2

    sub-float p1, v4, v5

    aput p1, p0, v0

    add-float/2addr v4, v5

    aput v4, p0, v1

    return-void
.end method

.method static channel_filter2(I[F[[F[[[F)V
    .locals 32

    const/4 v0, 0x0

    const/4 v2, 0x0

    move/from16 v1, p0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p1, v0

    add-int/lit8 v4, v2, 0x0

    aget-object v4, p2, v4

    aget v5, v4, v0

    add-int/lit8 v6, v2, 0xc

    aget-object v6, p2, v6

    aget v7, v6, v0

    add-float/2addr v5, v7

    mul-float v5, v5, v3

    const/4 v7, 0x1

    aget v8, p1, v7

    add-int/lit8 v9, v2, 0x1

    aget-object v10, p2, v9

    aget v11, v10, v0

    add-int/lit8 v12, v2, 0xb

    aget-object v12, p2, v12

    aget v13, v12, v0

    add-float/2addr v11, v13

    mul-float v11, v11, v8

    const/4 v13, 0x2

    aget v13, p1, v13

    add-int/lit8 v14, v2, 0x2

    aget-object v14, p2, v14

    aget v15, v14, v0

    add-int/lit8 v16, v2, 0xa

    aget-object v16, p2, v16

    aget v17, v16, v0

    add-float v15, v15, v17

    mul-float v15, v15, v13

    const/16 v17, 0x3

    aget v17, p1, v17

    add-int/lit8 v18, v2, 0x3

    aget-object v18, p2, v18

    aget v19, v18, v0

    add-int/lit8 v20, v2, 0x9

    aget-object v20, p2, v20

    aget v21, v20, v0

    add-float v19, v19, v21

    mul-float v19, v19, v17

    const/16 v21, 0x4

    aget v21, p1, v21

    add-int/lit8 v22, v2, 0x4

    aget-object v22, p2, v22

    aget v23, v22, v0

    add-int/lit8 v24, v2, 0x8

    aget-object v24, p2, v24

    aget v25, v24, v0

    add-float v23, v23, v25

    mul-float v23, v23, v21

    const/16 v25, 0x5

    aget v25, p1, v25

    add-int/lit8 v26, v2, 0x5

    aget-object v26, p2, v26

    aget v27, v26, v0

    add-int/lit8 v28, v2, 0x7

    aget-object v28, p2, v28

    aget v29, v28, v0

    add-float v27, v27, v29

    mul-float v27, v27, v25

    const/16 v29, 0x6

    aget v29, p1, v29

    add-int/lit8 v30, v2, 0x6

    aget-object v30, p2, v30

    aget v31, v30, v0

    mul-float v31, v31, v29

    aget v4, v4, v7

    aget v6, v6, v7

    add-float/2addr v4, v6

    mul-float v3, v3, v4

    aget v4, v10, v7

    aget v6, v12, v7

    add-float/2addr v4, v6

    mul-float v8, v8, v4

    aget v4, v14, v7

    aget v6, v16, v7

    add-float/2addr v4, v6

    mul-float v13, v13, v4

    aget v4, v18, v7

    aget v6, v20, v7

    add-float/2addr v4, v6

    mul-float v17, v17, v4

    aget v4, v22, v7

    aget v6, v24, v7

    add-float/2addr v4, v6

    mul-float v21, v21, v4

    aget v4, v26, v7

    aget v6, v28, v7

    add-float/2addr v4, v6

    mul-float v25, v25, v4

    aget v4, v30, v7

    mul-float v29, v29, v4

    aget-object v2, p3, v2

    aget-object v4, v2, v0

    add-float v6, v5, v11

    add-float/2addr v6, v15

    add-float v6, v6, v19

    add-float v6, v6, v23

    add-float v6, v6, v27

    add-float v6, v6, v31

    aput v6, v4, v0

    add-float v6, v3, v8

    add-float/2addr v6, v13

    add-float v6, v6, v17

    add-float v6, v6, v21

    add-float v6, v6, v25

    add-float v6, v6, v29

    aput v6, v4, v7

    aget-object v2, v2, v7

    sub-float/2addr v5, v11

    add-float/2addr v5, v15

    sub-float v5, v5, v19

    add-float v5, v5, v23

    sub-float v5, v5, v27

    add-float v5, v5, v31

    aput v5, v2, v0

    sub-float/2addr v3, v8

    add-float/2addr v3, v13

    sub-float v3, v3, v17

    add-float v3, v3, v21

    sub-float v3, v3, v25

    add-float v3, v3, v29

    aput v3, v2, v7

    move v2, v9

    goto/16 :goto_0

    :cond_0
    return-void
.end method

.method static channel_filter4(I[F[[F[[[F)V
    .locals 33

    const/4 v0, 0x2

    new-array v1, v0, [F

    new-array v2, v0, [F

    new-array v3, v0, [F

    new-array v4, v0, [F

    const/4 v5, 0x0

    const/4 v7, 0x0

    move/from16 v6, p0

    :goto_0
    if-ge v7, v6, :cond_0

    aget v8, p1, v0

    add-int/lit8 v9, v7, 0x2

    aget-object v9, p2, v9

    aget v10, v9, v5

    add-int/lit8 v11, v7, 0xa

    aget-object v11, p2, v11

    aget v12, v11, v5

    add-float/2addr v10, v12

    mul-float v10, v10, v8

    neg-float v10, v10

    const/4 v12, 0x6

    aget v12, p1, v12

    add-int/lit8 v13, v7, 0x6

    aget-object v13, p2, v13

    aget v14, v13, v5

    mul-float v14, v14, v12

    add-float/2addr v10, v14

    aput v10, v1, v5

    const/4 v10, 0x1

    aget v14, p1, v10

    add-int/lit8 v15, v7, 0x1

    aget-object v16, p2, v15

    aget v17, v16, v5

    add-int/lit8 v18, v7, 0xb

    aget-object v18, p2, v18

    aget v19, v18, v5

    add-float v17, v17, v19

    mul-float v14, v14, v17

    const/16 v17, 0x3

    aget v19, p1, v17

    add-int/lit8 v20, v7, 0x3

    aget-object v20, p2, v20

    aget v21, v20, v5

    add-int/lit8 v22, v7, 0x9

    aget-object v22, p2, v22

    aget v23, v22, v5

    add-float v21, v21, v23

    mul-float v21, v21, v19

    add-float v14, v14, v21

    const/16 v21, 0x5

    aget v21, p1, v21

    add-int/lit8 v23, v7, 0x5

    aget-object v23, p2, v23

    aget v24, v23, v5

    add-int/lit8 v25, v7, 0x7

    aget-object v25, p2, v25

    aget v26, v25, v5

    add-float v24, v24, v26

    mul-float v24, v24, v21

    sub-float v14, v14, v24

    const v24, -0x40cafb0d

    mul-float v14, v14, v24

    aput v14, v1, v10

    aget v14, p1, v5

    add-int/lit8 v26, v7, 0x0

    aget-object v26, p2, v26

    aget v27, v26, v10

    add-int/lit8 v28, v7, 0xc

    aget-object v28, p2, v28

    aget v29, v28, v10

    sub-float v27, v27, v29

    mul-float v14, v14, v27

    const/16 v27, 0x4

    aget v27, p1, v27

    add-int/lit8 v29, v7, 0x4

    aget-object v29, p2, v29

    aget v30, v29, v10

    add-int/lit8 v31, v7, 0x8

    aget-object v31, p2, v31

    aget v32, v31, v10

    sub-float v30, v30, v32

    mul-float v30, v30, v27

    sub-float v14, v14, v30

    aput v14, v3, v5

    aget v14, p1, v10

    aget v30, v16, v10

    aget v32, v18, v10

    sub-float v30, v30, v32

    mul-float v14, v14, v30

    aget v30, v20, v10

    aget v32, v22, v10

    sub-float v30, v30, v32

    mul-float v30, v30, v19

    sub-float v14, v14, v30

    aget v30, v23, v10

    aget v32, v25, v10

    sub-float v30, v30, v32

    mul-float v30, v30, v21

    sub-float v14, v14, v30

    const v30, 0x3f3504f3

    mul-float v14, v14, v30

    aput v14, v3, v10

    aget v14, p1, v5

    aget v26, v26, v5

    aget v28, v28, v5

    sub-float v26, v26, v28

    mul-float v14, v14, v26

    aget v26, v29, v5

    aget v28, v31, v5

    sub-float v26, v26, v28

    mul-float v27, v27, v26

    sub-float v14, v14, v27

    aput v14, v2, v5

    aget v14, p1, v10

    aget v26, v16, v5

    aget v27, v18, v5

    sub-float v26, v26, v27

    mul-float v14, v14, v26

    aget v26, v20, v5

    aget v27, v22, v5

    sub-float v26, v26, v27

    mul-float v26, v26, v19

    sub-float v14, v14, v26

    aget v26, v23, v5

    aget v27, v25, v5

    sub-float v26, v26, v27

    mul-float v26, v26, v21

    sub-float v14, v14, v26

    mul-float v14, v14, v30

    aput v14, v2, v10

    aget v9, v9, v10

    aget v11, v11, v10

    add-float/2addr v9, v11

    mul-float v8, v8, v9

    neg-float v8, v8

    aget v9, v13, v10

    mul-float v12, v12, v9

    add-float/2addr v8, v12

    aput v8, v4, v5

    aget v8, p1, v10

    aget v9, v16, v10

    aget v11, v18, v10

    add-float/2addr v9, v11

    mul-float v8, v8, v9

    aget v9, v20, v10

    aget v11, v22, v10

    add-float/2addr v9, v11

    mul-float v19, v19, v9

    add-float v8, v8, v19

    aget v9, v23, v10

    aget v11, v25, v10

    add-float/2addr v9, v11

    mul-float v21, v21, v9

    sub-float v8, v8, v21

    mul-float v8, v8, v24

    aput v8, v4, v10

    aget-object v7, p3, v7

    aget-object v9, v7, v5

    aget v11, v1, v5

    aget v12, v1, v10

    add-float/2addr v11, v12

    aget v12, v3, v5

    add-float/2addr v11, v12

    aget v12, v3, v10

    add-float/2addr v11, v12

    aput v11, v9, v5

    aget v11, v2, v5

    neg-float v11, v11

    aget v12, v2, v10

    sub-float/2addr v11, v12

    aget v12, v4, v5

    add-float/2addr v11, v12

    add-float/2addr v11, v8

    aput v11, v9, v10

    aget-object v8, v7, v10

    aget v9, v1, v5

    aget v11, v1, v10

    sub-float/2addr v9, v11

    aget v11, v3, v5

    sub-float/2addr v9, v11

    aget v11, v3, v10

    add-float/2addr v9, v11

    aput v9, v8, v5

    aget v9, v2, v5

    aget v11, v2, v10

    sub-float/2addr v9, v11

    aget v11, v4, v5

    add-float/2addr v9, v11

    aget v11, v4, v10

    sub-float/2addr v9, v11

    aput v9, v8, v10

    aget-object v8, v7, v0

    aget v9, v1, v5

    aget v11, v1, v10

    sub-float/2addr v9, v11

    aget v11, v3, v5

    add-float/2addr v9, v11

    aget v11, v3, v10

    sub-float/2addr v9, v11

    aput v9, v8, v5

    aget v9, v2, v5

    neg-float v9, v9

    aget v11, v2, v10

    add-float/2addr v9, v11

    aget v11, v4, v5

    add-float/2addr v9, v11

    aget v11, v4, v10

    sub-float/2addr v9, v11

    aput v9, v8, v10

    aget-object v7, v7, v17

    aget v8, v1, v5

    aget v9, v1, v10

    add-float/2addr v8, v9

    aget v9, v3, v5

    sub-float/2addr v8, v9

    aget v9, v3, v10

    sub-float/2addr v8, v9

    aput v8, v7, v5

    aget v8, v2, v5

    aget v9, v2, v10

    add-float/2addr v8, v9

    aget v9, v4, v5

    add-float/2addr v8, v9

    aget v9, v4, v10

    add-float/2addr v8, v9

    aput v8, v7, v10

    move v7, v15

    goto/16 :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method DCT3_6_unscaled([F[F)V
    .locals 15

    const/4 v0, 0x3

    aget v1, p2, v0

    const v2, 0x3f3504f3

    mul-float v1, v1, v2

    const/4 v3, 0x0

    aget v4, p2, v3

    add-float v5, v4, v1

    sub-float/2addr v4, v1

    const/4 v1, 0x1

    aget v6, p2, v1

    const/4 v7, 0x5

    aget v8, p2, v7

    sub-float v9, v6, v8

    mul-float v9, v9, v2

    const/4 v2, 0x2

    aget v10, p2, v2

    const v11, 0x3f5db3d7

    mul-float v10, v10, v11

    const/4 v11, 0x4

    aget v12, p2, v11

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float v13, v13, v12

    add-float/2addr v10, v13

    sub-float v13, v10, v12

    const v14, 0x3f7746ea

    mul-float v6, v6, v14

    const v14, 0x3e8483ee

    mul-float v8, v8, v14

    add-float/2addr v6, v8

    sub-float v8, v6, v9

    add-float v14, v5, v6

    add-float/2addr v14, v10

    aput v14, p1, v3

    add-float v3, v4, v9

    sub-float/2addr v3, v12

    aput v3, p1, v1

    add-float v1, v8, v4

    sub-float/2addr v1, v13

    aput v1, p1, v2

    sub-float v1, v5, v8

    sub-float/2addr v1, v13

    aput v1, p1, v0

    sub-float/2addr v5, v9

    sub-float/2addr v5, v12

    aput v5, p1, v11

    sub-float/2addr v4, v6

    add-float/2addr v4, v10

    aput v4, p1, v7

    return-void
.end method

.method channel_filter12(I[F[[F[[[F)V
    .locals 20

    move-object/from16 v0, p0

    const/4 v1, 0x6

    new-array v2, v1, [F

    new-array v3, v1, [F

    new-array v4, v1, [F

    new-array v5, v1, [F

    new-array v6, v1, [F

    new-array v7, v1, [F

    new-array v8, v1, [F

    new-array v9, v1, [F

    const/4 v10, 0x0

    move/from16 v11, p1

    const/4 v12, 0x0

    :goto_0
    if-ge v12, v11, :cond_3

    const/4 v13, 0x0

    :goto_1
    const/4 v14, 0x1

    if-ge v13, v1, :cond_1

    if-nez v13, :cond_0

    add-int/lit8 v15, v12, 0x6

    aget-object v15, p3, v15

    aget v16, v15, v10

    aget v17, p2, v1

    mul-float v16, v16, v17

    aput v16, v2, v10

    aget v15, v15, v14

    mul-float v15, v15, v17

    aput v15, v3, v10

    goto :goto_2

    :cond_0
    rsub-int/lit8 v15, v13, 0x6

    add-int v16, v13, v12

    aget-object v16, p3, v16

    aget v17, v16, v10

    rsub-int/lit8 v18, v13, 0xc

    add-int v18, v18, v12

    aget-object v18, p3, v18

    aget v19, v18, v10

    add-float v17, v17, v19

    aget v19, p2, v13

    mul-float v17, v17, v19

    aput v17, v2, v15

    aget v16, v16, v14

    aget v17, v18, v14

    add-float v16, v16, v17

    aget v17, p2, v13

    mul-float v16, v16, v17

    aput v16, v3, v15

    :goto_2
    add-int v15, v13, v12

    aget-object v15, p3, v15

    aget v16, v15, v10

    rsub-int/lit8 v17, v13, 0xc

    add-int v17, v17, v12

    aget-object v17, p3, v17

    aget v18, v17, v10

    sub-float v16, v16, v18

    aget v18, p2, v13

    mul-float v16, v16, v18

    aput v16, v5, v13

    aget v15, v15, v14

    aget v14, v17, v14

    sub-float/2addr v15, v14

    aget v14, p2, v13

    mul-float v15, v15, v14

    aput v15, v4, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v6, v2}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_6_unscaled([F[F)V

    invoke-virtual {v0, v7, v3}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_6_unscaled([F[F)V

    invoke-virtual {v0, v8, v4}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_6_unscaled([F[F)V

    invoke-virtual {v0, v9, v5}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_6_unscaled([F[F)V

    const/4 v13, 0x0

    :goto_3
    if-ge v13, v1, :cond_2

    aget-object v15, p4, v12

    aget-object v16, v15, v13

    aget v17, v6, v13

    aget v18, v8, v13

    sub-float v17, v17, v18

    aput v17, v16, v10

    aget v17, v7, v13

    aget v18, v9, v13

    add-float v17, v17, v18

    aput v17, v16, v14

    add-int/lit8 v16, v13, 0x1

    aget-object v17, v15, v16

    aget v18, v6, v16

    aget v19, v8, v16

    add-float v18, v18, v19

    aput v18, v17, v10

    aget v18, v7, v16

    aget v19, v9, v16

    sub-float v18, v18, v19

    aput v18, v17, v14

    rsub-int/lit8 v17, v13, 0xa

    aget-object v17, v15, v17

    aget v18, v6, v16

    aget v19, v8, v16

    sub-float v18, v18, v19

    aput v18, v17, v10

    aget v18, v7, v16

    aget v16, v9, v16

    add-float v18, v18, v16

    aput v18, v17, v14

    rsub-int/lit8 v16, v13, 0xb

    aget-object v15, v15, v16

    aget v16, v6, v13

    aget v17, v8, v13

    add-float v16, v16, v17

    aput v16, v15, v10

    aget v16, v7, v13

    aget v17, v9, v13

    sub-float v16, v16, v17

    aput v16, v15, v14

    add-int/lit8 v13, v13, 0x2

    goto :goto_3

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method channel_filter8(I[F[[F[[[F)V
    .locals 41

    const/4 v0, 0x4

    new-array v1, v0, [F

    new-array v2, v0, [F

    new-array v3, v0, [F

    new-array v4, v0, [F

    new-array v5, v0, [F

    const/4 v6, 0x0

    move/from16 v7, p1

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_4

    const/4 v9, 0x6

    aget v10, p2, v9

    add-int/lit8 v11, v8, 0x6

    aget-object v12, p3, v11

    aget v12, v12, v6

    mul-float v10, v10, v12

    aput v10, v1, v6

    const/4 v10, 0x5

    aget v12, p2, v10

    add-int/lit8 v13, v8, 0x5

    aget-object v14, p3, v13

    aget v15, v14, v6

    add-int/lit8 v16, v8, 0x7

    aget-object v17, p3, v16

    aget v18, v17, v6

    add-float v15, v15, v18

    mul-float v15, v15, v12

    const/16 v18, 0x1

    aput v15, v1, v18

    aget v15, p2, v6

    add-int/lit8 v19, v8, 0x0

    aget-object v20, p3, v19

    aget v21, v20, v6

    add-int/lit8 v22, v8, 0xc

    aget-object v23, p3, v22

    aget v24, v23, v6

    add-float v21, v21, v24

    mul-float v15, v15, v21

    neg-float v15, v15

    aget v21, p2, v0

    add-int/lit8 v24, v8, 0x4

    aget-object v25, p3, v24

    aget v26, v25, v6

    add-int/lit8 v27, v8, 0x8

    aget-object v28, p3, v27

    aget v29, v28, v6

    add-float v26, v26, v29

    mul-float v26, v26, v21

    add-float v15, v15, v26

    const/16 v26, 0x2

    aput v15, v1, v26

    aget v15, p2, v18

    add-int/lit8 v29, v8, 0x1

    aget-object v30, p3, v29

    aget v31, v30, v6

    add-int/lit8 v32, v8, 0xb

    aget-object v33, p3, v32

    aget v34, v33, v6

    add-float v31, v31, v34

    mul-float v15, v15, v31

    neg-float v15, v15

    const/16 v31, 0x3

    aget v34, p2, v31

    add-int/lit8 v35, v8, 0x3

    aget-object v36, p3, v35

    aget v37, v36, v6

    add-int/lit8 v38, v8, 0x9

    aget-object v39, p3, v38

    aget v40, v39, v6

    add-float v37, v37, v40

    mul-float v34, v34, v37

    add-float v15, v15, v34

    aput v15, v1, v31

    aget v15, v17, v18

    aget v14, v14, v18

    sub-float/2addr v15, v14

    mul-float v12, v12, v15

    aput v12, v3, v6

    aget v12, p2, v6

    aget v14, v23, v18

    aget v15, v20, v18

    sub-float/2addr v14, v15

    mul-float v12, v12, v14

    aget v14, v28, v18

    aget v15, v25, v18

    sub-float/2addr v14, v15

    mul-float v21, v21, v14

    add-float v12, v12, v21

    aput v12, v3, v18

    aget v12, p2, v18

    aget v14, v33, v18

    aget v15, v30, v18

    sub-float/2addr v14, v15

    mul-float v12, v12, v14

    aget v14, p2, v31

    aget v15, v39, v18

    aget v17, v36, v18

    sub-float v15, v15, v17

    mul-float v14, v14, v15

    add-float/2addr v12, v14

    aput v12, v3, v26

    aget v12, p2, v26

    add-int/lit8 v14, v8, 0xa

    aget-object v15, p3, v14

    aget v15, v15, v18

    add-int/lit8 v17, v8, 0x2

    aget-object v20, p3, v17

    aget v20, v20, v18

    sub-float v15, v15, v20

    mul-float v12, v12, v15

    aput v12, v3, v31

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v0, :cond_0

    aget v15, v1, v12

    rsub-int/lit8 v20, v12, 0x3

    aget v20, v3, v20

    sub-float v15, v15, v20

    aput v15, v5, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_0
    invoke-static {v5, v5}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_4_unscaled([F[F)V

    aget-object v12, p4, v8

    const/4 v15, 0x7

    aget-object v20, v12, v15

    aget v21, v5, v6

    aput v21, v20, v6

    aget-object v20, v12, v10

    aget v21, v5, v26

    aput v21, v20, v6

    aget-object v20, v12, v31

    aget v21, v5, v31

    aput v21, v20, v6

    aget-object v12, v12, v18

    aget v20, v5, v18

    aput v20, v12, v6

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v0, :cond_1

    aget v20, v1, v12

    rsub-int/lit8 v21, v12, 0x3

    aget v21, v3, v21

    add-float v20, v20, v21

    aput v20, v5, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_1
    invoke-static {v5, v5}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_4_unscaled([F[F)V

    aget-object v12, p4, v8

    aget-object v20, v12, v9

    aget v21, v5, v18

    aput v21, v20, v6

    aget-object v20, v12, v0

    aget v21, v5, v31

    aput v21, v20, v6

    aget-object v20, v12, v26

    aget v21, v5, v26

    aput v21, v20, v6

    aget-object v12, v12, v6

    aget v20, v5, v6

    aput v20, v12, v6

    aget v12, p2, v9

    aget-object v11, p3, v11

    aget v11, v11, v18

    mul-float v12, v12, v11

    aput v12, v4, v6

    aget v11, p2, v10

    aget-object v12, p3, v13

    aget v13, v12, v18

    aget-object v16, p3, v16

    aget v20, v16, v18

    add-float v13, v13, v20

    mul-float v13, v13, v11

    aput v13, v4, v18

    aget v13, p2, v6

    aget-object v19, p3, v19

    aget v20, v19, v18

    aget-object v21, p3, v22

    aget v22, v21, v18

    add-float v20, v20, v22

    mul-float v13, v13, v20

    neg-float v13, v13

    aget v20, p2, v0

    aget-object v22, p3, v24

    aget v23, v22, v18

    aget-object v24, p3, v27

    aget v25, v24, v18

    add-float v23, v23, v25

    mul-float v23, v23, v20

    add-float v13, v13, v23

    aput v13, v4, v26

    aget v13, p2, v18

    aget-object v23, p3, v29

    aget v25, v23, v18

    aget-object v27, p3, v32

    aget v28, v27, v18

    add-float v25, v25, v28

    mul-float v13, v13, v25

    neg-float v13, v13

    aget v25, p2, v31

    aget-object v28, p3, v35

    aget v30, v28, v18

    aget-object v32, p3, v38

    aget v33, v32, v18

    add-float v30, v30, v33

    mul-float v25, v25, v30

    add-float v13, v13, v25

    aput v13, v4, v31

    aget v13, v16, v6

    aget v12, v12, v6

    sub-float/2addr v13, v12

    mul-float v11, v11, v13

    aput v11, v2, v6

    aget v11, p2, v6

    aget v12, v21, v6

    aget v13, v19, v6

    sub-float/2addr v12, v13

    mul-float v11, v11, v12

    aget v12, v24, v6

    aget v13, v22, v6

    sub-float/2addr v12, v13

    mul-float v20, v20, v12

    add-float v11, v11, v20

    aput v11, v2, v18

    aget v11, p2, v18

    aget v12, v27, v6

    aget v13, v23, v6

    sub-float/2addr v12, v13

    mul-float v11, v11, v12

    aget v12, p2, v31

    aget v13, v32, v6

    aget v16, v28, v6

    sub-float v13, v13, v16

    mul-float v12, v12, v13

    add-float/2addr v11, v12

    aput v11, v2, v26

    aget v11, p2, v26

    aget-object v12, p3, v14

    aget v12, v12, v6

    aget-object v13, p3, v17

    aget v13, v13, v6

    sub-float/2addr v12, v13

    mul-float v11, v11, v12

    aput v11, v2, v31

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v0, :cond_2

    aget v12, v4, v11

    rsub-int/lit8 v13, v11, 0x3

    aget v13, v2, v13

    add-float/2addr v12, v13

    aput v12, v5, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_2
    invoke-static {v5, v5}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_4_unscaled([F[F)V

    aget-object v11, p4, v8

    aget-object v12, v11, v15

    aget v13, v5, v6

    aput v13, v12, v18

    aget-object v10, v11, v10

    aget v12, v5, v26

    aput v12, v10, v18

    aget-object v10, v11, v31

    aget v12, v5, v31

    aput v12, v10, v18

    aget-object v10, v11, v18

    aget v11, v5, v18

    aput v11, v10, v18

    const/4 v10, 0x0

    :goto_4
    if-ge v10, v0, :cond_3

    aget v11, v4, v10

    rsub-int/lit8 v12, v10, 0x3

    aget v12, v2, v12

    sub-float/2addr v11, v12

    aput v11, v5, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_3
    invoke-static {v5, v5}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->DCT3_4_unscaled([F[F)V

    aget-object v8, p4, v8

    aget-object v9, v8, v9

    aget v10, v5, v18

    aput v10, v9, v18

    aget-object v9, v8, v0

    aget v10, v5, v31

    aput v10, v9, v18

    aget-object v9, v8, v26

    aget v10, v5, v26

    aput v10, v9, v18

    aget-object v8, v8, v6

    aget v9, v5, v6

    aput v9, v8, v18

    move/from16 v8, v29

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method hybrid_analysis([[[F[[[FZI)V
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x5

    const/4 v2, 0x3

    if-eqz p3, :cond_0

    const/4 v3, 0x5

    goto :goto_0

    :cond_0
    const/4 v3, 0x3

    :goto_0
    if-eqz p3, :cond_1

    iget-object v4, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->resolution34:[I

    goto :goto_1

    :cond_1
    iget-object v4, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->resolution20:[I

    :goto_1
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x2

    const/4 v9, 0x4

    const/4 v10, 0x1

    if-ge v6, v3, :cond_c

    const/4 v11, 0x0

    :goto_3
    const/16 v12, 0xc

    if-ge v11, v12, :cond_2

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    aget-object v12, v12, v11

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->buffer:[[[F

    aget-object v13, v13, v6

    aget-object v13, v13, v11

    aget v14, v13, v5

    aput v14, v12, v5

    aget v13, v13, v10

    aput v13, v12, v10

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_2
    const/4 v11, 0x0

    :goto_4
    iget v13, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    if-ge v11, v13, :cond_3

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    add-int/lit8 v14, v11, 0xc

    aget-object v13, v13, v14

    add-int/lit8 v14, v11, 0x6

    aget-object v14, p1, v14

    aget-object v14, v14, v6

    aget v15, v14, v5

    aput v15, v13, v5

    aget v14, v14, v5

    aput v14, v13, v5

    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_3
    const/4 v11, 0x0

    :goto_5
    if-ge v11, v12, :cond_4

    iget-object v13, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->buffer:[[[F

    aget-object v13, v13, v6

    aget-object v13, v13, v11

    iget-object v14, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    iget v15, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    add-int v16, v15, v11

    aget-object v16, v14, v16

    aget v16, v16, v5

    aput v16, v13, v5

    add-int/2addr v15, v11

    aget-object v14, v14, v15

    aget v14, v14, v10

    aput v14, v13, v10

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_4
    aget v11, v4, v6

    if-eq v11, v8, :cond_9

    if-eq v11, v9, :cond_8

    const/16 v8, 0x8

    if-eq v11, v8, :cond_6

    if-eq v11, v12, :cond_5

    goto :goto_7

    :cond_5
    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->p12_13_34:[F

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->temp:[[[F

    invoke-virtual {v0, v8, v9, v11, v12}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->channel_filter12(I[F[[F[[[F)V

    goto :goto_7

    :cond_6
    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    if-eqz p3, :cond_7

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->p8_13_34:[F

    goto :goto_6

    :cond_7
    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->p8_13_20:[F

    :goto_6
    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->temp:[[[F

    invoke-virtual {v0, v8, v9, v11, v12}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->channel_filter8(I[F[[F[[[F)V

    goto :goto_7

    :cond_8
    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->p4_13_34:[F

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->temp:[[[F

    invoke-static {v8, v9, v11, v12}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->channel_filter4(I[F[[F[[[F)V

    goto :goto_7

    :cond_9
    iget v8, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    sget-object v9, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->p2_13_20:[F

    iget-object v11, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->work:[[F

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->temp:[[[F

    invoke-static {v8, v9, v11, v12}, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->channel_filter2(I[F[[F[[[F)V

    :goto_7
    const/4 v8, 0x0

    :goto_8
    iget v9, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    if-ge v8, v9, :cond_b

    const/4 v9, 0x0

    :goto_9
    aget v11, v4, v6

    if-ge v9, v11, :cond_a

    aget-object v11, p2, v8

    add-int v12, v7, v9

    aget-object v11, v11, v12

    iget-object v12, v0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->temp:[[[F

    aget-object v12, v12, v8

    aget-object v12, v12, v9

    aget v13, v12, v5

    aput v13, v11, v5

    aget v12, v12, v10

    aput v12, v11, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_9

    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    :cond_b
    aget v8, v4, v6

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_2

    :cond_c
    if-nez p3, :cond_d

    move/from16 v3, p4

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v3, :cond_d

    aget-object v6, p2, v4

    aget-object v7, v6, v2

    aget v11, v7, v5

    aget-object v12, v6, v9

    aget v13, v12, v5

    add-float/2addr v11, v13

    aput v11, v7, v5

    aget v11, v7, v10

    aget v13, v12, v10

    add-float/2addr v11, v13

    aput v11, v7, v10

    const/4 v7, 0x0

    aput v7, v12, v5

    aput v7, v12, v10

    aget-object v11, v6, v8

    aget v12, v11, v5

    aget-object v6, v6, v1

    aget v13, v6, v5

    add-float/2addr v12, v13

    aput v12, v11, v5

    aget v12, v11, v10

    aget v13, v6, v10

    add-float/2addr v12, v13

    aput v12, v11, v10

    aput v7, v6, v5

    aput v7, v6, v10

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_d
    return-void
.end method

.method hybrid_synthesis([[[F[[[FZI)V
    .locals 10

    if-eqz p3, :cond_0

    const/4 p4, 0x5

    goto :goto_0

    :cond_0
    const/4 p4, 0x3

    :goto_0
    if-eqz p3, :cond_1

    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->resolution34:[I

    goto :goto_1

    :cond_1
    iget-object p3, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->resolution20:[I

    :goto_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_2
    if-ge v1, p4, :cond_4

    const/4 v3, 0x0

    :goto_3
    iget v4, p0, Lnet/sourceforge/jaad/aac/ps/PSFilterbank;->frame_len:I

    if-ge v3, v4, :cond_3

    aget-object v4, p1, v3

    aget-object v4, v4, v1

    const/4 v5, 0x0

    aput v5, v4, v0

    const/4 v6, 0x1

    aput v5, v4, v6

    const/4 v4, 0x0

    :goto_4
    aget v5, p3, v1

    if-ge v4, v5, :cond_2

    aget-object v5, p1, v3

    aget-object v5, v5, v1

    aget v7, v5, v0

    aget-object v8, p2, v3

    add-int v9, v2, v4

    aget-object v8, v8, v9

    aget v9, v8, v0

    add-float/2addr v7, v9

    aput v7, v5, v0

    aget v7, v5, v6

    aget v8, v8, v6

    add-float/2addr v7, v8

    aput v7, v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    aget v3, p3, v1

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method
