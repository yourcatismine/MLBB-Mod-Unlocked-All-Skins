.class public Lorg/jcodec/containers/mkv/boxes/EbmlUint;
.super Lorg/jcodec/containers/mkv/boxes/EbmlBin;
.source "EbmlUint.java"


# direct methods
.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlBin;-><init>([B)V

    return-void
.end method

.method public static calculatePayloadSize(J)I
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    mul-int/lit8 v3, v2, 0x8

    const-wide/high16 v4, -0x100000000000000L

    ushr-long v3, v4, v3

    and-long/2addr v3, p0

    const/16 v5, 0x8

    cmp-long v6, v3, v0

    if-nez v6, :cond_1

    if-ge v2, v5, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sub-int/2addr v5, v2

    return v5
.end method

.method public static createEbmlUint([BJ)Lorg/jcodec/containers/mkv/boxes/EbmlUint;
    .locals 1

    new-instance v0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;-><init>([B)V

    invoke-virtual {v0, p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->setUint(J)V

    return-object v0
.end method

.method public static longToBytes(J)[B
    .locals 5

    invoke-static {p0, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->calculatePayloadSize(J)I

    move-result v0

    new-array v1, v0, [B

    add-int/lit8 v2, v0, -0x1

    :goto_0
    if-ltz v2, :cond_0

    sub-int v3, v0, v2

    add-int/lit8 v3, v3, -0x1

    mul-int/lit8 v3, v3, 0x8

    ushr-long v3, p0, v3

    long-to-int v4, v3

    int-to-byte v3, v4

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method


# virtual methods
.method public getUint()J
    .locals 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->data:Ljava/nio/ByteBuffer;

    iget-object v4, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    sub-int/2addr v4, v2

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    int-to-long v3, v3

    const/16 v5, 0x38

    shl-long/2addr v3, v5

    mul-int/lit8 v6, v2, 0x8

    sub-int/2addr v5, v6

    ushr-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public setUint(J)V
    .locals 0

    invoke-static {p1, p2}, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->longToBytes(J)[B

    move-result-object p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->data:Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->data:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/mkv/boxes/EbmlUint;->dataLen:I

    return-void
.end method
