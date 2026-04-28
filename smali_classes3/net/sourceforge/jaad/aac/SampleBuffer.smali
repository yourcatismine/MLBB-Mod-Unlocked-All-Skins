.class public Lnet/sourceforge/jaad/aac/SampleBuffer;
.super Ljava/lang/Object;
.source "SampleBuffer.java"


# instance fields
.field private bigEndian:Z

.field private bitrate:D

.field private bitsPerSample:I

.field private channels:I

.field private data:[B

.field private encodedBitrate:D

.field private length:D

.field private sampleRate:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->data:[B

    iput v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->sampleRate:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->channels:I

    iput v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bitsPerSample:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bigEndian:Z

    return-void
.end method


# virtual methods
.method public getBitrate()D
    .locals 2

    iget-wide v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bitrate:D

    return-wide v0
.end method

.method public getBitsPerSample()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bitsPerSample:I

    return v0
.end method

.method public getChannels()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->channels:I

    return v0
.end method

.method public getData()[B
    .locals 1

    iget-object v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->data:[B

    return-object v0
.end method

.method public getEncodedBitrate()D
    .locals 2

    iget-wide v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->encodedBitrate:D

    return-wide v0
.end method

.method public getLength()D
    .locals 2

    iget-wide v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->length:D

    return-wide v0
.end method

.method public getSampleRate()I
    .locals 1

    iget v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->sampleRate:I

    return v0
.end method

.method public isBigEndian()Z
    .locals 1

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bigEndian:Z

    return v0
.end method

.method public setBigEndian(Z)V
    .locals 5

    iget-boolean v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bigEndian:Z

    if-eq p1, v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->data:[B

    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-byte v2, v1, v0

    add-int/lit8 v3, v0, 0x1

    aget-byte v4, v1, v3

    aput-byte v4, v1, v0

    aput-byte v2, v1, v3

    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    iput-boolean p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bigEndian:Z

    :cond_1
    return-void
.end method

.method public setData([BIIII)V
    .locals 4

    iput-object p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->data:[B

    iput p2, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->sampleRate:I

    iput p3, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->channels:I

    iput p4, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bitsPerSample:I

    if-nez p2, :cond_0

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->length:D

    iput-wide p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bitrate:D

    iput-wide p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->encodedBitrate:D

    goto :goto_0

    :cond_0
    div-int/lit8 v0, p4, 0x8

    array-length p1, p1

    mul-int v0, v0, p3

    div-int/2addr p1, v0

    int-to-double v0, p1

    int-to-double v2, p2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iput-wide v0, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->length:D

    mul-int p1, p1, p4

    mul-int p1, p1, p3

    int-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v0

    iput-wide p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->bitrate:D

    int-to-double p1, p5

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v0

    iput-wide p1, p0, Lnet/sourceforge/jaad/aac/SampleBuffer;->encodedBitrate:D

    :goto_0
    return-void
.end method
