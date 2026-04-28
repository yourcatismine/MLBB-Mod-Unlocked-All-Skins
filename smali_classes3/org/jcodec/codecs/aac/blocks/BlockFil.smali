.class public Lorg/jcodec/codecs/aac/blocks/BlockFil;
.super Lorg/jcodec/codecs/aac/blocks/Block;
.source "BlockFil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/aac/blocks/Block;-><init>()V

    return-void
.end method


# virtual methods
.method public parse(Lorg/jcodec/common/io/BitReader;)V
    .locals 3

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    const/16 v1, 0xf

    const/16 v2, 0x8

    if-ne v0, v1, :cond_0

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v0, v1

    :cond_0
    if-lez v0, :cond_2

    mul-int/lit8 v0, v0, 0x8

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    move-result p1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Overread"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    return-void
.end method
