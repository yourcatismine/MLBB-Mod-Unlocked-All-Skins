.class interface abstract Lnet/sourceforge/jaad/aac/gain/GCConstants;
.super Ljava/lang/Object;
.source "GCConstants.java"


# static fields
.field public static final BANDS:I = 0x4

.field public static final ID_GAIN:I = 0x10

.field public static final LN_GAIN:[I

.field public static final MAX_CHANNELS:I = 0x5

.field public static final NPEPARTS:I = 0x40

.field public static final NPQFTAPS:I = 0x60


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lnet/sourceforge/jaad/aac/gain/GCConstants;->LN_GAIN:[I

    return-void

    :array_0
    .array-data 4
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
        0x8
        0x9
        0xa
        0xb
    .end array-data
.end method
