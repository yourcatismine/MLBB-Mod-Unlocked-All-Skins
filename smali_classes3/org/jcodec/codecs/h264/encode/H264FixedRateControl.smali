.class public Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;
.super Ljava/lang/Object;
.source "H264FixedRateControl.java"

# interfaces
.implements Lorg/jcodec/codecs/h264/encode/RateControl;


# static fields
.field private static final INIT_QP:I = 0x1a


# instance fields
.field private balance:I

.field private curQp:I

.field private perMb:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->perMb:I

    const/16 p1, 0x1a

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->curQp:I

    return-void
.end method


# virtual methods
.method public accept(I)I
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->balance:I

    iget v1, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->perMb:I

    sub-int/2addr v1, p1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->balance:I

    const/4 p1, 0x0

    return p1
.end method

.method public calcFrameSize(I)I
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->perMb:I

    add-int/lit8 v0, v0, 0x9

    mul-int v0, v0, p1

    add-int/lit16 v0, v0, 0x100

    shr-int/lit8 v0, v0, 0x3

    shr-int/lit8 p1, p1, 0x6

    add-int/2addr v0, p1

    return v0
.end method

.method public initialQpDelta()I
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->balance:I

    const/4 v1, 0x2

    iget v2, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->perMb:I

    if-gez v0, :cond_1

    const/4 v3, 0x1

    shr-int/2addr v2, v3

    neg-int v2, v2

    if-ge v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    if-le v0, v2, :cond_3

    shl-int/lit8 v1, v2, 0x2

    if-le v0, v1, :cond_2

    const/4 v1, -0x2

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    iget v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->curQp:I

    add-int/2addr v1, v0

    const/16 v2, 0xc

    const/16 v3, 0x1e

    invoke-static {v1, v2, v3}, Lorg/jcodec/common/tools/MathUtil;->clip(III)I

    move-result v1

    iput v1, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->curQp:I

    sub-int/2addr v1, v0

    return v1
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->balance:I

    const/16 v0, 0x1a

    iput v0, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->curQp:I

    return-void
.end method

.method public setRate(I)V
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/H264FixedRateControl;->perMb:I

    return-void
.end method

.method public startPicture(Lorg/jcodec/common/model/Size;ILorg/jcodec/codecs/h264/io/model/SliceType;)I
    .locals 0

    sget-object p1, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p3, p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-int/lit8 p1, p1, 0x1a

    return p1
.end method
