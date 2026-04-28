.class public Lorg/jcodec/common/io/BitReader;
.super Ljava/lang/Object;
.source "BitReader.java"


# instance fields
.field private bb:Ljava/nio/ByteBuffer;

.field private curInt:I

.field private deficit:I

.field private initPos:I


# direct methods
.method private constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    iput-object p1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    iput p1, p0, Lorg/jcodec/common/io/BitReader;->initPos:I

    return-void
.end method

.method public static createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;
    .locals 1

    new-instance v0, Lorg/jcodec/common/io/BitReader;

    invoke-direct {v0, p0}, Lorg/jcodec/common/io/BitReader;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Lorg/jcodec/common/io/BitReader;->readInt()I

    move-result p0

    iput p0, v0, Lorg/jcodec/common/io/BitReader;->curInt:I

    const/4 p0, 0x0

    iput p0, v0, Lorg/jcodec/common/io/BitReader;->deficit:I

    return-object v0
.end method

.method private nextIgnore()I
    .locals 1

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private nextIgnore16()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private readIntSafe()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    shl-int/lit8 v1, v1, 0x3

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v1, v0

    :cond_0
    shl-int/lit8 v0, v1, 0x8

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    :cond_1
    shl-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    :cond_2
    shl-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    :cond_3
    return v0
.end method


# virtual methods
.method public align()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    and-int/lit8 v1, v0, 0x7

    if-lez v1, :cond_0

    and-int/lit8 v0, v0, 0x7

    rsub-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bitsToAlign()I
    .locals 2

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    and-int/lit8 v1, v0, 0x7

    if-lez v1, :cond_0

    and-int/lit8 v0, v0, 0x7

    rsub-int/lit8 v0, v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public check16Bits()I
    .locals 4

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    const/16 v1, 0x10

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    invoke-direct {p0}, Lorg/jcodec/common/io/BitReader;->nextIgnore16()I

    move-result v2

    iget v3, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shl-int/2addr v2, v3

    or-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    ushr-int/2addr v0, v1

    return v0
.end method

.method public check24Bits()I
    .locals 4

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    const/16 v1, 0x10

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    invoke-direct {p0}, Lorg/jcodec/common/io/BitReader;->nextIgnore16()I

    move-result v1

    iget v2, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shl-int/2addr v1, v2

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    const/16 v1, 0x8

    if-le v0, v1, :cond_1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    invoke-direct {p0}, Lorg/jcodec/common/io/BitReader;->nextIgnore()I

    move-result v2

    iget v3, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shl-int/2addr v2, v3

    or-int/2addr v0, v2

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    :cond_1
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    ushr-int/2addr v0, v1

    return v0
.end method

.method public checkAllBits()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    return v0
.end method

.method public checkNBit(I)I
    .locals 1

    const/16 v0, 0x18

    if-gt p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->checkNBitDontCare(I)I

    move-result p1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can not check more then 24 bit"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public checkNBitDontCare(I)I
    .locals 3

    :goto_0
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int v1, v0, p1

    const/16 v2, 0x20

    if-le v1, v2, :cond_0

    add-int/lit8 v0, v0, -0x8

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    invoke-direct {p0}, Lorg/jcodec/common/io/BitReader;->nextIgnore()I

    move-result v1

    iget v2, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shl-int/2addr v1, v2

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    sub-int/2addr v2, p1

    ushr-int p1, v0, v2

    return p1
.end method

.method public curBit()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    and-int/lit8 v0, v0, 0x7

    return v0
.end method

.method public fork()Lorg/jcodec/common/io/BitReader;
    .locals 2

    new-instance v0, Lorg/jcodec/common/io/BitReader;

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jcodec/common/io/BitReader;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 v1, 0x0

    iput v1, v0, Lorg/jcodec/common/io/BitReader;->initPos:I

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    iput v1, v0, Lorg/jcodec/common/io/BitReader;->curInt:I

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iput v1, v0, Lorg/jcodec/common/io/BitReader;->deficit:I

    return-object v0
