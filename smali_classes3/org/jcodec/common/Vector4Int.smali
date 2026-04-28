.class public Lorg/jcodec/common/Vector4Int;
.super Ljava/lang/Object;
.source "Vector4Int.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static el8(II)I
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    invoke-static {p0}, Lorg/jcodec/common/Vector4Int;->el8_3(I)I

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lorg/jcodec/common/Vector4Int;->el8_2(I)I

    move-result p0

    return p0

    :cond_1
    invoke-static {p0}, Lorg/jcodec/common/Vector4Int;->el8_1(I)I

    move-result p0

    return p0

    :cond_2
    invoke-static {p0}, Lorg/jcodec/common/Vector4Int;->el8_0(I)I

    move-result p0

    return p0
.end method

.method public static el8_0(I)I
    .locals 0

    shl-int/lit8 p0, p0, 0x18

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method public static el8_1(I)I
    .locals 0

    shl-int/lit8 p0, p0, 0x10

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method public static el8_2(I)I
    .locals 0

    shl-int/lit8 p0, p0, 0x8

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method public static el8_3(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method public static pack8(IIII)I
    .locals 0

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x18

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p2, p3

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, p2

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method public static set8(III)I
    .locals 1

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    invoke-static {p0, p1}, Lorg/jcodec/common/Vector4Int;->set8_3(II)I

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1}, Lorg/jcodec/common/Vector4Int;->set8_2(II)I

    move-result p0

    return p0

    :cond_1
    invoke-static {p0, p1}, Lorg/jcodec/common/Vector4Int;->set8_1(II)I

    move-result p0

    return p0

    :cond_2
    invoke-static {p0, p1}, Lorg/jcodec/common/Vector4Int;->set8_0(II)I

    move-result p0

    return p0
.end method

.method public static set8_0(II)I
    .locals 0

    and-int/lit16 p0, p0, -0x100

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method public static set8_1(II)I
    .locals 1

    const v0, -0xff01

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    return p0
.end method

.method public static set8_2(II)I
    .locals 1

    const v0, -0xff0001

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    return p0
.end method

.method public static set8_3(II)I
    .locals 1

    const v0, -0xff0001

    and-int/2addr p0, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
