.class public Lorg/jcodec/common/LongArrayList;
.super Ljava/lang/Object;
.source "LongArrayList.java"


# static fields
.field private static final DEFAULT_GROW_AMOUNT:I = 0x80


# instance fields
.field private growAmount:I

.field private limit:I

.field private start:I

.field private storage:[J


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/common/LongArrayList;->growAmount:I

    new-array p1, p1, [J

    iput-object p1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    return-void
.end method

.method public static createLongArrayList()Lorg/jcodec/common/LongArrayList;
    .locals 2

    new-instance v0, Lorg/jcodec/common/LongArrayList;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lorg/jcodec/common/LongArrayList;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public add(J)V
    .locals 5

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iget-object v1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    if-le v0, v2, :cond_0

    array-length v0, v1

    iget v2, p0, Lorg/jcodec/common/LongArrayList;->growAmount:I

    add-int/2addr v0, v2

    iget v2, p0, Lorg/jcodec/common/LongArrayList;->start:I

    sub-int/2addr v0, v2

    new-array v0, v0, [J

    array-length v3, v1

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    invoke-static {v1, v2, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->start:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iput v4, p0, Lorg/jcodec/common/LongArrayList;->start:I

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    aput-wide p1, v0, v1

    return-void
.end method

.method public addAll([J)V
    .locals 5

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    array-length v1, p1

    add-int/2addr v1, v0

    iget-object v2, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    array-length v3, v2

    const/4 v4, 0x0

    if-lt v1, v3, :cond_0

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->growAmount:I

    add-int/2addr v1, v0

    array-length v3, p1

    add-int/2addr v1, v3

    iget v3, p0, Lorg/jcodec/common/LongArrayList;->start:I

    sub-int/2addr v1, v3

    new-array v1, v1, [J

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    array-length v2, p1

    invoke-static {p1, v4, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iput v0, p0, Lorg/jcodec/common/LongArrayList;->start:I

    return-void
.end method

.method public contains(J)Z
    .locals 4

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->start:I

    :goto_0
    iget v1, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    aget-wide v2, v1, v0

    cmp-long v1, v2, p1

    if-nez v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public fill(III)V
    .locals 5

    iget-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    array-length v1, v0

    if-le p2, v1, :cond_0

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->growAmount:I

    add-int/2addr v1, p2

    iget v2, p0, Lorg/jcodec/common/LongArrayList;->start:I

    sub-int/2addr v1, v2

    new-array v1, v1, [J

    array-length v3, v0

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    int-to-long v1, p3

    invoke-static {v0, p1, p2, v1, v2}, Ljava/util/Arrays;->fill([JIIJ)V

    iget p1, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    return-void
.end method

.method public get(I)J
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->start:I

    add-int/2addr p1, v1

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public pop()J
    .locals 3

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->start:I

    if-le v0, v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    add-int/lit8 v2, v0, -0x1

    iput v2, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    aget-wide v0, v1, v0

    return-wide v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public push(J)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lorg/jcodec/common/LongArrayList;->add(J)V

    return-void
.end method

.method public set(II)V
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->start:I

    add-int/2addr p1, v1

    int-to-long v1, p2

    aput-wide v1, v0, p1

    return-void
.end method

.method public shift()J
    .locals 3

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->start:I

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/jcodec/common/LongArrayList;->start:I

    aget-wide v0, v1, v0

    return-wide v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public size()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->start:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public toArray()[J
    .locals 5

    iget v0, p0, Lorg/jcodec/common/LongArrayList;->limit:I

    iget v1, p0, Lorg/jcodec/common/LongArrayList;->start:I

    sub-int v2, v0, v1

    new-array v2, v2, [J

    iget-object v3, p0, Lorg/jcodec/common/LongArrayList;->storage:[J

    const/4 v4, 0x0

    sub-int/2addr v0, v1

    invoke-static {v3, v1, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
