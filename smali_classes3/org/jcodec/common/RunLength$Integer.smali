.class public Lorg/jcodec/common/RunLength$Integer;
.super Lorg/jcodec/common/RunLength;
.source "RunLength.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/common/RunLength;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Integer"
.end annotation


# static fields
.field private static final MIN_VALUE:I = -0x80000000


# instance fields
.field private count:I

.field private lastValue:I

.field private values:Lorg/jcodec/common/IntArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/common/RunLength;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    const/high16 v0, -0x80000000

    iput v0, p0, Lorg/jcodec/common/RunLength$Integer;->lastValue:I

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/common/RunLength$Integer;->values:Lorg/jcodec/common/IntArrayList;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/RunLength$Integer;
    .locals 6

    new-instance v0, Lorg/jcodec/common/RunLength$Integer;

    invoke-direct {v0}, Lorg/jcodec/common/RunLength$Integer;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iget-object v5, v0, Lorg/jcodec/common/RunLength$Integer;->counts:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v5, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v3, v0, Lorg/jcodec/common/RunLength$Integer;->values:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v3, v4}, Lorg/jcodec/common/IntArrayList;->add(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public add(I)V
    .locals 2

    iget v0, p0, Lorg/jcodec/common/RunLength$Integer;->lastValue:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    if-eq v0, p1, :cond_2

    :cond_0
    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/common/RunLength$Integer;->values:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v1, v0}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v0, p0, Lorg/jcodec/common/RunLength$Integer;->counts:Lorg/jcodec/common/IntArrayList;

    iget v1, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    invoke-virtual {v0, v1}, Lorg/jcodec/common/IntArrayList;->add(I)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    :cond_1
    iput p1, p0, Lorg/jcodec/common/RunLength$Integer;->lastValue:I

    :cond_2
    iget p1, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    return-void
.end method

.method protected finish()V
    .locals 3

    iget v0, p0, Lorg/jcodec/common/RunLength$Integer;->lastValue:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    iget-object v2, p0, Lorg/jcodec/common/RunLength$Integer;->values:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v2, v0}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v0, p0, Lorg/jcodec/common/RunLength$Integer;->counts:Lorg/jcodec/common/IntArrayList;

    iget v2, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    invoke-virtual {v0, v2}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iput v1, p0, Lorg/jcodec/common/RunLength$Integer;->lastValue:I

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/RunLength$Integer;->count:I

    :cond_0
    return-void
.end method

.method public flattern()[I
    .locals 8

    invoke-virtual {p0}, Lorg/jcodec/common/RunLength$Integer;->getCounts()[I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, v0

    if-ge v2, v4, :cond_0

    aget v4, v0, v2

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/RunLength$Integer;->getValues()[I

    move-result-object v2

    new-array v3, v3, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    array-length v6, v0

    if-ge v4, v6, :cond_2

    const/4 v6, 0x0

    :goto_2
    aget v7, v0, v4

    if-ge v6, v7, :cond_1

    aget v7, v2, v4

    aput v7, v3, v5

    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-object v3
.end method

.method public getValues()[I
    .locals 1

    invoke-virtual {p0}, Lorg/jcodec/common/RunLength$Integer;->finish()V

    iget-object v0, p0, Lorg/jcodec/common/RunLength$Integer;->values:Lorg/jcodec/common/IntArrayList;

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v0

    return-object v0
.end method

.method protected recSize()I
    .locals 1

    const/4 v0, 0x5

    return v0
.end method

.method public serialize(Ljava/nio/ByteBuffer;)V
    .locals 7

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jcodec/common/RunLength$Integer;->getCounts()[I

    move-result-object v1

    invoke-virtual {p0}, Lorg/jcodec/common/RunLength$Integer;->getValues()[I

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {p1, v3}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    array-length v5, v1

    if-ge v3, v5, :cond_1

    aget v5, v1, v3

    :goto_1
    const/16 v6, 0x100

    if-lt v5, v6, :cond_0

    const/4 v6, -0x1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    aget v6, v2, v3

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v4, v4, 0x1

    add-int/lit16 v5, v5, -0x100

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, -0x1

    int-to-byte v5, v5

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    aget v5, v2, v3

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method
