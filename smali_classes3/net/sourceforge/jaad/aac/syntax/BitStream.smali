.class public Lnet/sourceforge/jaad/aac/syntax/BitStream;
.super Ljava/lang/Object;
.source "BitStream.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/IBitStream;


# static fields
.field private static final BYTE_MASK:I = 0xff

.field private static final WORD_BITS:I = 0x20

.field private static final WORD_BYTES:I = 0x4


# instance fields
.field protected bitsCached:I

.field private buffer:[B

.field private cache:I

.field private pos:I

.field protected position:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createBitStream([B)Lnet/sourceforge/jaad/aac/syntax/BitStream;
    .locals 1

    new-instance v0, Lnet/sourceforge/jaad/aac/syntax/BitStream;

    invoke-direct {v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;-><init>()V

    invoke-virtual {v0, p0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->setData([B)V

    return-object v0
.end method


# virtual methods
.method public byteAlign()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    and-int/lit8 v0, v0, 0x7

    if-lez v0, :cond_0

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->skipBits(I)V

    :cond_0
    return-void
.end method

.method public destroy()V
    .locals 1

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->reset()V

    const/4 v0, 0x0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->buffer:[B

    return-void
.end method

.method public getBitsLeft()I
    .locals 2

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->buffer:[B

    if-eqz v0, :cond_0

    array-length v0, v0

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->pos:I

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x8

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getPosition()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    return v0
.end method

.method public maskBits(I)I
    .locals 1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    shl-int p1, v0, p1

    sub-int/2addr p1, v0

    :goto_0
    return p1
.end method

.method public peekBit()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    const/4 v1, 0x1

    if-lez v0, :cond_0

    iget v2, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    sub-int/2addr v0, v1

    shr-int v0, v2, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    move-result v0

    shr-int/lit8 v0, v0, 0x1f

    :goto_0
    and-int/2addr v0, v1

    return v0
.end method

.method public peekBits(I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    if-lt v0, p1, :cond_0

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    sub-int/2addr v0, p1

    shr-int v0, v1, v0

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->maskBits(I)I

    move-result p1

    and-int/2addr p1, v0

    goto :goto_0

    :cond_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->maskBits(I)I

    move-result v0

    and-int/2addr v0, v1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    sub-int/2addr p1, v1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    move-result v1

    rsub-int/lit8 v2, p1, 0x20

    shr-int/2addr v1, v2

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->maskBits(I)I

    move-result v2

    and-int/2addr v1, v2

    shl-int p1, v0, p1

    or-int/2addr p1, v1

    :goto_0
    return p1
.end method

.method public readBit()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    shr-int v0, v1, v0

    and-int/lit8 v0, v0, 0x1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    const/16 v1, 0x1f

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    iget v2, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    shr-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x1

    :goto_0
    return v0
.end method

.method public readBits(I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    if-lt v0, p1, :cond_0

    sub-int/2addr v0, p1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    shr-int v0, v1, v0

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->maskBits(I)I

    move-result v1

    and-int/2addr v0, v1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    add-int/2addr v1, p1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    add-int/2addr v1, p1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->maskBits(I)I

    move-result v0

    and-int/2addr v0, v1

    iget v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    sub-int/2addr p1, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    move-result v1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    rsub-int/lit8 v2, p1, 0x20

    iput v2, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    shr-int/2addr v1, v2

    invoke-virtual {p0, p1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->maskBits(I)I

    move-result v2

    and-int/2addr v1, v2

    shl-int p1, v0, p1

    or-int v0, v1, p1

    :goto_0
    return v0
.end method

.method public readBool()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readBit()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected readCache(Z)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->pos:I

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->buffer:[B

    array-length v2, v1

    add-int/lit8 v2, v2, -0x4

    if-gt v0, v2, :cond_1

    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x3

    aget-byte v1, v1, v3

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v2

    if-nez p1, :cond_0

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->pos:I

    :cond_0
    return v1

    :cond_1
    invoke-static {}, Lnet/sourceforge/jaad/aac/AACException;->endOfStream()Lnet/sourceforge/jaad/aac/AACException;

    move-result-object p1

    throw p1
.end method

.method public final reset()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->pos:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    return-void
.end method

.method public final setData([B)V
    .locals 3

    array-length v0, p1

    add-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x4

    mul-int/lit8 v0, v0, 0x4

    iget-object v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->buffer:[B

    if-eqz v1, :cond_0

    array-length v1, v1

    if-eq v1, v0, :cond_1

    :cond_0
    new-array v0, v0, [B

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->buffer:[B

    :cond_1
    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->buffer:[B

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->reset()V

    return-void
.end method

.method public skipBit()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    move-result v0

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    const/16 v0, 0x1f

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    :goto_0
    return-void
.end method

.method public skipBits(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    add-int/2addr v0, p1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->position:I

    iget v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    if-gt p1, v0, :cond_0

    sub-int/2addr v0, p1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    goto :goto_1

    :cond_0
    sub-int/2addr p1, v0

    :goto_0
    const/16 v0, 0x20

    const/4 v1, 0x0

    if-lt p1, v0, :cond_1

    add-int/lit8 p1, p1, -0x20

    invoke-virtual {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    goto :goto_0

    :cond_1
    if-lez p1, :cond_2

    invoke-virtual {p0, v1}, Lnet/sourceforge/jaad/aac/syntax/BitStream;->readCache(Z)I

    move-result v1

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    sub-int/2addr v0, p1

    iput v0, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    goto :goto_1

    :cond_2
    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->cache:I

    iput v1, p0, Lnet/sourceforge/jaad/aac/syntax/BitStream;->bitsCached:I

    :goto_1
    return-void
.end method
