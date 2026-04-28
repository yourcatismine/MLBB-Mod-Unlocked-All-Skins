.class public Lorg/jcodec/common/IntIntHistogram;
.super Lorg/jcodec/common/IntIntMap;
.source "IntIntHistogram.java"


# instance fields
.field private maxBin:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/common/IntIntMap;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/common/IntIntHistogram;->maxBin:I

    return-void
.end method


# virtual methods
.method public increment(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lorg/jcodec/common/IntIntHistogram;->get(I)I

    move-result v0

    const/high16 v1, -0x80000000

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    add-int/2addr v2, v0

    :goto_0
    invoke-virtual {p0, p1, v2}, Lorg/jcodec/common/IntIntHistogram;->put(II)V

    iget v0, p0, Lorg/jcodec/common/IntIntHistogram;->maxBin:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iput p1, p0, Lorg/jcodec/common/IntIntHistogram;->maxBin:I

    :cond_1
    iget v0, p0, Lorg/jcodec/common/IntIntHistogram;->maxBin:I

    invoke-virtual {p0, v0}, Lorg/jcodec/common/IntIntHistogram;->get(I)I

    move-result v0

    if-le v2, v0, :cond_2

    iput p1, p0, Lorg/jcodec/common/IntIntHistogram;->maxBin:I

    :cond_2
    return-void
.end method

.method public max()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/IntIntHistogram;->maxBin:I

    return v0
.end method
