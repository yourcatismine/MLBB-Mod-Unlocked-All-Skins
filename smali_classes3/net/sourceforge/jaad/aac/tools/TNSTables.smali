.class interface abstract Lnet/sourceforge/jaad/aac/tools/TNSTables;
.super Ljava/lang/Object;
.source "TNSTables.java"


# static fields
.field public static final TNS_COEF_0_3:[F

.field public static final TNS_COEF_0_4:[F

.field public static final TNS_COEF_1_3:[F

.field public static final TNS_COEF_1_4:[F

.field public static final TNS_TABLES:[[F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x4

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/tools/TNSTables;->TNS_COEF_1_3:[F

    const/16 v2, 0x8

    new-array v3, v2, [F

    fill-array-data v3, :array_1

    sput-object v3, Lnet/sourceforge/jaad/aac/tools/TNSTables;->TNS_COEF_0_3:[F

    new-array v2, v2, [F

    fill-array-data v2, :array_2

    sput-object v2, Lnet/sourceforge/jaad/aac/tools/TNSTables;->TNS_COEF_1_4:[F

    const/16 v4, 0x10

    new-array v4, v4, [F

    fill-array-data v4, :array_3

    sput-object v4, Lnet/sourceforge/jaad/aac/tools/TNSTables;->TNS_COEF_0_4:[F

    new-array v0, v0, [[F

    const/4 v5, 0x0

    aput-object v3, v0, v5

    const/4 v3, 0x1

    aput-object v4, v0, v3

    const/4 v3, 0x2

    aput-object v1, v0, v3

    const/4 v1, 0x3

    aput-object v2, v0, v1

    sput-object v0, Lnet/sourceforge/jaad/aac/tools/TNSTables;->TNS_TABLES:[[F

    return-void

    :array_0
    .array-data 4
        0x0
        -0x4121d9fe
        0x3f248dba
        0x3eaf1d44
    .end array-data

    :array_1
    .array-data 4
        0x0
        -0x4121d9fe
        -0x40b7d9e4
        -0x40866b20
        0x3f7c1c5c
        0x3f5db3d7
        0x3f248dba
        0x3eaf1d44
    .end array-data

    :array_2
    .array-data 4
        0x0
        -0x41ab1932    # -0.2079117f
        -0x412fc037
        -0x40e986e8
        0x3f2c7751
        0x3f06c442
        0x3eb8f4ab
        0x3e3c28d5
    .end array-data

    :array_3
    .array-data 4
        0x0
        -0x41ab1932    # -0.2079117f
        -0x412fc037
        -0x40e986e8
        -0x40c1c143
        -0x40a24c29
        -0x408c878f
        -0x40816703
        0x3f7ee86f
        0x3f763a34
        0x3f65296c
        0x3f4c4adb
        0x3f2c7751
        0x3f06c442
        0x3eb8f4ab
        0x3e3c28d5
    .end array-data
.end method
