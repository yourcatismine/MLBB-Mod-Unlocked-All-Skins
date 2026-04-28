.class interface abstract Lnet/sourceforge/jaad/aac/gain/PQFTables;
.super Ljava/lang/Object;
.source "PQFTables.java"


# static fields
.field public static final COEFS_Q0:[[F

.field public static final COEFS_Q1:[[F

.field public static final COEFS_T0:[[F

.field public static final COEFS_T1:[[F

.field public static final PROTO_TABLE:[F


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0x60

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/gain/PQFTables;->PROTO_TABLE:[F

    const/4 v0, 0x4

    new-array v1, v0, [[F

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v2, v0, [F

    fill-array-data v2, :array_2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-array v2, v0, [F

    fill-array-data v2, :array_3

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-array v2, v0, [F

    fill-array-data v2, :array_4

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sput-object v1, Lnet/sourceforge/jaad/aac/gain/PQFTables;->COEFS_Q0:[[F

    new-array v1, v0, [[F

    new-array v2, v0, [F

    fill-array-data v2, :array_5

    aput-object v2, v1, v3

    new-array v2, v0, [F

    fill-array-data v2, :array_6

    aput-object v2, v1, v4

    new-array v2, v0, [F

    fill-array-data v2, :array_7

    aput-object v2, v1, v5

    new-array v2, v0, [F

    fill-array-data v2, :array_8

    aput-object v2, v1, v6

    sput-object v1, Lnet/sourceforge/jaad/aac/gain/PQFTables;->COEFS_Q1:[[F

    new-array v1, v0, [[F

    const/16 v2, 0xc

    new-array v7, v2, [F

    fill-array-data v7, :array_9

    aput-object v7, v1, v3

    new-array v7, v2, [F

    fill-array-data v7, :array_a

    aput-object v7, v1, v4

    new-array v7, v2, [F

    fill-array-data v7, :array_b

    aput-object v7, v1, v5

    new-array v7, v2, [F

    fill-array-data v7, :array_c

    aput-object v7, v1, v6

    sput-object v1, Lnet/sourceforge/jaad/aac/gain/PQFTables;->COEFS_T0:[[F

    new-array v0, v0, [[F

    new-array v1, v2, [F

    fill-array-data v1, :array_d

    aput-object v1, v0, v3

    new-array v1, v2, [F

    fill-array-data v1, :array_e

    aput-object v1, v0, v4

    new-array v1, v2, [F

    fill-array-data v1, :array_f

    aput-object v1, v0, v5

    new-array v1, v2, [F

    fill-array-data v1, :array_10

    aput-object v1, v0, v6

    sput-object v0, Lnet/sourceforge/jaad/aac/gain/PQFTables;->COEFS_T1:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x374ccc49
        0x3790cdd6
        0x374e5c80    # 1.2300094E-5f
        -0x48ca3c92
        -0x478daf40
        -0x46fa26d6
        -0x46a42a01
        -0x466c5355
        -0x465c3d48
        -0x4673d02a
        -0x47056704
        0x39126f63
        0x3a00182b
        0x3a642ea9
        0x3a9c9fa2
        0x3ab1349d
        0x3aa1d35b
        0x3a49ba6d
        -0x47a4e11d
        -0x45690e68
        -0x44e5bd00
        -0x44a0f5e5
        -0x447cd59e
        -0x448213fb
        -0x44c66520
        -0x45a1135e
        0x3af728c2
        0x3ba2d1f0
        0x3bffc6b6
        0x3c1ef874
        0x3c23c671
        0x3c06616a
        0x3b8873e7
        -0x450f4b1e
        -0x43ebe9d7
        -0x437af30c
        -0x434c456d
        -0x43370631
        -0x4346edd9
        -0x43883d75
        -0x451470f0
        0x3c8a7907
        0x3d227f70
        0x3d841209
        0x3db5f701
        0x3de18314
        0x3e00dfe0
        0x3e097200
        0x3e097200
        0x3e00dfe0
        0x3de18314
        0x3db5f701
        0x3d841209
        0x3d227f70
        0x3c8a7907
        -0x451470f0
        -0x43883d75
        -0x4346edd9
        -0x43370631
        -0x434c456d
        -0x437af30c
        -0x43ebe9d7
        -0x450f4b1e
        0x3b8873e7
        0x3c06616a
        0x3c23c671
        0x3c1ef874
        0x3bffc6b6
        0x3ba2d1f0
        0x3af728c2
        -0x45a1135e
        -0x44c66520
        -0x448213fb
        -0x447cd59e
        -0x44a0f5e5
        -0x44e5bd00
        -0x45690e68
        -0x47a4e11d
        0x3a49ba6d
        0x3aa1d35b
        0x3ab1349d
        0x3a9c9fa2
        0x3a642ea9
        0x3a00182b
        0x39126f63
        -0x47056704
        -0x4673d02a
        -0x465c3d48
        -0x466c5355
        -0x46a42a01
        -0x46fa26d6
        -0x478daf40
        -0x48ca3c92
        0x374e5c80    # 1.2300094E-5f
        0x3790cdd6
        0x374ccc49
    .end array-data

    :array_1
    .array-data 4
        0x3fd4db31
        -0x41383a3e
        -0x4004eb41
        -0x4071c62a
    .end array-data

    :array_2
    .array-data 4
        0x3ffb14be
        0x3fd4db31
        0x3f8e39d9
        0x3ec7c5bc
    .end array-data

    :array_3
    .array-data 4
        0x3ffb14be
        0x3fd4db31
        0x3f8e39d9
        0x3ec7c5bc
    .end array-data

    :array_4
    .array-data 4
        0x3fd4db31
        -0x41383a3e
        -0x4004eb41
        -0x4071c62a
    .end array-data

    :array_5
    .array-data 4
        0x3f8e39d9
        -0x4004eb41
        0x3ec7c5c8
        0x3fd4db2d
    .end array-data

    :array_6
    .array-data 4
        0x3ec7c5bc
        -0x4071c62a
        0x3fd4db2d
        -0x4004eb43
    .end array-data

    :array_7
    .array-data 4
        -0x41383a3e
        0x3f8e39dd
        -0x402b24cc
        0x3ffb14c1
    .end array-data

    :array_8
    .array-data 4
        -0x4071c624
        0x3ffb14be
        -0x41383a45
        -0x402b24cf
    .end array-data

    :array_9
    .array-data 4
        0x384ccc49
        0x3aa3c2b8
        0x3ba1d35b
        0x3c399ae0
        0x3c8873e7
        0x3beb8f10
        0x3f097200
        0x3d77c28b
        0x3d06616a
        0x3c7dec05
        0x3bb1349d
        0x3a93acab
    .end array-data

    :array_a
    .array-data 4
        0x3890cdd6
        0x3a8c2fd6
        0x3b49ba6d
        0x3b5eeca2
        -0x440f4b1e
        -0x427586f9
        0x3f00dfe0
        0x3db91227
        0x3d23c671
        0x3c832a62
        0x3b9c9fa2
        0x3a5bd5ff
    .end array-data

    :array_b
    .array-data 4
        0x384e5c80
        0x39fa98fc
        -0x46a4e11d
        -0x4408d73e
        -0x42ebe9d7
        -0x41dd8090
        0x3ee18314
        0x3dc8f9cf
        0x3d1ef874
        0x3c5f0a1b
        0x3b642ea9
        0x3a05d92a
    .end array-data

    :array_c
    .array-data 4
        -0x47ca3c92
        -0x45ed909d
        -0x44690e68
        -0x435d2e10
        -0x427af30c
        -0x417bedf7
        0x3eb5f701
        0x3db3ba93
        0x3cffc6b6
        0x3c1a4300
        0x3b00182b
        0x397250c0    # 2.3109E-4f
    .end array-data

    :array_d
    .array-data 4
        -0x468daf40    # -2.3109E-4f
        -0x44ffe7d5
        -0x43e5bd00
        -0x4300394a
        -0x424c456d
        -0x414a08ff
        0x3e841209
        0x3d850cf4
        0x3ca2d1f0
        0x3b96f198
        0x3a126f63
        0x3835c36e
    .end array-data

    :array_e
    .array-data 4
        -0x45fa26d6
        -0x449bd157
        -0x43a0f5e5
        -0x42e1078c
        -0x42370631
        -0x411e7cec
        0x3e227f70
        0x3d141629
        0x3bf728c2
        0x395b1ee3
        -0x46056704
        -0x47b1a380
    .end array-data

    :array_f
    .array-data 4
        -0x45a42a01
        -0x4463605e
        -0x437cd59e
        -0x42dc398f
        -0x4246edd9
        -0x40ff2020
        0x3d8a7907
        0x3bf0b4e2
        -0x44a1135e
        -0x44b64593
        -0x4573d02a
        -0x476f322a
    .end array-data

    :array_10
    .array-data 4
        -0x456c5355
        -0x444ecb63
        -0x438213fb
        -0x42f99e96
        -0x42883d75
        -0x40f68e00
        -0x441470f0
        -0x43778c19
        -0x43c66520
        -0x445e2ca5
        -0x455c3d48
        -0x47b333b7
    .end array-data
.end method
