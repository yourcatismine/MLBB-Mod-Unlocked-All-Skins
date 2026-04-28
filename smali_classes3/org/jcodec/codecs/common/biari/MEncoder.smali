.class public Lorg/jcodec/codecs/common/biari/MEncoder;
.super Ljava/lang/Object;
.source "MEncoder.java"


# instance fields
.field private bitsInOutReg:I

.field private models:[[I

.field private offset:I

.field private onesOutstanding:I

.field private out:Ljava/nio/ByteBuffer;

.field private outReg:I

.field private range:I

.field private zeroBorrowed:Z


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;[[I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1fe

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    iput-object p2, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->models:[[I

    iput-object p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->out:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private flushOutstanding(I)V
    .locals 2

    iget-boolean v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->zeroBorrowed:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/common/biari/MEncoder;->putBit(I)V

    :cond_0
    const/4 v0, 0x1

    rsub-int/lit8 p1, p1, 0x1

    :goto_0
    iget v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    if-lez v1, :cond_1

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/common/biari/MEncoder;->putBit(I)V

    iget v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    sub-int/2addr v1, v0

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    goto :goto_0

    :cond_1
    iput-boolean v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->zeroBorrowed:Z

    return-void
.end method

.method private putBit(I)V
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->outReg:I

    shl-int/lit8 v0, v0, 0x1

    or-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->outReg:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->bitsInOutReg:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->bitsInOutReg:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->out:Ljava/nio/ByteBuffer;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->outReg:I

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->bitsInOutReg:I

    :cond_0
    return-void
.end method

.method private renormalize()V
    .locals 3

    :goto_0
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    const/16 v1, 0x100

    if-ge v0, v1, :cond_2

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/common/biari/MEncoder;->flushOutstanding(I)V

    goto :goto_1

    :cond_0
    const/16 v1, 0x200

    if-ge v0, v1, :cond_1

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    goto :goto_1

    :cond_1
    and-int/lit16 v0, v0, 0x1ff

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    invoke-direct {p0, v2}, Lorg/jcodec/codecs/common/biari/MEncoder;->flushOutstanding(I)V

    :goto_1
    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    shl-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    shl-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    goto :goto_0

    :cond_2
    return-void
.end method

.method private stuffBits()V
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->bitsInOutReg:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->out:Ljava/nio/ByteBuffer;

    const/16 v1, -0x80

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_0
    iget v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->outReg:I

    shl-int/lit8 v1, v1, 0x1

    or-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x1

    rsub-int/lit8 v0, v0, 0x8

    shl-int v0, v1, v0

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->outReg:I

    iget-object v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->out:Ljava/nio/ByteBuffer;

    int-to-byte v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->outReg:I

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->bitsInOutReg:I

    :goto_0
    return-void
.end method


# virtual methods
.method public encodeBin(II)V
    .locals 8

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    shr-int/lit8 v0, v0, 0x6

    and-int/lit8 v0, v0, 0x3

    sget-object v1, Lorg/jcodec/codecs/common/biari/MConst;->rangeLPS:[[I

    aget-object v0, v1, v0

    iget-object v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->models:[[I

    const/4 v2, 0x0

    aget-object v3, v1, v2

    aget v4, v3, p1

    aget v0, v0, v4

    iget v5, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    sub-int/2addr v5, v0

    iput v5, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    const/4 v6, 0x1

    aget-object v1, v1, v6

    aget v7, v1, p1

    if-eq p2, v7, :cond_1

    iget p2, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    add-int/2addr p2, v5

    iput p2, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    if-nez v4, :cond_0

    sub-int/2addr v6, v7

    aput v6, v1, p1

    :cond_0
    sget-object p2, Lorg/jcodec/codecs/common/biari/MConst;->transitLPS:[I

    iget-object v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->models:[[I

    aget-object v0, v0, v2

    aget v0, v0, p1

    aget p2, p2, v0

    aput p2, v3, p1

    goto :goto_0

    :cond_1
    const/16 p2, 0x3e

    if-ge v4, p2, :cond_2

    add-int/2addr v4, v6

    aput v4, v3, p1

    :cond_2
    :goto_0
    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MEncoder;->renormalize()V

    return-void
.end method

.method public encodeBinBypass(I)V
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    const/4 v1, 0x1

    shl-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    if-ne p1, v1, :cond_0

    iget p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    :cond_0
    iget p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    and-int/lit16 v0, p1, 0x400

    if-eqz v0, :cond_1

    invoke-direct {p0, v1}, Lorg/jcodec/codecs/common/biari/MEncoder;->flushOutstanding(I)V

    iget p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    and-int/lit16 p1, p1, 0x3ff

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    goto :goto_0

    :cond_1
    and-int/lit16 v0, p1, 0x200

    if-eqz v0, :cond_2

    and-int/lit16 p1, p1, 0x1ff

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    iget p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->onesOutstanding:I

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lorg/jcodec/codecs/common/biari/MEncoder;->flushOutstanding(I)V

    :goto_0
    return-void
.end method

.method public encodeBinFinal(I)V
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    const/4 v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    if-nez p1, :cond_0

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MEncoder;->renormalize()V

    goto :goto_0

    :cond_0
    iget p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    iput v1, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->range:I

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MEncoder;->renormalize()V

    :goto_0
    return-void
.end method

.method public finishEncoding()V
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    shr-int/lit8 v0, v0, 0x9

    and-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/common/biari/MEncoder;->flushOutstanding(I)V

    iget v0, p0, Lorg/jcodec/codecs/common/biari/MEncoder;->offset:I

    shr-int/lit8 v0, v0, 0x8

    and-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0}, Lorg/jcodec/codecs/common/biari/MEncoder;->putBit(I)V

    invoke-direct {p0}, Lorg/jcodec/codecs/common/biari/MEncoder;->stuffBits()V

    return-void
.end method
