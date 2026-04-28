.class public Lorg/jcodec/codecs/raw/V210Decoder;
.super Ljava/lang/Object;
.source "V210Decoder.java"


# instance fields
.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/jcodec/codecs/raw/V210Decoder;->width:I

    iput p2, p0, Lorg/jcodec/codecs/raw/V210Decoder;->height:I

    return-void
.end method

.method private to8Bit(I)B
    .locals 0

    add-int/lit8 p1, p1, 0x2

    shr-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x80

    int-to-byte p1, p1

    return p1
.end method


# virtual methods
.method public decode([B)Lorg/jcodec/common/model/Picture;
    .locals 7

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object p1

    iget v0, p0, Lorg/jcodec/codecs/raw/V210Decoder;->width:I

    iget v1, p0, Lorg/jcodec/codecs/raw/V210Decoder;->height:I

    mul-int v0, v0, v1

    new-array v0, v0, [B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget v1, p0, Lorg/jcodec/codecs/raw/V210Decoder;->width:I

    iget v2, p0, Lorg/jcodec/codecs/raw/V210Decoder;->height:I

    mul-int v1, v1, v2

    const/4 v2, 0x2

    div-int/2addr v1, v2

    new-array v1, v1, [B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget v3, p0, Lorg/jcodec/codecs/raw/V210Decoder;->width:I

    iget v4, p0, Lorg/jcodec/codecs/raw/V210Decoder;->height:I

    mul-int v3, v3, v4

    div-int/2addr v3, v2

    new-array v3, v3, [B

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    :goto_0
    invoke-virtual {p1}, Ljava/nio/IntBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p1}, Ljava/nio/IntBuffer;->get()I

    move-result v4

    shr-int/lit8 v5, v4, 0x14

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v5, v4, 0xa

    and-int/lit16 v5, v5, 0x3ff

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/lit16 v4, v4, 0x3ff

    invoke-direct {p0, v4}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v4

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/IntBuffer;->get()I

    move-result v4

    and-int/lit16 v5, v4, 0x3ff

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v5, v4, 0x14

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v4, v4, 0xa

    and-int/lit16 v4, v4, 0x3ff

    invoke-direct {p0, v4}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v4

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/IntBuffer;->get()I

    move-result v4

    shr-int/lit8 v5, v4, 0x14

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v5, v4, 0xa

    and-int/lit16 v5, v5, 0x3ff

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/lit16 v4, v4, 0x3ff

    invoke-direct {p0, v4}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/IntBuffer;->get()I

    move-result v4

    and-int/lit16 v5, v4, 0x3ff

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v5, v4, 0x14

    invoke-direct {p0, v5}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    shr-int/lit8 v4, v4, 0xa

    and-int/lit16 v4, v4, 0x3ff

    invoke-direct {p0, v4}, Lorg/jcodec/codecs/raw/V210Decoder;->to8Bit(I)B

    move-result v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto/16 :goto_0

    :cond_0
    iget p1, p0, Lorg/jcodec/codecs/raw/V210Decoder;->width:I

    iget v4, p0, Lorg/jcodec/codecs/raw/V210Decoder;->height:I

    const/4 v5, 0x3

    new-array v5, v5, [[B

    const/4 v6, 0x0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    aput-object v1, v5, v0

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    aput-object v0, v5, v2

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {p1, v4, v5, v0}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    return-object p1
.end method
