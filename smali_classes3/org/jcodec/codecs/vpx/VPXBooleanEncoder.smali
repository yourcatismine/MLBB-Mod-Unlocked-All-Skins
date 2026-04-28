.class public Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;
.super Ljava/lang/Object;
.source "VPXBooleanEncoder.java"


# instance fields
.field private count:I

.field private lowvalue:I

.field private out:Ljava/nio/ByteBuffer;

.field private range:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    const/16 p1, 0xff

    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->range:I

    const/16 p1, -0x18

    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->count:I

    return-void
.end method


# virtual methods
.method public position()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget v1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->count:I

    add-int/lit8 v1, v1, 0x18

    shr-int/lit8 v1, v1, 0x3

    add-int/2addr v0, v1

    return v0
.end method

.method public stop()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x20

    if-ge v1, v2, :cond_0

    const/16 v2, 0x80

    invoke-virtual {p0, v2, v0}, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->writeBit(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeBit(II)V
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->range:I

    add-int/lit8 v1, v0, -0x1

    mul-int v1, v1, p1

    shr-int/lit8 p1, v1, 0x8

    add-int/lit8 p1, p1, 0x1

    if-eqz p2, :cond_0

    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    sub-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->range:I

    goto :goto_0

    :cond_0
    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->range:I

    :goto_0
    sget-object p1, Lorg/jcodec/codecs/vpx/VPXConst;->vp8Norm:[I

    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->range:I

    aget p1, p1, p2

    shl-int/2addr p2, p1

    iput p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->range:I

    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->count:I

    add-int/2addr p2, p1

    iput p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->count:I

    if-ltz p2, :cond_3

    sub-int/2addr p1, p2

    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    add-int/lit8 v0, p1, -0x1

    shl-int/2addr p2, v0

    const/high16 v0, -0x80000000

    and-int/2addr p2, v0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_1
    if-ltz p2, :cond_1

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v1, v1, 0x1

    int-to-byte v1, v1

    invoke-virtual {v0, p2, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    :cond_2
    iget-object p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->out:Ljava/nio/ByteBuffer;

    iget v0, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    rsub-int/lit8 v1, p1, 0x18

    shr-int/2addr v0, v1

    int-to-byte v0, v0

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    shl-int p1, p2, p1

    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->count:I

    const v0, 0xffffff

    and-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    add-int/lit8 p1, p2, -0x8

    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->count:I

    move p1, p2

    :cond_3
    iget p2, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    shl-int p1, p2, p1

    iput p1, p0, Lorg/jcodec/codecs/vpx/VPXBooleanEncoder;->lowvalue:I

    return-void
.end method
