.class public Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;
.super Ljava/lang/Object;
.source "NIOBitStream.java"

# interfaces
.implements Lnet/sourceforge/jaad/aac/syntax/IBitStream;


# instance fields
.field private br:Lorg/jcodec/common/io/BitReader;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/BitReader;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    return-void
.end method


# virtual methods
.method public byteAlign()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->align()I

    return-void
.end method

.method public destroy()V
    .locals 1

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->reset()V

    const/4 v0, 0x0

    iput-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    return-void
.end method

.method public getBitsLeft()I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->remaining()I

    move-result v0

    return v0
.end method

.method public getPosition()I
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->position()I

    move-result v0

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
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->curBit()I

    move-result v0

    return v0
.end method

.method public peekBits(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result p1

    return p1
.end method

.method public readBit()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    return v0

    :cond_0
    invoke-static {}, Lnet/sourceforge/jaad/aac/AACException;->endOfStream()Lnet/sourceforge/jaad/aac/AACException;

    move-result-object v0

    throw v0
.end method

.method public readBits(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->remaining()I

    move-result v0

    if-lt v0, p1, :cond_0

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lnet/sourceforge/jaad/aac/AACException;->endOfStream()Lnet/sourceforge/jaad/aac/AACException;

    move-result-object p1

    throw p1
.end method

.method public readBool()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    invoke-virtual {p0}, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->readBit()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public reset()V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "todo"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setData([B)V
    .locals 0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p1

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    return-void
.end method

.method public skipBit()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->skipBits(I)V

    return-void
.end method

.method public skipBits(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/syntax/NIOBitStream;->br:Lorg/jcodec/common/io/BitReader;

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    return-void
.end method
