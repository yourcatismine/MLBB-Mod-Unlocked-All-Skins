.class Lorg/jcodec/codecs/png/PNGDecoder$IHDR;
.super Ljava/lang/Object;
.source "PNGDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/png/PNGDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IHDR"
.end annotation


# instance fields
.field private bitDepth:B

.field private colorType:B

.field private compressionType:B

.field private filterType:B

.field private height:I

.field private interlaceType:B

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/jcodec/codecs/png/PNGDecoder$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B
    .locals 0

    iget-byte p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->colorType:B

    return p0
.end method

.method static synthetic access$300(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->width:I

    return p0
.end method

.method static synthetic access$400(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I
    .locals 0

    iget p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->height:I

    return p0
.end method

.method static synthetic access$500(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B
    .locals 0

    iget-byte p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->interlaceType:B

    return p0
.end method


# virtual methods
.method public colorSpace()Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    return-object v0
.end method

.method public getBitsPerPixel()I
    .locals 2

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->bitDepth:B

    invoke-virtual {p0}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->getNBChannels()I

    move-result v1

    mul-int v0, v0, v1

    return v0
.end method

.method public getNBChannels()I
    .locals 3

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->colorType:B

    and-int/lit8 v1, v0, 0x3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    return v1
.end method

.method public parse(Ljava/nio/ByteBuffer;)V
    .locals 1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->width:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->height:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->bitDepth:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->colorType:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->compressionType:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->filterType:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->interlaceType:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    return-void
.end method

.method public rowSize()I
    .locals 2

    iget v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->width:I

    invoke-virtual {p0}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->getBitsPerPixel()I

    move-result v1

    mul-int v0, v0, v1

    add-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x3

    return v0
.end method
