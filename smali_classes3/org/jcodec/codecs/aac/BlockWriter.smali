.class public Lorg/jcodec/codecs/aac/BlockWriter;
.super Ljava/lang/Object;
.source "BlockWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public nextBlock(Lorg/jcodec/common/io/BitWriter;Lorg/jcodec/codecs/aac/blocks/Block;)V
    .locals 2

    invoke-virtual {p2}, Lorg/jcodec/codecs/aac/blocks/Block;->getType()Lorg/jcodec/codecs/aac/BlockType;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jcodec/codecs/aac/BlockType;->ordinal()I

    move-result v0

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, Lorg/jcodec/common/io/BitWriter;->writeNBit(II)V

    invoke-virtual {p2}, Lorg/jcodec/codecs/aac/blocks/Block;->getType()Lorg/jcodec/codecs/aac/BlockType;

    sget-object p1, Lorg/jcodec/codecs/aac/BlockType;->TYPE_END:Lorg/jcodec/codecs/aac/BlockType;

    return-void
.end method
