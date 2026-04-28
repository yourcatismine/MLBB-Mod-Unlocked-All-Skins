.class public Lorg/jcodec/codecs/common/biari/MQDecoder;
.super Ljava/lang/Object;
.source "MQDecoder.java"


# instance fields
.field private availableBits:I

.field private decodedBytes:I

.field private is:Ljava/io/InputStream;

.field private lastByte:I

.field private range:I

.field private value:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->is:Ljava/io/InputStream;

    const p1, 0x8000

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQDecoder;->fetchByte()V

    iget p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    shl-int/lit8 p1, p1, 0x8

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQDecoder;->fetchByte()V

    iget p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    shl-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    return-void
.end method

.method private fetchByte()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->decodedBytes:I

    if-lez v1, :cond_0

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->lastByte:I

    const/16 v2, 0xff

    if-ne v1, v2, :cond_0

    const/4 v1, 0x7

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->is:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->lastByte:I

    iget v2, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    sub-int/2addr v0, v2

    iget v2, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    shl-int v0, v1, v0

    add-int/2addr v2, v0

    iput v2, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->decodedBytes:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->decodedBytes:I

    return-void
.end method

.method private renormalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    shl-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    shl-int/lit8 v0, v0, 0x1

    const v1, 0xffff

    and-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->availableBits:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQDecoder;->fetchByte()V

    :cond_0
    return-void
.end method


# virtual methods
.method public decode(Lorg/jcodec/codecs/common/biari/Context;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/codecs/common/biari/MQConst;->pLps:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v1

    aget v0, v0, v1

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    const v2, 0x8000

    if-le v1, v0, :cond_2

    iget v3, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    sub-int/2addr v3, v0

    iput v3, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    sub-int/2addr v1, v0

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->value:I

    if-ge v3, v2, :cond_1

    :goto_0
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    if-ge v0, v2, :cond_0

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQDecoder;->renormalize()V

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/common/biari/MQConst;->transitMPS:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v1

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/common/biari/Context;->setState(I)V

    :cond_1
    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getMps()I

    move-result p1

    goto :goto_2

    :cond_2
    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    :goto_1
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQDecoder;->range:I

    if-ge v0, v2, :cond_3

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQDecoder;->renormalize()V

    goto :goto_1

    :cond_3
    sget-object v0, Lorg/jcodec/codecs/common/biari/MQConst;->mpsSwitch:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v1

    aget v0, v0, v1

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getMps()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/common/biari/Context;->setMps(I)V

    :cond_4
    sget-object v0, Lorg/jcodec/codecs/common/biari/MQConst;->transitLPS:[I

    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v1

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Lorg/jcodec/codecs/common/biari/Context;->setState(I)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/common/biari/Context;->getMps()I

    move-result p1

    rsub-int/lit8 p1, p1, 0x1

    :goto_2
    return p1
.end method
