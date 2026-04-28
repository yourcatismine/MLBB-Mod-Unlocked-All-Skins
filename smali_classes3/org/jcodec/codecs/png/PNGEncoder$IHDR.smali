.class Lorg/jcodec/codecs/png/PNGEncoder$IHDR;
.super Ljava/lang/Object;
.source "PNGEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/png/PNGEncoder;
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

.method synthetic constructor <init>(Lorg/jcodec/codecs/png/PNGEncoder$1;)V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;-><init>()V

    return-void
.end method

.method static synthetic access$102(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;I)I
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->width:I

    return p1
.end method

.method static synthetic access$202(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;I)I
    .locals 0

    iput p1, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->height:I

    return p1
.end method

.method static synthetic access$302(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;B)B
    .locals 0

    iput-byte p1, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->bitDepth:B

    return p1
.end method

.method static synthetic access$402(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;B)B
    .locals 0

    iput-byte p1, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->colorType:B

    return p1
.end method


# virtual methods
.method public write(Ljava/nio/ByteBuffer;)V
    .locals 1

    iget v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->width:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->height:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->bitDepth:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->colorType:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->compressionType:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->filterType:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget-byte v0, p0, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->interlaceType:B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method
