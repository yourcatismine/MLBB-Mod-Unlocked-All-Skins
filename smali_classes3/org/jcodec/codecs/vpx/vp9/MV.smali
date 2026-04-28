.class public Lorg/jcodec/codecs/vpx/vp9/MV;
.super Ljava/lang/Object;
.source "MV.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(III)I
    .locals 0

    shl-int/lit8 p2, p2, 0x1c

    and-int/lit16 p1, p1, 0x3fff

    shl-int/lit8 p1, p1, 0xe

    or-int/2addr p1, p2

    and-int/lit16 p0, p0, 0x3fff

    or-int/2addr p0, p1

    return p0
.end method

.method public static ref(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x1c

    and-int/lit8 p0, p0, 0x3

    return p0
.end method

.method public static x(I)I
    .locals 0

    shl-int/lit8 p0, p0, 0x12

    shr-int/lit8 p0, p0, 0x12

    return p0
.end method

.method public static y(I)I
    .locals 0

    shl-int/lit8 p0, p0, 0x4

    shr-int/lit8 p0, p0, 0x12

    return p0
.end method
