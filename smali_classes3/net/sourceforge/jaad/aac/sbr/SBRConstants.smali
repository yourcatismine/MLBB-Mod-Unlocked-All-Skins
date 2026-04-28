.class interface abstract Lnet/sourceforge/jaad/aac/sbr/SBRConstants;
.super Ljava/lang/Object;
.source "SBRConstants.java"


# static fields
.field public static final EXTENSION_ID_PS:I = 0x2

.field public static final EXT_SBR_DATA:I = 0xd

.field public static final EXT_SBR_DATA_CRC:I = 0xe

.field public static final FIXFIX:I = 0x0

.field public static final FIXVAR:I = 0x1

.field public static final HI_RES:I = 0x1

.field public static final LO_RES:I = 0x0

.field public static final MAX_L_E:I = 0x5

.field public static final MAX_M:I = 0x31

.field public static final MAX_NTSR:I = 0x20

.field public static final MAX_NTSRHFG:I = 0x28

.field public static final NOISE_FLOOR_OFFSET:I = 0x6

.field public static final NO_TIME_SLOTS:I = 0x10

.field public static final NO_TIME_SLOTS_960:I = 0xf

.field public static final OFFSET:[[I

.field public static final RATE:I = 0x2

.field public static final T_HFADJ:I = 0x2

.field public static final T_HFGEN:I = 0x8

.field public static final VARFIX:I = 0x2

.field public static final VARVAR:I = 0x3

.field public static final offsetIndexTable:[I

.field public static final startMinTable:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/sbr/SBRConstants;->startMinTable:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/SBRConstants;->offsetIndexTable:[I

    const/4 v0, 0x7

    new-array v0, v0, [[I

    const/16 v1, 0x10

    new-array v2, v1, [I

    fill-array-data v2, :array_2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_3

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_4

    const/4 v3, 0x2

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_5

    const/4 v3, 0x3

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_6

    const/4 v3, 0x4

    aput-object v2, v0, v3

    new-array v2, v1, [I

    fill-array-data v2, :array_7

    const/4 v3, 0x5

    aput-object v2, v0, v3

    new-array v1, v1, [I

    fill-array-data v1, :array_8

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sput-object v0, Lnet/sourceforge/jaad/aac/sbr/SBRConstants;->OFFSET:[[I

    return-void

    :array_0
    .array-data 4
        0x7
        0x7
        0xa
        0xb
        0xc
        0x10
        0x10
        0x11
        0x18
        0x20
        0x23
        0x30
    .end array-data

    :array_1
    .array-data 4
        0x5
        0x5
        0x4
        0x4
        0x4
        0x3
        0x2
        0x1
        0x0
        0x6
        0x6
        0x6
    .end array-data

    :array_2
    .array-data 4
        -0x8
        -0x7
        -0x6
        -0x5
        -0x4
        -0x3
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
    .end array-data

    :array_3
    .array-data 4
        -0x5
        -0x4
        -0x3
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x9
        0xb
        0xd
    .end array-data

    :array_4
    .array-data 4
        -0x5
        -0x3
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x9
        0xb
        0xd
        0x10
    .end array-data

    :array_5
    .array-data 4
        -0x6
        -0x4
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x9
        0xb
        0xd
        0x10
    .end array-data

    :array_6
    .array-data 4
        -0x4
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x9
        0xb
        0xd
        0x10
        0x14
    .end array-data

    :array_7
    .array-data 4
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x9
        0xb
        0xd
        0x10
        0x14
        0x18
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x9
        0xb
        0xd
        0x10
        0x14
        0x18
        0x1c
        0x21
    .end array-data
.end method
