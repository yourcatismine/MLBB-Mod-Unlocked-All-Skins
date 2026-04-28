.class Lorg/jcodec/codecs/mpa/MpaHeader;
.super Ljava/lang/Object;
.source "MpaHeader.java"


# instance fields
.field bitrateIndex:I

.field copyright:Z

.field frameBytes:I

.field framesize:I

.field intensityStereoBound:I

.field layer:I

.field mode:I

.field modeExtension:I

.field numSubbands:I

.field original:Z

.field paddingBit:I

.field protectionBit:I

.field sampleFreq:I

.field version:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calculateFramesize(Lorg/jcodec/codecs/mpa/MpaHeader;)V
    .locals 7

    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->layer:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    sget-object v0, Lorg/jcodec/codecs/mpa/MpaConst;->bitrates:[[[I

    iget v4, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    aget-object v0, v0, v4

    aget-object v0, v0, v2

    iget v4, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->bitrateIndex:I

    aget v0, v0, v4

    mul-int/lit8 v0, v0, 0xc

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->frequencies:[[I

    iget v5, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    aget-object v4, v4, v5

    iget v5, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->sampleFreq:I

    aget v4, v4, v5

    div-int/2addr v0, v4

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    iget v4, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->paddingBit:I

    if-eqz v4, :cond_0

    add-int/2addr v0, v3

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    :cond_0
    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    shl-int/2addr v0, v1

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    iput v2, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->frameBytes:I

    goto :goto_1

    :cond_1
    sget-object v0, Lorg/jcodec/codecs/mpa/MpaConst;->bitrates:[[[I

    iget v4, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    aget-object v0, v0, v4

    iget v4, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->layer:I

    sub-int/2addr v4, v3

    aget-object v0, v0, v4

    iget v4, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->bitrateIndex:I

    aget v0, v0, v4

    mul-int/lit16 v0, v0, 0x90

    sget-object v4, Lorg/jcodec/codecs/mpa/MpaConst;->frequencies:[[I

    iget v5, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    aget-object v4, v4, v5

    iget v6, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->sampleFreq:I

    aget v4, v4, v6

    div-int/2addr v0, v4

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    if-eqz v5, :cond_2

    if-ne v5, v1, :cond_3

    :cond_2
    shr-int/2addr v0, v3

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    :cond_3
    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->paddingBit:I

    if-eqz v0, :cond_4

    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    add-int/2addr v0, v3

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    :cond_4
    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->layer:I

    const/4 v4, 0x3

    if-ne v0, v4, :cond_a

    const/16 v0, 0x11

    if-ne v5, v3, :cond_7

    iget v3, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    iget v5, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    if-ne v5, v4, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0x20

    :goto_0
    sub-int/2addr v3, v0

    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->protectionBit:I

    if-eqz v0, :cond_6

    const/4 v1, 0x0

    :cond_6
    sub-int/2addr v3, v1

    add-int/lit8 v3, v3, -0x4

    iput v3, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->frameBytes:I

    goto :goto_1

    :cond_7
    iget v3, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    iget v5, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    if-ne v5, v4, :cond_8

    const/16 v0, 0x9

    :cond_8
    sub-int/2addr v3, v0

    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->protectionBit:I

    if-eqz v0, :cond_9

    const/4 v1, 0x0

    :cond_9
    sub-int/2addr v3, v1

    add-int/lit8 v3, v3, -0x4

    iput v3, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->frameBytes:I

    goto :goto_1

    :cond_a
    iput v2, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->frameBytes:I

    :goto_1
    iget v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p0, Lorg/jcodec/codecs/mpa/MpaHeader;->framesize:I

    return-void
.end method

.method static read_header(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpa/MpaHeader;
    .locals 10

    new-instance v0, Lorg/jcodec/codecs/mpa/MpaHeader;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpa/MpaHeader;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    ushr-int/lit8 v1, p0, 0x13

    const/4 v2, 0x1

    and-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    ushr-int/lit8 v3, p0, 0x14

    and-int/2addr v3, v2

    const-string v4, "UNKNOWN_ERROR"

    const/4 v5, 0x2

    if-nez v3, :cond_1

    if-nez v1, :cond_0

    iput v5, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->version:I

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    ushr-int/lit8 v1, p0, 0xa

    const/4 v3, 0x3

    and-int/2addr v1, v3

    iput v1, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->sampleFreq:I

    if-eq v1, v3, :cond_e

    ushr-int/lit8 v4, p0, 0x11

    const/4 v6, 0x4

    rsub-int/lit8 v4, v4, 0x4

    and-int/2addr v4, v3

    iput v4, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->layer:I

    ushr-int/lit8 v7, p0, 0x10

    and-int/2addr v7, v2

    iput v7, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->protectionBit:I

    ushr-int/lit8 v7, p0, 0xc

    and-int/lit8 v7, v7, 0xf

    iput v7, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->bitrateIndex:I

    ushr-int/lit8 v8, p0, 0x9

    and-int/2addr v8, v2

    iput v8, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->paddingBit:I

    ushr-int/lit8 v8, p0, 0x6

    and-int/2addr v8, v3

    iput v8, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->mode:I

    ushr-int/lit8 v9, p0, 0x4

    and-int/2addr v9, v3

    iput v9, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->modeExtension:I

    if-ne v8, v2, :cond_2

    shl-int/2addr v9, v5

    add-int/2addr v9, v6

    iput v9, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->intensityStereoBound:I

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    iput v9, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->intensityStereoBound:I

    :goto_1
    ushr-int/lit8 v9, p0, 0x3

    and-int/2addr v9, v2

    if-ne v9, v2, :cond_3

    iput-boolean v2, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->copyright:Z

    :cond_3
    ushr-int/2addr p0, v5

    and-int/2addr p0, v2

    if-ne p0, v2, :cond_4

    iput-boolean v2, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->original:Z

    :cond_4
    if-ne v4, v2, :cond_5

    const/16 p0, 0x20

    iput p0, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->numSubbands:I

    goto :goto_5

    :cond_5
    if-eq v8, v3, :cond_7

    if-ne v7, v6, :cond_6

    const/4 v7, 0x1

    goto :goto_2

    :cond_6
    add-int/lit8 v7, v7, -0x4

    :cond_7
    :goto_2
    if-eq v7, v2, :cond_b

    if-ne v7, v5, :cond_8

    goto :goto_4

    :cond_8
    if-eq v1, v2, :cond_a

    if-lt v7, v3, :cond_9

    const/4 p0, 0x5

    if-gt v7, p0, :cond_9

    goto :goto_3

    :cond_9
    const/16 p0, 0x1e

    iput p0, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->numSubbands:I

    goto :goto_5

    :cond_a
    :goto_3
    const/16 p0, 0x1b

    iput p0, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->numSubbands:I

    goto :goto_5

    :cond_b
    :goto_4
    if-ne v1, v5, :cond_c

    const/16 p0, 0xc

    iput p0, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->numSubbands:I

    goto :goto_5

    :cond_c
    const/16 p0, 0x8

    iput p0, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->numSubbands:I

    :goto_5
    iget p0, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->intensityStereoBound:I

    iget v1, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->numSubbands:I

    if-le p0, v1, :cond_d

    iput v1, v0, Lorg/jcodec/codecs/mpa/MpaHeader;->intensityStereoBound:I

    :cond_d
    invoke-static {v0}, Lorg/jcodec/codecs/mpa/MpaHeader;->calculateFramesize(Lorg/jcodec/codecs/mpa/MpaHeader;)V

    return-object v0

    :cond_e
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
