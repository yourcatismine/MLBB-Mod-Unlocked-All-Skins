.class public Lorg/jcodec/codecs/h264/H264Utils$MvList2D;
.super Ljava/lang/Object;
.source "H264Utils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/h264/H264Utils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MvList2D"
.end annotation


# static fields
.field private static final NA:I


# instance fields
.field private height:I

.field private list:[I

.field private stride:I

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-static {v0, v0, v1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->packMv(III)I

    move-result v0

    sput v0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->NA:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    shl-int/lit8 v0, p1, 0x1

    mul-int v1, v0, p2

    new-array v1, v1, [I

    iput-object v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    iput v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    iput p1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->width:I

    iput p2, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->height:I

    invoke-virtual {p0}, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->clear()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    array-length v2, v1

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    sget v3, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->NA:I

    aput v3, v1, v2

    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->height:I

    return v0
.end method

.method public getMv(III)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    add-int/2addr p1, p3

    aget p1, v0, p1

    return p1
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->width:I

    return v0
.end method

.method public mv0R(II)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    aget p1, v0, p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p1

    return p1
.end method

.method public mv0X(II)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    aget p1, v0, p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result p1

    return p1
.end method

.method public mv0Y(II)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    aget p1, v0, p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result p1

    return p1
.end method

.method public mv1R(II)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvRef(I)I

    move-result p1

    return p1
.end method

.method public mv1X(II)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvX(I)I

    move-result p1

    return p1
.end method

.method public mv1Y(II)I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    invoke-static {p1}, Lorg/jcodec/codecs/h264/H264Utils$Mv;->mvY(I)I

    move-result p1

    return p1
.end method

.method public setMv(IIII)V
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->list:[I

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lorg/jcodec/codecs/h264/H264Utils$MvList2D;->stride:I

    mul-int v1, v1, p2

    add-int/2addr p1, v1

    add-int/2addr p1, p3

    aput p4, v0, p1

    return-void
.end method
