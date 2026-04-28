.class public Lorg/jcodec/common/io/DummyBitstreamReader;
.super Ljava/lang/Object;
.source "DummyBitstreamReader.java"


# static fields
.field protected static bitsRead:I


# instance fields
.field cnt:I

.field private curByte:I

.field private is:Ljava/io/InputStream;

.field nBit:I

.field private nextByte:I

.field private secondByte:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->cnt:I

    iput-object p1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v0

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v0

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    iput p1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->secondByte:I

    return-void
.end method

.method private final advance()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance1()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    return-void
.end method

.method private final advance1()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->secondByte:I

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    iget-object v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->secondByte:I

    return-void
.end method


# virtual methods
.method public align()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    rsub-int/lit8 v1, v0, 0x8

    and-int/lit8 v1, v1, 0x7

    rsub-int/lit8 v0, v0, 0x8

    and-int/lit8 v0, v0, 0x7

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/DummyBitstreamReader;->skip(I)I

    return v1
.end method

.method public checkNBit(I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/DummyBitstreamReader;->peakNextBits(I)I

    move-result p1

    return p1
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public curBit()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    return v0
.end method

.method public getBitPosition()J
    .locals 2

    sget v0, Lorg/jcodec/common/io/DummyBitstreamReader;->bitsRead:I

    mul-int/lit8 v0, v0, 0x8

    iget v1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    rem-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    int-to-long v0, v0

    return-wide v0
.end method

.method public getCurBit()I
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    return v0
.end method

.method public isByteAligned()Z
    .locals 1

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    rem-int/lit8 v0, v0, 0x8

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
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->secondByte:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public moreData()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance()V

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_1

    return v2

    :cond_1
    iget v4, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    const/4 v5, 0x1

    if-eq v4, v3, :cond_3

    if-nez v4, :cond_2

    iget v4, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->secondByte:I

    if-ne v4, v3, :cond_2

    goto :goto_0

    :cond_2
    return v5

    :cond_3
    :goto_0
    iget v3, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    sub-int/2addr v1, v3

    shl-int v1, v5, v1

    sub-int/2addr v1, v5

    and-int/2addr v0, v1

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    :cond_4
    return v2
.end method

.method public moreRBSPData()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance()V

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    sub-int/2addr v1, v0

    const/4 v0, 0x1

    sub-int/2addr v1, v0

    shl-int v1, v0, v1

    shl-int/lit8 v2, v1, 0x1

    sub-int/2addr v2, v0

    iget v3, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-ne v2, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const/4 v2, -0x1

    if-eq v3, v2, :cond_2

    iget v3, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    if-ne v3, v2, :cond_3

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_1
    return v0
.end method

.method public peakNextBits(I)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    if-gt p1, v0, :cond_4

    iget v1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    if-ne v1, v0, :cond_0

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance()V

    iget v1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    return v2

    :cond_0
    iget v1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    rsub-int/lit8 v2, v1, 0x10

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    add-int/lit8 v5, v4, 0x1

    iget v6, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    rsub-int/lit8 v7, v1, 0x7

    shr-int/2addr v6, v7

    and-int/lit8 v6, v6, 0x1

    aput v6, v2, v4

    add-int/lit8 v1, v1, 0x1

    move v4, v5

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    add-int/lit8 v5, v4, 0x1

    iget v6, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nextByte:I

    rsub-int/lit8 v7, v1, 0x7

    shr-int/2addr v6, v7

    and-int/lit8 v6, v6, 0x1

    aput v6, v2, v4

    add-int/lit8 v1, v1, 0x1

    move v4, v5

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-ge v3, p1, :cond_3

    shl-int/lit8 v0, v0, 0x1

    aget v1, v2, v3

    or-int/2addr v0, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    return v0

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "N should be less then 8"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public read1Bit()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->read1BitInt()I

    move-result v0

    return v0
.end method

.method public read1BitInt()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance()V

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    iget v1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    rsub-int/lit8 v2, v1, 0x7

    shr-int/2addr v0, v2

    and-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    sget v1, Lorg/jcodec/common/io/DummyBitstreamReader;->bitsRead:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lorg/jcodec/common/io/DummyBitstreamReader;->bitsRead:I

    return v0
.end method

.method public readByte()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    if-lez v0, :cond_0

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance()V

    :cond_0
    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance()V

    return v0
.end method

.method public readNBit(I)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x20

    if-gt p1, v0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    shl-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->read1BitInt()I

    move-result v2

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can not read more then 32 bit"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public readRemainingByte()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    rsub-int/lit8 v0, v0, 0x8

    invoke-virtual {p0, v0}, Lorg/jcodec/common/io/DummyBitstreamReader;->readNBit(I)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public final skip(I)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    :goto_0
    iget p1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    const/16 v1, 0x8

    if-lt p1, v1, :cond_0

    iget v2, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->curByte:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    invoke-direct {p0}, Lorg/jcodec/common/io/DummyBitstreamReader;->advance1()V

    iget p1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    sub-int/2addr p1, v1

    iput p1, p0, Lorg/jcodec/common/io/DummyBitstreamReader;->nBit:I

    goto :goto_0

    :cond_0
    sub-int/2addr v0, p1

    return v0
.end method
