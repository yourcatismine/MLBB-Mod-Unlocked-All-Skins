.class public Lorg/jcodec/codecs/aac/blocks/BlockDSE;
.super Lorg/jcodec/codecs/aac/blocks/Block;
.source "BlockDSE.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/aac/blocks/Block;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Lorg/jcodec/common/io/BitReader;)V
    .locals 4

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v2

    const/16 v3, 0xff

    if-ne v2, v3, :cond_0

    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v3

    add-int/2addr v2, v3

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->align()I

    :cond_1
    mul-int/lit8 v2, v2, 0x8

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    move-result p1

    if-ne p1, v2, :cond_2

    return-void

    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Overread"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
