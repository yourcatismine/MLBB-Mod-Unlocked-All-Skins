.class public Lorg/jcodec/common/DictionaryCompressor$Long;
.super Lorg/jcodec/common/DictionaryCompressor;
.source "DictionaryCompressor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/DictionaryCompressor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Long"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/DictionaryCompressor;-><init>()V

    return-void
.end method

.method private getValueStats([J)Lorg/jcodec/common/RunLength$Long;
    .locals 4

    array-length v0, p1

    invoke-static {p1, v0}, Lorg/jcodec/platform/Platform;->copyOfLong([JI)[J

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->sort([J)V

    new-instance v0, Lorg/jcodec/common/RunLength$Long;

    invoke-direct {v0}, Lorg/jcodec/common/RunLength$Long;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    aget-wide v2, p1, v1

    invoke-virtual {v0, v2, v3}, Lorg/jcodec/common/RunLength$Long;->add(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public compress([JLjava/nio/ByteBuffer;)V
    .locals 12

    invoke-direct {p0, p1}, Lorg/jcodec/common/DictionaryCompressor$Long;->getValueStats([J)Lorg/jcodec/common/RunLength$Long;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/common/RunLength$Long;->getCounts()[I

    move-result-object v1

    invoke-virtual {v0}, Lorg/jcodec/common/RunLength$Long;->getValues()[J

    move-result-object v0

    array-length v2, p1

    div-int/lit8 v2, v2, 0xa

    invoke-virtual {p0, v1, v2}, Lorg/jcodec/common/DictionaryCompressor$Long;->buildCodes([II)Lorg/jcodec/common/io/VLC;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLC;->getCodes()[I

    move-result-object v2

    invoke-virtual {v1}, Lorg/jcodec/common/io/VLC;->getCodeSizes()[I

    move-result-object v3

    array-length v4, v2

    invoke-virtual {p2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    array-length v6, v2

    const/16 v7, 0x10

    if-ge v5, v6, :cond_0

    aget v6, v3, v5

    int-to-byte v6, v6

    invoke-virtual {p2, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    aget v6, v2, v5

    ushr-int/2addr v6, v7

    int-to-short v6, v6

    invoke-virtual {p2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    aget-wide v6, v0, v5

    invoke-virtual {p2, v6, v7}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    new-instance v3, Lorg/jcodec/common/io/BitWriter;

    invoke-direct {v3, p2}, Lorg/jcodec/common/io/BitWriter;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 p2, 0x0

    :goto_1
    array-length v5, p1

    if-ge p2, v5, :cond_3

    aget-wide v5, p1, p2

    const/4 v8, 0x0

    :goto_2
    array-length v9, v0

    if-ge v8, v9, :cond_2

    aget-wide v9, v0, v8

    cmp-long v11, v9, v5

    if-nez v11, :cond_1

    invoke-virtual {v1, v3, v8}, Lorg/jcodec/common/io/VLC;->writeVLC(Lorg/jcodec/common/io/BitWriter;I)V

    aget v9, v2, v8

    const/16 v10, 0xf

    if-ne v9, v10, :cond_1

    invoke-virtual {v3, v7, v8}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Lorg/jcodec/common/io/BitWriter;->flush()V

    return-void
.end method
