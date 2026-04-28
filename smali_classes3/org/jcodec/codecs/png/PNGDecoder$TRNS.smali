.class public Lorg/jcodec/codecs/png/PNGDecoder$TRNS;
.super Ljava/lang/Object;
.source "PNGDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/codecs/png/PNGDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TRNS"
.end annotation


# instance fields
.field private alphaB:B

.field private alphaG:B

.field private alphaGrey:B

.field private alphaPal:[B

.field private alphaR:B

.field private colorType:I


# direct methods
.method public constructor <init>(B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->colorType:I

    return-void
.end method

.method static synthetic access$1000(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B
    .locals 0

    iget-byte p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaB:B

    return p0
.end method

.method static synthetic access$1100(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B
    .locals 0

    iget-byte p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaGrey:B

    return p0
.end method

.method static synthetic access$700(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)[B
    .locals 0

    iget-object p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaPal:[B

    return-object p0
.end method

.method static synthetic access$800(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B
    .locals 0

    iget-byte p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaR:B

    return p0
.end method

.method static synthetic access$900(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B
    .locals 0

    iget-byte p0, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaG:B

    return p0
.end method


# virtual methods
.method public parse(Ljava/nio/ByteBuffer;I)V
    .locals 3

    iget v0, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->colorType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/16 v0, 0x100

    new-array v1, v0, [B

    iput-object v1, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaPal:[B

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, p2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    :goto_0
    if-ge p2, v0, :cond_2

    iget-object v1, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaPal:[B

    const/4 v2, -0x1

    aput-byte v2, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    iput-byte p2, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaGrey:B

    goto :goto_1

    :cond_1
    const/4 p2, 0x2

    if-ne v0, p2, :cond_2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    iput-byte p2, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaR:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    iput-byte p2, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaG:B

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p2

    iput-byte p2, p0, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->alphaG:B

    :cond_2
    :goto_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    return-void
.end method
