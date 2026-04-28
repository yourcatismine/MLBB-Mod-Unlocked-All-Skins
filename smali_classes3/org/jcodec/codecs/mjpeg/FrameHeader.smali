.class public Lorg/jcodec/codecs/mjpeg/FrameHeader;
.super Ljava/lang/Object;
.source "FrameHeader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;
    }
.end annotation


# instance fields
.field bitsPerSample:I

.field components:[Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

.field headerLength:I

.field height:I

.field nComp:I

.field width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mjpeg/FrameHeader;
    .locals 5

    new-instance v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;

    invoke-direct {v0}, Lorg/jcodec/codecs/mjpeg/FrameHeader;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const v2, 0xffff

    and-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->headerLength:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    iput v1, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->bitsPerSample:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->height:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->width:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    iput v1, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->nComp:I

    new-array v1, v1, [Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

    iput-object v1, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->components:[Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

    const/4 v1, 0x0

    :goto_0
    iget-object v2, v0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->components:[Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    new-instance v3, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

    invoke-direct {v3}, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;-><init>()V

    aput-object v3, v2, v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, v3, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;->index:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v4, v2, 0xf0

    ushr-int/lit8 v4, v4, 0x4

    iput v4, v3, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;->subH:I

    and-int/lit8 v2, v2, 0xf

    iput v2, v3, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;->subV:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, v3, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;->quantTable:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public getHmax()I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->components:[Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

    array-length v3, v2

    if-ge v0, v3, :cond_0

    aget-object v2, v2, v0

    iget v2, v2, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;->subH:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public getVmax()I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/jcodec/codecs/mjpeg/FrameHeader;->components:[Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;

    array-length v3, v2

    if-ge v0, v3, :cond_0

    aget-object v2, v2, v0

    iget v2, v2, Lorg/jcodec/codecs/mjpeg/FrameHeader$Component;->subV:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method
