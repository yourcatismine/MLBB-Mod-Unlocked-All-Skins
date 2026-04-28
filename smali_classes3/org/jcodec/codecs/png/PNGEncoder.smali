.class public Lorg/jcodec/codecs/png/PNGEncoder;
.super Lorg/jcodec/common/VideoEncoder;
.source "PNGEncoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/png/PNGEncoder$IHDR;
    }
.end annotation


# static fields
.field private static final PNGSIG:J = -0x76afb1b8f2f5e5f6L

.field private static final PNG_COLOR_MASK_COLOR:I = 0x2

.field private static final TAG_IDAT:I = 0x49444154

.field private static final TAG_IEND:I = 0x49454e44

.field private static final TAG_IHDR:I = 0x49484452


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lorg/jcodec/common/VideoEncoder;-><init>()V

    return-void
.end method

.method private static crc32(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I
    .locals 0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/zip/CRC32;->update([B)V

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p0

    long-to-int p1, p0

    return p1
.end method


# virtual methods
.method public encodeFrame(Lorg/jcodec/common/model/Picture;Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoEncoder$EncodedFrame;
    .locals 17

    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    const-wide v1, -0x76afb1b8f2f5e5f6L    # -8.091055181950927E-264

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    new-instance v1, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;-><init>(Lorg/jcodec/codecs/png/PNGEncoder$1;)V

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->access$102(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;I)I

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v2

    invoke-static {v1, v2}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->access$202(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;I)I

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->access$302(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;B)B

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->access$402(Lorg/jcodec/codecs/png/PNGEncoder$IHDR;B)B

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    const v3, 0x49484452

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Lorg/jcodec/codecs/png/PNGEncoder$IHDR;->write(Ljava/nio/ByteBuffer;)V

    invoke-static {v2, v0}, Lorg/jcodec/codecs/png/PNGEncoder;->crc32(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    new-instance v1, Ljava/util/zip/Deflater;

    invoke-direct {v1}, Ljava/util/zip/Deflater;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v2

    mul-int/lit8 v2, v2, 0x3

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [B

    const/4 v4, 0x0

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Lorg/jcodec/common/model/Picture;->getPlaneData(I)[B

    move-result-object v6

    const v7, 0x8000

    new-array v8, v7, [B

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getWidth()I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v10

    sub-int/2addr v9, v10

    mul-int/lit8 v9, v9, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x0

    const v12, 0x8000

    const/4 v13, 0x0

    :goto_0
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v14

    add-int/2addr v14, v3

    const v15, 0x49444154    # 803861.25f

    if-ge v10, v14, :cond_5

    :cond_0
    :goto_1
    invoke-virtual {v1, v8, v11, v12}, Ljava/util/zip/Deflater;->deflate([BII)I

    move-result v14

    if-lez v14, :cond_1

    add-int/2addr v11, v14

    sub-int/2addr v12, v14

    if-nez v12, :cond_0

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v8, v4, v11}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    invoke-static {v12, v0}, Lorg/jcodec/codecs/png/PNGEncoder;->crc32(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I

    move-result v11

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v11, 0x0

    const v12, 0x8000

    goto :goto_1

    :cond_1
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v14

    if-lt v10, v14, :cond_2

    goto :goto_3

    :cond_2
    aput-byte v4, v2, v4

    const/4 v14, 0x1

    :goto_2
    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v15

    mul-int/lit8 v15, v15, 0x3

    if-gt v14, v15, :cond_3

    aget-byte v15, v6, v13

    add-int/lit16 v15, v15, 0x80

    int-to-byte v15, v15

    aput-byte v15, v2, v14

    add-int/lit8 v15, v14, 0x1

    add-int/lit8 v16, v13, 0x1

    aget-byte v7, v6, v16

    add-int/lit16 v7, v7, 0x80

    int-to-byte v7, v7

    aput-byte v7, v2, v15

    add-int/lit8 v7, v14, 0x2

    add-int/lit8 v15, v13, 0x2

    aget-byte v15, v6, v15

    add-int/lit16 v15, v15, 0x80

    int-to-byte v15, v15

    aput-byte v15, v2, v7

    add-int/lit8 v14, v14, 0x3

    add-int/lit8 v13, v13, 0x3

    const v7, 0x8000

    goto :goto_2

    :cond_3
    add-int/2addr v13, v9

    invoke-virtual {v1, v2}, Ljava/util/zip/Deflater;->setInput([B)V

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result v7

    sub-int/2addr v7, v3

    if-lt v10, v7, :cond_4

    invoke-virtual {v1}, Ljava/util/zip/Deflater;->finish()V

    :cond_4
    add-int/lit8 v10, v10, 0x1

    const v7, 0x8000

    goto :goto_0

    :cond_5
    :goto_3
    if-lez v11, :cond_6

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v15}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v8, v4, v11}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    invoke-static {v1, v0}, Lorg/jcodec/codecs/png/PNGEncoder;->crc32(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :cond_6
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const v1, 0x49454e44    # 808164.25f

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const v1, -0x51bd9f7e

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    new-instance v1, Lorg/jcodec/common/VideoEncoder$EncodedFrame;

    invoke-direct {v1, v0, v3}, Lorg/jcodec/common/VideoEncoder$EncodedFrame;-><init>(Ljava/nio/ByteBuffer;Z)V

    return-object v1
.end method

.method public estimateBufferSize(Lorg/jcodec/common/model/Picture;)I
    .locals 1

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedWidth()I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->getCroppedHeight()I

    move-result p1

    mul-int v0, v0, p1

    mul-int/lit8 v0, v0, 0x4

    return v0
.end method

.method public getSupportedColorSpaces()[Lorg/jcodec/common/model/ColorSpace;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/jcodec/common/model/ColorSpace;

    const/4 v1, 0x0

    sget-object v2, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    aput-object v2, v0, v1

    return-object v0
.end method
