.class public Lorg/jcodec/containers/mps/index/MTSIndex;
.super Ljava/lang/Object;
.source "MTSIndex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;
    }
.end annotation


# instance fields
.field private programs:[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;


# direct methods
.method public constructor <init>([Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/index/MTSIndex;->programs:[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    return-void
.end method

.method public static createMTSProgram(Lorg/jcodec/containers/mps/index/MPSIndex;I)Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    iget-object v1, p0, Lorg/jcodec/containers/mps/index/MPSIndex;->pesTokens:[J

    iget-object v2, p0, Lorg/jcodec/containers/mps/index/MPSIndex;->pesStreamIds:Lorg/jcodec/common/RunLength$Integer;

    iget-object p0, p0, Lorg/jcodec/containers/mps/index/MPSIndex;->streams:[Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;

    invoke-direct {v0, v1, v2, p0, p1}, Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;-><init>([JLorg/jcodec/common/RunLength$Integer;[Lorg/jcodec/containers/mps/index/MPSIndex$MPSStreamIndex;I)V

    return-object v0
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/index/MTSIndex;
    .locals 4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    new-array v1, v0, [Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    invoke-static {p0, v3}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;->parse(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Lorg/jcodec/containers/mps/index/MTSIndex;

    invoke-direct {p0, v1}, Lorg/jcodec/containers/mps/index/MTSIndex;-><init>([Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;)V

    return-object p0
.end method


# virtual methods
.method public estimateSize()I
    .locals 5

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndex;->programs:[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    array-length v1, v0

    const/16 v2, 0x40

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;->estimateSize()I

    move-result v4

    add-int/lit8 v4, v4, 0x4

    add-int/2addr v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public getPrograms()[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndex;->programs:[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    return-object v0
.end method

.method public serialize()Ljava/nio/ByteBuffer;
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/index/MTSIndex;->estimateSize()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mps/index/MTSIndex;->serializeTo(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object v0
.end method

.method public serializeTo(Ljava/nio/ByteBuffer;)V
    .locals 7

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndex;->programs:[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    array-length v0, v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lorg/jcodec/containers/mps/index/MTSIndex;->programs:[Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v4

    const/4 v5, 0x4

    invoke-static {p1, v5}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    invoke-virtual {v3, p1}, Lorg/jcodec/containers/mps/index/MTSIndex$MTSProgram;->serializeTo(Ljava/nio/ByteBuffer;)V

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v5

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