.end method

.method public final isByteAligned()Z
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    and-int/lit8 v0, v0, 0x7

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public lastByte()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shr-int/lit8 v1, v1, 0x3

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public moreData()Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    add-int/lit8 v0, v0, 0x4

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/lit8 v1, v1, 0x7

    shr-int/lit8 v1, v1, 0x3

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public position()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->initPos:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x4

    shl-int/lit8 v0, v0, 0x3

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/2addr v0, v1

    return v0
.end method

.method public read1Bit()I
    .locals 3

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    ushr-int/lit8 v1, v0, 0x1f

    shl-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    const/16 v2, 0x20

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    :cond_0
    return v1
.end method

.method public readBool()Z
    .locals 2

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public readFast16(I)I
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    const/16 v1, 0x10

    if-le v0, v1, :cond_1

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    invoke-direct {p0}, Lorg/jcodec/common/io/BitReader;->nextIgnore16()I

    move-result v1

    iget v2, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shl-int/2addr v1, v2

    or-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    :cond_1
    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    rsub-int/lit8 v1, p1, 0x20

    ushr-int v1, v0, v1

    iget v2, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/2addr v2, p1

    iput v2, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    shl-int p1, v0, p1

    iput p1, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    return v1
.end method

.method public final readInt()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/lit8 v0, v0, -0x20

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0

    :cond_0
    invoke-direct {p0}, Lorg/jcodec/common/io/BitReader;->readIntSafe()I

    move-result v0

    return v0
.end method

.method public readNBit(I)I
    .locals 5

    const/16 v0, 0x20

    if-gt p1, v0, :cond_2

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int v2, p1, v1

    const/16 v3, 0x1f

    const/4 v4, 0x0

    if-le v2, v3, :cond_0

    iget v2, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    ushr-int/2addr v2, v1

    or-int/2addr v2, v4

    rsub-int/lit8 v1, v1, 0x20

    sub-int/2addr p1, v1

    shl-int v4, v2, p1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    :cond_0
    if-eqz p1, :cond_1

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    rsub-int/lit8 v1, p1, 0x20

    ushr-int v1, v0, v1

    or-int/2addr v4, v1

    shl-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    :cond_1
    return v4

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can not read more then 32 bit"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readNBitSigned(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    neg-int p1, p1

    :goto_0
    return p1
.end method

.method public remaining()I
    .locals 2

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    shl-int/lit8 v0, v0, 0x3

    add-int/lit8 v0, v0, 0x20

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public skip(I)I
    .locals 4

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int v1, p1, v0

    const/16 v2, 0x1f

    if-le v1, v2, :cond_1

    const/16 v1, 0x20

    rsub-int/lit8 v0, v0, 0x20

    sub-int v0, p1, v0

    iput v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    if-le v0, v2, :cond_0

    shr-int/lit8 v1, v0, 0x3

    iget-object v2, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    shl-int/lit8 v1, v1, 0x3

    sub-int/2addr v0, v1

    :cond_0
    invoke-virtual {p0}, Lorg/jcodec/common/io/BitReader;->readInt()I

    move-result v1

    iput v1, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    goto :goto_0

    :cond_1
    move v0, p1

    :goto_0
    iget v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v1, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    shl-int v0, v1, v0

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    return p1
.end method

.method public skipFast(I)I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    shl-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/common/io/BitReader;->curInt:I

    return p1
.end method

.method public stop()V
    .locals 3

    iget-object v0, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iget v2, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    rsub-int/lit8 v2, v2, 0x20

    shr-int/lit8 v2, v2, 0x3

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method public terminate()V
    .locals 3

    iget v0, p0, Lorg/jcodec/common/io/BitReader;->deficit:I

    rsub-int/lit8 v0, v0, 0x20

    shr-int/lit8 v0, v0, 0x3

    iget-object v1, p0, Lorg/jcodec/common/io/BitReader;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method
