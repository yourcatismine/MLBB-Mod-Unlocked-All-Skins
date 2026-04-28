.class public interface abstract Lnet/sourceforge/jaad/aac/syntax/IBitStream;
.super Ljava/lang/Object;
.source "IBitStream.java"


# virtual methods
.method public abstract byteAlign()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract destroy()V
.end method

.method public abstract getBitsLeft()I
.end method

.method public abstract getPosition()I
.end method

.method public abstract maskBits(I)I
.end method

.method public abstract peekBit()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract peekBits(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract readBit()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract readBits(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract readBool()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract reset()V
.end method

.method public abstract setData([B)V
.end method

.method public abstract skipBit()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method

.method public abstract skipBits(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/sourceforge/jaad/aac/AACException;
        }
    .end annotation
.end method
