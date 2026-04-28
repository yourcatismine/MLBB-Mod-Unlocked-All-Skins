.class public Lorg/jcodec/codecs/common/biari/BitIO;
.super Ljava/lang/Object;
.source "BitIO.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/common/biari/BitIO$StreamOutputBits;,
        Lorg/jcodec/codecs/common/biari/BitIO$StreamInputBits;,
        Lorg/jcodec/codecs/common/biari/BitIO$OutputBits;,
        Lorg/jcodec/codecs/common/biari/BitIO$InputBits;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compressBits([I)[B
    .locals 4

    array-length v0, p0

    shr-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [B

    invoke-static {v0}, Lorg/jcodec/codecs/common/biari/BitIO;->outputFromArray([B)Lorg/jcodec/codecs/common/biari/BitIO$OutputBits;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget v3, p0, v2

    invoke-interface {v1, v3}, Lorg/jcodec/codecs/common/biari/BitIO$OutputBits;->putBit(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public static decompressBits([B)[I
    .locals 4

    array-length v0, p0

    shl-int/lit8 v0, v0, 0x3

    new-array v0, v0, [I

    invoke-static {p0}, Lorg/jcodec/codecs/common/biari/BitIO;->inputFromArray([B)Lorg/jcodec/codecs/common/biari/BitIO$InputBits;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    :try_start_0
    invoke-interface {p0}, Lorg/jcodec/codecs/common/biari/BitIO$InputBits;->getBit()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method public static inputFromArray([B)Lorg/jcodec/codecs/common/biari/BitIO$InputBits;
    .locals 2

    new-instance v0, Lorg/jcodec/codecs/common/biari/BitIO$StreamInputBits;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/common/biari/BitIO$StreamInputBits;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static inputFromStream(Ljava/io/InputStream;)Lorg/jcodec/codecs/common/biari/BitIO$InputBits;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/common/biari/BitIO$StreamInputBits;

    invoke-direct {v0, p0}, Lorg/jcodec/codecs/common/biari/BitIO$StreamInputBits;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static outputFromArray([B)Lorg/jcodec/codecs/common/biari/BitIO$OutputBits;
    .locals 2

    new-instance v0, Lorg/jcodec/codecs/common/biari/BitIO$StreamOutputBits;

    new-instance v1, Lorg/jcodec/codecs/common/biari/BitIO$1;

    invoke-direct {v1, p0}, Lorg/jcodec/codecs/common/biari/BitIO$1;-><init>([B)V

    invoke-direct {v0, v1}, Lorg/jcodec/codecs/common/biari/BitIO$StreamOutputBits;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method

.method public static outputFromStream(Ljava/io/OutputStream;)Lorg/jcodec/codecs/common/biari/BitIO$OutputBits;
    .locals 1

    new-instance v0, Lorg/jcodec/codecs/common/biari/BitIO$StreamOutputBits;

    invoke-direct {v0, p0}, Lorg/jcodec/codecs/common/biari/BitIO$StreamOutputBits;-><init>(Ljava/io/OutputStream;)V

    return-object v0
.end method
