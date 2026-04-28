.class public Lorg/jcodec/codecs/common/biari/Packed4BitList;
.super Ljava/lang/Object;
.source "Packed4BitList.java"


# static fields
.field private static CLEAR_MASK:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lorg/jcodec/codecs/common/biari/Packed4BitList;->CLEAR_MASK:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xffffff0
        -0x10
        -0x10
        -0x10
        -0x10
        -0x10
        -0x10
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static _3(III)I
    .locals 7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v6}, Lorg/jcodec/codecs/common/biari/Packed4BitList;->_7(IIIIIII)I

    move-result p0

    return p0
.end method

.method public static _7(IIIIIII)I
    .locals 1

    and-int/lit8 p0, p0, 0xf

    shl-int/lit8 p0, p0, 0x18

    const/high16 v0, 0x70000000

    or-int/2addr p0, v0

    and-int/lit8 p1, p1, 0xf

    shl-int/lit8 p1, p1, 0x14

    or-int/2addr p0, p1

    and-int/lit8 p1, p2, 0xf

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    and-int/lit8 p1, p3, 0xf

    shl-int/lit8 p1, p1, 0xc

    or-int/2addr p0, p1

    and-int/lit8 p1, p4, 0xf

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    and-int/lit8 p1, p5, 0xf

    shl-int/lit8 p1, p1, 0x4

    or-int/2addr p0, p1

    and-int/lit8 p1, p6, 0xf

    or-int/2addr p0, p1

    return p0
.end method

.method public static get(II)I
    .locals 1

    const/4 v0, 0x6

    if-le p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    shl-int/lit8 p1, p1, 0x2

    shr-int/2addr p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static set(III)I
    .locals 2

    shr-int/lit8 v0, p0, 0x1c

    and-int/lit8 v0, v0, 0xf

    add-int/lit8 v1, p2, 0x1

    if-le v1, v0, :cond_0

    move v0, v1

    :cond_0
    sget-object v1, Lorg/jcodec/codecs/common/biari/Packed4BitList;->CLEAR_MASK:[I

    aget v1, v1, p2

    and-int/2addr p0, v1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p2, p2, 0x2

    shl-int/2addr p1, p2

    or-int/2addr p0, p1

    shl-int/lit8 p1, v0, 0x1c

    or-int/2addr p0, p1

    return p0
.end method
