.class public Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;
.super Ljava/lang/Object;
.source "FlatMBlockMapper.java"

# interfaces
.implements Lorg/jcodec/codecs/h264/decode/aso/Mapper;


# instance fields
.field private firstMBAddr:I

.field private frameWidthInMbs:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    iput p2, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->firstMBAddr:I

    return-void
.end method


# virtual methods
.method public getAddress(I)I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->firstMBAddr:I

    add-int/2addr v0, p1

    return v0
.end method

.method public getMbX(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->getAddress(I)I

    move-result p1

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    rem-int/2addr p1, v0

    return p1
.end method

.method public getMbY(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->getAddress(I)I

    move-result p1

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    div-int/2addr p1, v0

    return p1
.end method

.method public leftAvailable(I)Z
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->firstMBAddr:I

    add-int/2addr p1, v0

    iget v1, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    rem-int v1, p1, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    if-le p1, v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method public topAvailable(I)Z
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->firstMBAddr:I

    add-int/2addr p1, v0

    iget v1, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    sub-int/2addr p1, v1

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public topLeftAvailable(I)Z
    .locals 5

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->firstMBAddr:I

    add-int/2addr p1, v0

    iget v1, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    rem-int v2, p1, v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_1

    sub-int/2addr p1, v1

    sub-int/2addr p1, v4

    if-lt p1, v0, :cond_1

    const/4 v3, 0x1

    :cond_1
    return v3
.end method

.method public topRightAvailable(I)Z
    .locals 5

    iget v0, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->firstMBAddr:I

    add-int/2addr p1, v0

    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lorg/jcodec/codecs/h264/decode/aso/FlatMBlockMapper;->frameWidthInMbs:I

    rem-int/2addr v1, v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    sub-int/2addr p1, v2

    add-int/2addr p1, v4

    if-lt p1, v0, :cond_1

    const/4 v3, 0x1

    :cond_1
    return v3
.end method
