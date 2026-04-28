.class interface abstract Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;
.super Ljava/lang/Object;
.source "ScaleFactorBands.java"


# static fields
.field public static final SWB_LONG_WINDOW_COUNT:[I

.field public static final SWB_OFFSET_1024_16:[I

.field public static final SWB_OFFSET_1024_24:[I

.field public static final SWB_OFFSET_1024_32:[I

.field public static final SWB_OFFSET_1024_48:[I

.field public static final SWB_OFFSET_1024_64:[I

.field public static final SWB_OFFSET_1024_8:[I

.field public static final SWB_OFFSET_1024_96:[I

.field public static final SWB_OFFSET_128_16:[I

.field public static final SWB_OFFSET_128_24:[I

.field public static final SWB_OFFSET_128_48:[I

.field public static final SWB_OFFSET_128_64:[I

.field public static final SWB_OFFSET_128_8:[I

.field public static final SWB_OFFSET_128_96:[I

.field public static final SWB_OFFSET_LONG_WINDOW:[[I

.field public static final SWB_OFFSET_SHORT_WINDOW:[[I

.field public static final SWB_SHORT_WINDOW_COUNT:[I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_LONG_WINDOW_COUNT:[I

    const/16 v1, 0x2b

    new-array v1, v1, [I

    fill-array-data v1, :array_1

    sput-object v1, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_96:[I

    const/16 v2, 0x31

    new-array v3, v2, [I

    fill-array-data v3, :array_2

    sput-object v3, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_64:[I

    const/16 v4, 0x33

    new-array v4, v4, [I

    fill-array-data v4, :array_3

    sput-object v4, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_48:[I

    const/16 v5, 0x35

    new-array v5, v5, [I

    fill-array-data v5, :array_4

    sput-object v5, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_32:[I

    new-array v2, v2, [I

    fill-array-data v2, :array_5

    sput-object v2, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_24:[I

    const/16 v6, 0x2d

    new-array v6, v6, [I

    fill-array-data v6, :array_6

    sput-object v6, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_16:[I

    const/16 v7, 0x2a

    new-array v7, v7, [I

    fill-array-data v7, :array_7

    sput-object v7, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_1024_8:[I

    new-array v8, v0, [[I

    const/4 v9, 0x0

    aput-object v1, v8, v9

    const/4 v10, 0x1

    aput-object v1, v8, v10

    const/4 v1, 0x2

    aput-object v3, v8, v1

    const/4 v3, 0x3

    aput-object v4, v8, v3

    const/4 v11, 0x4

    aput-object v4, v8, v11

    const/4 v4, 0x5

    aput-object v5, v8, v4

    const/4 v5, 0x6

    aput-object v2, v8, v5

    const/4 v12, 0x7

    aput-object v2, v8, v12

    const/16 v2, 0x8

    aput-object v6, v8, v2

    const/16 v13, 0x9

    aput-object v6, v8, v13

    const/16 v14, 0xa

    aput-object v6, v8, v14

    const/16 v6, 0xb

    aput-object v7, v8, v6

    sput-object v8, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_LONG_WINDOW:[[I

    new-array v7, v0, [I

    fill-array-data v7, :array_8

    sput-object v7, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_SHORT_WINDOW_COUNT:[I

    const/16 v7, 0xe

    new-array v8, v7, [I

    fill-array-data v8, :array_9

    sput-object v8, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_128_96:[I

    new-array v7, v7, [I

    fill-array-data v7, :array_a

    sput-object v7, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_128_64:[I

    const/16 v15, 0x10

    new-array v15, v15, [I

    fill-array-data v15, :array_b

    sput-object v15, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_128_48:[I

    const/16 v6, 0x11

    new-array v14, v6, [I

    fill-array-data v14, :array_c

    sput-object v14, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_128_24:[I

    new-array v13, v6, [I

    fill-array-data v13, :array_d

    sput-object v13, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_128_16:[I

    new-array v6, v6, [I

    fill-array-data v6, :array_e

    sput-object v6, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_128_8:[I

    new-array v0, v0, [[I

    aput-object v8, v0, v9

    aput-object v8, v0, v10

    aput-object v7, v0, v1

    aput-object v15, v0, v3

    aput-object v15, v0, v11

    aput-object v15, v0, v4

    aput-object v14, v0, v5

    aput-object v14, v0, v12

    aput-object v13, v0, v2

    const/16 v1, 0x9

    aput-object v13, v0, v1

    const/16 v1, 0xa

    aput-object v13, v0, v1

    const/16 v1, 0xb

    aput-object v6, v0, v1

    sput-object v0, Lnet/sourceforge/jaad/aac/syntax/ScaleFactorBands;->SWB_OFFSET_SHORT_WINDOW:[[I

    return-void

    :array_0
    .array-data 4
        0x29
        0x29
        0x2f
        0x31
        0x31
        0x33
        0x2f
        0x2f
        0x2b
        0x2b
        0x2b
        0x28
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x20
        0x24
        0x28
        0x2c
        0x30
        0x34
        0x38
        0x40
        0x48
        0x50
        0x58
        0x60
        0x6c
        0x78
        0x84
        0x90
        0x9c
        0xac
        0xbc
        0xd4
        0xf0
        0x114
        0x140
        0x180
        0x1c0
        0x200
        0x240
        0x280
        0x2c0
        0x300
        0x340
        0x380
        0x3c0
        0x400
        -0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x20
        0x24
        0x28
        0x2c
        0x30
        0x34
        0x38
        0x40
        0x48
        0x50
        0x58
        0x64
        0x70
        0x7c
        0x8c
        0x9c
        0xac
        0xc0
        0xd8
        0xf0
        0x10c
        0x130
        0x158
        0x180
        0x1a8
        0x1d0
        0x1f8
        0x220
        0x248
        0x270
        0x298
        0x2c0
        0x2e8
        0x310
        0x338
        0x360
        0x388
        0x3b0
        0x3d8
        0x400
        -0x1
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x20
        0x24
        0x28
        0x30
        0x38
        0x40
        0x48
        0x50
        0x58
        0x60
        0x6c
        0x78
        0x84
        0x90
        0xa0
        0xb0
        0xc4
        0xd8
        0xf0
        0x108
        0x124
        0x140
        0x160
        0x180
        0x1a0
        0x1c0
        0x1e0
        0x200
        0x220
        0x240
        0x260
        0x280
        0x2a0
        0x2c0
        0x2e0
        0x300
        0x320
        0x340
        0x360
        0x380
        0x3a0
        0x400
        -0x1
    .end array-data

    :array_4
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x20
        0x24
        0x28
        0x30
        0x38
        0x40
        0x48
        0x50
        0x58
        0x60
        0x6c
        0x78
        0x84
        0x90
        0xa0
        0xb0
        0xc4
        0xd8
        0xf0
        0x108
        0x124
        0x140
        0x160
        0x180
        0x1a0
        0x1c0
        0x1e0
        0x200
        0x220
        0x240
        0x260
        0x280
        0x2a0
        0x2c0
        0x2e0
        0x300
        0x320
        0x340
        0x360
        0x380
        0x3a0
        0x3c0
        0x3e0
        0x400
        -0x1
    .end array-data

    :array_5
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x20
        0x24
        0x28
        0x2c
        0x34
        0x3c
        0x44
        0x4c
        0x54
        0x5c
        0x64
        0x6c
        0x74
        0x7c
        0x88
        0x94
        0xa0
        0xac
        0xbc
        0xcc
        0xdc
        0xf0
        0x104
        0x11c
        0x134
        0x150
        0x16c
        0x18c
        0x1b0
        0x1d4
        0x1fc
        0x228
        0x258
        0x28c
        0x2c0
        0x300
        0x340
        0x380
        0x3c0
        0x400
        -0x1
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x8
        0x10
        0x18
        0x20
        0x28
        0x30
        0x38
        0x40
        0x48
        0x50
        0x58
        0x64
        0x70
        0x7c
        0x88
        0x94
        0xa0
        0xac
        0xb8
        0xc4
        0xd4
        0xe4
        0xf4
        0x104
        0x118
        0x12c
        0x140
        0x158
        0x170
        0x18c
        0x1a8
        0x1c8
        0x1ec
        0x214
        0x23c
        0x268
        0x298
        0x2cc
        0x304
        0x340
        0x380
        0x3c0
        0x400
        -0x1
    .end array-data

    :array_7
    .array-data 4
        0x0
        0xc
        0x18
        0x24
        0x30
        0x3c
        0x48
        0x54
        0x60
        0x6c
        0x78
        0x84
        0x90
        0x9c
        0xac
        0xbc
        0xcc
        0xdc
        0xec
        0xfc
        0x10c
        0x120
        0x134
        0x148
        0x15c
        0x174
        0x18c
        0x1a4
        0x1c0
        0x1dc
        0x1fc
        0x220
        0x244
        0x26c
        0x298
        0x2c8
        0x2fc
        0x334
        0x370
        0x3b0
        0x400
        -0x1
    .end array-data

    :array_8
    .array-data 4
        0xc
        0xc
        0xc
        0xe
        0xe
        0xe
        0xf
        0xf
        0xf
        0xf
        0xf
        0xf
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x20
        0x28
        0x30
        0x40
        0x5c
        0x80
        -0x1
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x20
        0x28
        0x30
        0x40
        0x5c
        0x80
        -0x1
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x1c
        0x24
        0x2c
        0x38
        0x44
        0x50
        0x60
        0x70
        0x80
        -0x1
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x24
        0x2c
        0x34
        0x40
        0x4c
        0x5c
        0x6c
        0x80
        -0x1
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x20
        0x28
        0x30
        0x3c
        0x48
        0x58
        0x6c
        0x80
        -0x1
    .end array-data

    :array_e
    .array-data 4
        0x0
        0x4
        0x8
        0xc
        0x10
        0x14
        0x18
        0x1c
        0x24
        0x2c
        0x34
        0x3c
        0x48
        0x58
        0x6c
        0x80
        -0x1
    .end array-data
.end method
