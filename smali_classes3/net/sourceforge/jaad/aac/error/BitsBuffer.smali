.class public Lnet/sourceforge/jaad/aac/error/BitsBuffer;
.super Ljava/lang/Object;
.source "BitsBuffer.java"


# static fields
.field static final B:[I

.field static final S:[I


# instance fields
.field bufa:I

.field bufb:I

.field len:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x5

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->S:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->B:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x2
        0x4
        0x8
        0x10
    .end array-data

    :array_1
    .array-data 4
        0x55555555
        0x33333333
        0xf0f0f0f
        0xff00ff
        0xffff
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    return-void
.end method

.method static rewindReverse32(II)I
    .locals 5

    sget-object v0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->S:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    shr-int v3, p0, v2

    sget-object v4, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->B:[I

    aget v1, v4, v1

    and-int/2addr v3, v1

    shl-int/2addr p0, v2

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr p0, v1

    or-int/2addr p0, v3

    const/4 v1, 0x1

    aget v2, v0, v1

    shr-int v3, p0, v2

    aget v1, v4, v1

    and-int/2addr v3, v1

    shl-int/2addr p0, v2

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr p0, v1

    or-int/2addr p0, v3

    const/4 v1, 0x2

    aget v2, v0, v1

    shr-int v3, p0, v2

    aget v1, v4, v1

    and-int/2addr v3, v1

    shl-int/2addr p0, v2

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr p0, v1

    or-int/2addr p0, v3

    const/4 v1, 0x3

    aget v2, v0, v1

    shr-int v3, p0, v2

    aget v1, v4, v1

    and-int/2addr v3, v1

    shl-int/2addr p0, v2

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr p0, v1

    or-int/2addr p0, v3

    const/4 v1, 0x4

    aget v0, v0, v1

    shr-int v2, p0, v0

    aget v1, v4, v1

    and-int/2addr v2, v1

    shl-int/2addr p0, v0

    xor-int/lit8 v0, v1, -0x1

    and-int/2addr p0, v0

    or-int/2addr p0, v2

    rsub-int/lit8 p1, p1, 0x20

    shr-int/2addr p0, p1

    return p0
.end method

.method static rewindReverse64(III)[I
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x20

    if-gt p2, v4, :cond_0

    aput v2, v1, v2

    invoke-static {p1, p2}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->rewindReverse32(II)I

    move-result p0

    aput p0, v1, v3

    goto :goto_0

    :cond_0
    sget-object v5, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->S:[I

    aget v6, v5, v2

    shr-int v7, p1, v6

    sget-object v8, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->B:[I

    aget v2, v8, v2

    and-int/2addr v7, v2

    shl-int/2addr p1, v6

    xor-int/lit8 v9, v2, -0x1

    and-int/2addr p1, v9

    or-int/2addr p1, v7

    shr-int v7, p0, v6

    and-int/2addr v7, v2

    shl-int/2addr p0, v6

    xor-int/lit8 v2, v2, -0x1

    and-int/2addr p0, v2

    or-int/2addr p0, v7

    aget v2, v5, v3

    shr-int v6, p1, v2

    aget v7, v8, v3

    and-int/2addr v6, v7

    shl-int/2addr p1, v2

    xor-int/lit8 v9, v7, -0x1

    and-int/2addr p1, v9

    or-int/2addr p1, v6

    shr-int v6, p0, v2

    and-int/2addr v6, v7

    shl-int/2addr p0, v2

    xor-int/lit8 v2, v7, -0x1

    and-int/2addr p0, v2

    or-int/2addr p0, v6

    aget v2, v5, v0

    shr-int v6, p1, v2

    aget v0, v8, v0

    and-int/2addr v6, v0

    shl-int/2addr p1, v2

    xor-int/lit8 v7, v0, -0x1

    and-int/2addr p1, v7

    or-int/2addr p1, v6

    shr-int v6, p0, v2

    and-int/2addr v6, v0

    shl-int/2addr p0, v2

    xor-int/lit8 v0, v0, -0x1

    and-int/2addr p0, v0

    or-int/2addr p0, v6

    const/4 v0, 0x3

    aget v2, v5, v0

    shr-int v6, p1, v2

    aget v0, v8, v0

    and-int/2addr v6, v0

    shl-int/2addr p1, v2

    xor-int/lit8 v7, v0, -0x1

    and-int/2addr p1, v7

    or-int/2addr p1, v6

    shr-int v6, p0, v2

    and-int/2addr v6, v0

    shl-int/2addr p0, v2

    xor-int/lit8 v0, v0, -0x1

    and-int/2addr p0, v0

    or-int/2addr p0, v6

    const/4 v0, 0x4

    aget v2, v5, v0

    shr-int v5, p1, v2

    aget v0, v8, v0

    and-int/2addr v5, v0

    shl-int/2addr p1, v2

    xor-int/lit8 v6, v0, -0x1

    and-int/2addr p1, v6

    or-int/2addr p1, v5

    shr-int v5, p0, v2

    and-int/2addr v5, v0

    shl-int/2addr p0, v2

    xor-int/lit8 v0, v0, -0x1

    and-int/2addr p0, v0

    or-int/2addr p0, v5

    rsub-int/lit8 v0, p2, 0x40

    shr-int/2addr p0, v0

    sub-int/2addr p2, v4

    shl-int p2, p1, p2

    or-int/2addr p0, p2

    aput p0, v1, v3

    shr-int p0, p1, v0

    aput p0, v1, v3

    :goto_0
    return-object v1
.end method


# virtual methods
.method public concatBits(Lnet/sourceforge/jaad/aac/error/BitsBuffer;)V
    .locals 7

    iget v0, p1, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p1, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    iget p1, p1, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/16 v5, 0x20

    if-le v2, v5, :cond_1

    iget p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    iget v5, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    add-int/lit8 v6, v2, -0x20

    shl-int v6, v4, v6

    sub-int/2addr v6, v4

    and-int v4, v5, v6

    add-int/lit8 v5, v2, -0x20

    shl-int/2addr v1, v5

    goto :goto_0

    :cond_1
    iget v5, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    shl-int v6, v4, v2

    sub-int/2addr v6, v4

    and-int v4, v5, v6

    shl-int/2addr p1, v2

    rsub-int/lit8 v5, v2, 0x20

    shr-int v5, v1, v5

    or-int/2addr p1, v5

    shl-int/2addr v1, v2

    move v3, v1

    move v1, p1

    move p1, v4

    const/4 v4, 0x0

    :goto_0
    or-int/2addr p1, v3

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    or-int p1, v4, v1

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    add-int/2addr v2, v0

    iput v2, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    return-void
.end method

.method public flushBits(I)Z
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    sub-int/2addr v0, p1

    iput v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    if-gez v0, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public getBit()I
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->showBits(I)I

    move-result v1

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->flushBits(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v1, -0x1

    :cond_0
    return v1
.end method

.method public getBits(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->showBits(I)I

    move-result v0

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->flushBits(I)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 v0, -0x1

    :cond_0
    return v0
.end method

.method public getLength()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    return v0
.end method

.method public readSegment(ILnet/sourceforge/jaad/aac/syntax/IBitStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    const/16 v0, 0x20

    if-le p1, v0, :cond_0

    sub-int/2addr p1, v0

    invoke-interface {p2, p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    invoke-interface {p2, v0}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    goto :goto_0

    :cond_0
    invoke-interface {p2, p1}, Lnet/sourceforge/jaad/aac/syntax/IBitStream;->readBits(I)I

    move-result p1

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    const/4 p1, 0x0

    iput p1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    :goto_0
    return-void
.end method

.method public rewindReverse()V
    .locals 3

    iget v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    invoke-static {v1, v2, v0}, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->rewindReverse64(III)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    iput v1, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    return-void
.end method

.method public showBits(I)I
    .locals 5

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget v0, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->len:I

    const/4 v1, -0x1

    const/16 v2, 0x20

    if-gt v0, v2, :cond_2

    if-lt v0, p1, :cond_1

    iget v3, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    sub-int/2addr v0, p1

    shr-int v0, v3, v0

    sub-int/2addr v2, p1

    shr-int p1, v1, v2

    and-int/2addr p1, v0

    return p1

    :cond_1
    iget v3, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    sub-int v0, p1, v0

    shl-int v0, v3, v0

    sub-int/2addr v2, p1

    shr-int p1, v1, v2

    and-int/2addr p1, v0

    return p1

    :cond_2
    sub-int v3, v0, p1

    if-ge v3, v2, :cond_3

    iget v3, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    rsub-int/lit8 v4, v0, 0x40

    shr-int/2addr v1, v4

    and-int/2addr v1, v3

    sub-int v3, p1, v0

    add-int/2addr v3, v2

    shl-int/2addr v1, v3

    iget v2, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufa:I

    sub-int/2addr v0, p1

    shr-int p1, v2, v0

    or-int/2addr p1, v1

    return p1

    :cond_3
    iget v3, p0, Lnet/sourceforge/jaad/aac/error/BitsBuffer;->bufb:I

    sub-int/2addr v0, p1

    sub-int/2addr v0, v2

    shr-int v0, v3, v0

    sub-int/2addr v2, p1

    shr-int p1, v1, v2

    and-int/2addr p1, v0

    return p1
.end method
