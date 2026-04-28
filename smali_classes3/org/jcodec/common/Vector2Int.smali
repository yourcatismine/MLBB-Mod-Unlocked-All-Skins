.class public Lorg/jcodec/common/Vector2Int;
.super Ljava/lang/Object;
.source "Vector2Int.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static el16(II)I
    .locals 0

    if-eqz p1, :cond_0

    invoke-static {p0}, Lorg/jcodec/common/Vector2Int;->el16_1(I)I

    move-result p0

    return p0

    :cond_0
    invoke-static {p0}, Lorg/jcodec/common/Vector2Int;->el16_0(I)I

    move-result p0

    return p0
.end method

.method public static el16_0(I)I
    .locals 0

    shl-int/lit8 p0, p0, 0x10

    shr-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public static el16_1(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public static pack16(II)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    shl-int/lit8 p1, p1, 0x10

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static set16(III)I
    .locals 0

    if-eqz p2, :cond_0

    invoke-static {p0, p1}, Lorg/jcodec/common/Vector2Int;->set16_1(II)I

    move-result p0

    return p0

    :cond_0
    invoke-static {p0, p1}, Lorg/jcodec/common/Vector2Int;->set16_0(II)I

    move-result p0

    return p0
.end method

.method public static set16_0(II)I
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    const v0, 0xffff

    and-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static set16_1(II)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    and-int/2addr p1, v0

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    return p0
.end method
