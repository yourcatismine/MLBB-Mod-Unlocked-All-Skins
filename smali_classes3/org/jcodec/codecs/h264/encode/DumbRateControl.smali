.class public Lorg/jcodec/codecs/h264/encode/DumbRateControl;
.super Ljava/lang/Object;
.source "DumbRateControl.java"

# interfaces
.implements Lorg/jcodec/codecs/h264/encode/RateControl;


# static fields
.field private static final QP:I = 0x14


# instance fields
.field private bitsPerMb:I

.field private justSwitched:Z

.field private totalQpDelta:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(I)I
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->bitsPerMb:I

    const/4 v1, 0x1

    if-lt p1, v0, :cond_0

    iget p1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->totalQpDelta:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->totalQpDelta:I

    iput-boolean v1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->justSwitched:Z

    return v1

    :cond_0
    iget v2, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->totalQpDelta:I

    if-lez v2, :cond_1

    iget-boolean v3, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->justSwitched:Z

    if-nez v3, :cond_1

    sub-int p1, v0, p1

    shr-int/lit8 v0, v0, 0x3

    if-le p1, v0, :cond_1

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->totalQpDelta:I

    iput-boolean v1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->justSwitched:Z

    const/4 p1, -0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->justSwitched:Z

    return p1
.end method

.method public initialQpDelta()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public startPicture(Lorg/jcodec/common/model/Size;ILorg/jcodec/codecs/h264/io/model/SliceType;)I
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, 0xf

    shr-int/lit8 v0, v0, 0x4

    invoke-virtual {p1}, Lorg/jcodec/common/model/Size;->getHeight()I

    move-result p1

    add-int/lit8 p1, p1, 0xf

    shr-int/lit8 p1, p1, 0x4

    mul-int v0, v0, p1

    shl-int/lit8 p1, p2, 0x3

    div-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->bitsPerMb:I

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->totalQpDelta:I

    iput-boolean p1, p0, Lorg/jcodec/codecs/h264/encode/DumbRateControl;->justSwitched:Z

    sget-object p2, Lorg/jcodec/codecs/h264/io/model/SliceType;->P:Lorg/jcodec/codecs/h264/io/model/SliceType;

    if-ne p3, p2, :cond_0

    const/4 p1, 0x6

    :cond_0
    add-int/lit8 p1, p1, 0x14

    return p1
.end method
