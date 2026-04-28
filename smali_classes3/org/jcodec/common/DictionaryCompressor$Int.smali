.class public Lorg/jcodec/common/DictionaryCompressor$Int;
.super Lorg/jcodec/common/DictionaryCompressor;
.source "DictionaryCompressor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/DictionaryCompressor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Int"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/DictionaryCompressor;-><init>()V

    return-void
.end method

.method private getValueStats([I)Lorg/jcodec/common/RunLength$Integer;
    .locals 3

    array-length v0, p1

    invoke-static {p1, v0}, Lorg/jcodec/platform/Platform;->copyOfInt([II)[I

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->sort([I)V

    new-instance v0, Lorg/jcodec/common/RunLength$Integer;

    invoke-direct {v0}, Lorg/jcodec/common/RunLength$Integer;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Lorg/jcodec/common/RunLength$Integer;->add(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public compress([ILjava/nio/ByteBuffer;)V
    .locals 10

    invoke-direct {p0, p1}, Lorg/jcodec/common/DictionaryCompressor$Int;->getValueStats([I)Lorg/jcodec/common/RunLength$Integer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/RunLength$Integer;->getCounts()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/jcodec/common/RunLength$Integer;->getValues()[I

    move-result-object v0

    array-length v2, v1

    invoke-static {v2}, Lorg/jcodec/common/tools/MathUtil;->log2(I)I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    const/4 v3, 0x1

    shl-int v2, v3, v2

    sub-int/2addr v2, v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lorg/jcodec/common/DictionaryCompressor$Int;->buildCodes([II)Lorg/jcodec/common/io/VLC;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLC;->getCodes()[I

    move-result-object v3

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLC;->getCodeSizes()[I

    move-result-object v4

    array-length v5, v3

    invoke-virtual {p2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    array-length v7, v3

    const/16 v8, 0x10

    if-ge v6, v7, :cond_0

    aget v7, v4, v6

    int-to-byte v7, v7

    invoke-virtual {p2, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    aget v7, v3, v6

    ushr-int/2addr v7, v8

    int-to-short v7, v7

    invoke-virtual {p2, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    aget v7, v0, v6

    invoke-virtual {p2, v7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    new-instance v4, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v4, p2}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 p2, 0x0

    :goto_1
    array-length v6, p1

    if-ge p2, v6, :cond_3

    aget v6, p1, p2

    const/4 v7, 0x0

    :goto_2
    array-length v9, v0

    if-ge v7, v9, :cond_2

    aget v9, v0, v7

    if-ne v9, v6, :cond_1

    invoke-virtual {v1, v4, v7}, Lorg/jcodec/common/io/VLC;->writeVLC(Lorg/jcodec/common/io/BitWriter;I)V

    aget v9, v3, v7

    if-ne v9, v2, :cond_1

    invoke-virtual {v4, v7, v8}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v4}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
