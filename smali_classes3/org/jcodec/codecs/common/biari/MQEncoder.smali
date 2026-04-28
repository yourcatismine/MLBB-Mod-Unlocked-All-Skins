.class public Lorg/jcodec/codecs/common/biari/MQEncoder;
.super Ljava/lang/Object;
.source "MQEncoder.java"


# static fields
.field public static final CARRY_MASK:I = 0x8000000


# instance fields
.field private bitsToCode:I

.field private byteToGo:I

.field private bytesOutput:J

.field private offset:I

.field private out:Ljava/io/OutputStream;

.field private range:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x8000

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    const/16 v0, 0xc

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    iput-object p1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private finalizeValue()V
    .locals 4

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    const v1, 0x8000

    and-int v2, v0, v1

    const/high16 v3, -0x10000

    and-int/2addr v0, v3

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    if-nez v2, :cond_0

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    goto :goto_0

    :cond_0
    const/high16 v1, 0x10000

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    :goto_0
    return-void
.end method

.method private outputByte()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByteNoStuffing()V

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByteWithStuffing()V

    goto :goto_0

    :cond_1
    iget v2, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    const/high16 v3, 0x8000000

    and-int/2addr v3, v2

    if-eqz v3, :cond_3

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    const v3, 0x7ffffff

    and-int/2addr v2, v3

    iput v2, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    if-ne v0, v1, :cond_2

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByteWithStuffing()V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByteNoStuffing()V

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByteNoStuffing()V

    :goto_0
    return-void
.end method

.method private outputByteNoStuffing()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    iget-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    shr-int/lit8 v1, v0, 0x13

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    const v1, 0x7ffff

    and-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    iget-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    return-void
.end method

.method private outputByteWithStuffing()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x7

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    iget-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    shr-int/lit8 v1, v0, 0x14

    and-int/lit16 v1, v1, 0xff

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    const v1, 0xfffff

    and-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    iget-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bytesOutput:J

    return-void
.end method

.method private renormalize()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    shl-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    shl-int/lit8 v0, v0, 0x1

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByte()V

    :cond_0
    return-void
.end method


# virtual methods
.method public encode(ILorg/jcodec/codecs/common/biari/Context;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/jcodec/codecs/common/biari/MQConst;->pLps:[I

    invoke-virtual {p2}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v1

    aget v0, v0, v1

    invoke-virtual {p2}, Lorg/jcodec/codecs/common/biari/Context;->getMps()I

    move-result v1

    const v2, 0x8000

    if-ne p1, v1, :cond_1

    iget p1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    sub-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    if-ge p1, v2, :cond_4

    :goto_0
    iget p1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    if-ge p1, v2, :cond_0

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->renormalize()V

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/jcodec/codecs/common/biari/MQConst;->transitMPS:[I

    invoke-virtual {p2}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v0

    aget p1, p1, v0

    invoke-virtual {p2, p1}, Lorg/jcodec/codecs/common/biari/Context;->setState(I)V

    goto :goto_2

    :cond_1
    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    :goto_1
    iget p1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->range:I

    if-ge p1, v2, :cond_2

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->renormalize()V

    goto :goto_1

    :cond_2
    sget-object p1, Lorg/jcodec/codecs/common/biari/MQConst;->mpsSwitch:[I

    invoke-virtual {p2}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v0

    aget p1, p1, v0

    if-eqz p1, :cond_3

    invoke-virtual {p2}, Lorg/jcodec/codecs/common/biari/Context;->getMps()I

    move-result p1

    rsub-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, p1}, Lorg/jcodec/codecs/common/biari/Context;->setMps(I)V

    :cond_3
    sget-object p1, Lorg/jcodec/codecs/common/biari/MQConst;->transitLPS:[I

    invoke-virtual {p2}, Lorg/jcodec/codecs/common/biari/Context;->getState()I

    move-result v0

    aget p1, p1, v0

    invoke-virtual {p2, p1}, Lorg/jcodec/codecs/common/biari/Context;->setState(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method public finish()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->finalizeValue()V

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    shl-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    rsub-int/lit8 v0, v1, 0xc

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByte()V

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->bitsToCode:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_0

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    shl-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->offset:I

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MQEncoder;->outputByte()V

    :cond_0
    iget-object v0, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->out:Ljava/io/OutputStream;

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MQEncoder;->byteToGo:I

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method
