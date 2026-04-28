.class public Lorg/jcodec/codecs/mpeg12/MPEGDecoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "MPEGDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;
    }
.end annotation


# instance fields
.field protected gh:Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;

.field private refFields:[Lorg/jcodec/common/model/Picture;

.field private refFrames:[Lorg/jcodec/common/model/Picture;

.field protected sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [Lorg/jcodec/common/model/Picture;

    iput-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    new-array v0, v0, [Lorg/jcodec/common/model/Picture;

    iput-object v0, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFields:[Lorg/jcodec/common/model/Picture;

    return-void
.end method

.method private static final avgPred([[I[[I)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    const/4 v2, 0x0

    :goto_1
    aget-object v3, p0, v1

    array-length v4, v3

    if-ge v2, v4, :cond_0

    aget v4, v3, v2

    aget-object v5, p1, v1

    aget v6, v5, v2

    add-int/2addr v4, v6

    add-int/lit8 v4, v4, 0x1

    shr-int/lit8 v4, v4, 0x1

    aput v4, v3, v2

    add-int/lit8 v4, v2, 0x1

    aget v6, v3, v4

    aget v7, v5, v4

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v6, v6, 0x1

    aput v6, v3, v4

    add-int/lit8 v4, v2, 0x2

    aget v6, v3, v4

    aget v7, v5, v4

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v6, v6, 0x1

    aput v6, v3, v4

    add-int/lit8 v4, v2, 0x3

    aget v6, v3, v4

    aget v5, v5, v4

    add-int/2addr v6, v5

    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v5, v6, 0x1

    aput v5, v3, v4

    add-int/lit8 v2, v2, 0x4

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static final buildPred([[I[[I)[[I
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-static {p0, p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->avgPred([[I[[I)V

    return-object p0

    :cond_0
    if-eqz p0, :cond_1

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    return-object p1

    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Omited pred _in B-frames --> invalid"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected static final clip(I)I
    .locals 1

    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    const/16 p0, 0xff

    :cond_1
    :goto_0
    return p0
.end method

.method protected static final clipTo8Bit(I)B
    .locals 1

    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    const/16 p0, 0xff

    :cond_1
    :goto_0
    add-int/lit8 p0, p0, -0x80

    int-to-byte p0, p0

    return p0
.end method

.method private copyAndCreateIfNeeded(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;
    .locals 1

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lorg/jcodec/common/model/Picture;->compatible(Lorg/jcodec/common/model/Picture;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lorg/jcodec/common/model/Picture;->createCompatible()Lorg/jcodec/common/model/Picture;

    move-result-object p2

    :cond_1
    invoke-virtual {p2, p1}, Lorg/jcodec/common/model/Picture;->copyFrom(Lorg/jcodec/common/model/Picture;)V

    return-object p2
.end method

.method public static createMpegDecoder(I)Lorg/jcodec/codecs/mpeg12/MPEGDecoder;
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    new-instance p0, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb4x4;

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb4x4;-><init>()V

    return-object p0

    :cond_0
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1

    new-instance p0, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/Mpeg2Thumb2x2;-><init>()V

    return-object p0

    :cond_1
    new-instance p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;

    invoke-direct {p0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;-><init>()V

    return-object p0
.end method

.method private doDecodeSlice(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;[[BIILjava/nio/ByteBuffer;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    invoke-virtual {p6, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit16 v3, v0, 0xff

    invoke-virtual {p6}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p6

    const/4 v0, 0x4

    invoke-virtual {p6, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    :try_start_0
    invoke-static {p6}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object v6

    move-object v1, p0

    move-object v2, p2

    move-object v4, p1

    move-object v5, p3

    move v7, p4

    move v8, p5

    invoke-virtual/range {v1 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->decodeSlice(Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;ILorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;[[BLorg/jcodec/common/io/BitReader;II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/RuntimeException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static getCodedHeight(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)I
    .locals 1

    iget-object v0, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_0

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget p0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    shr-int/2addr p0, p1

    add-int/lit8 p0, p0, 0xf

    and-int/lit8 p0, p0, -0x10

    shl-int/2addr p0, p1

    return p0
.end method

.method private getColor(I)Lorg/jcodec/common/model/ColorSpace;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV444:Lorg/jcodec/common/model/ColorSpace;

    return-object p1

    :cond_1
    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV422:Lorg/jcodec/common/model/ColorSpace;

    return-object p1

    :cond_2
    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    return-object p1
.end method

.method public static getPictureHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;
    .locals 0

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getRawPictureHeader(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object p0

    return-object p0
.end method

.method private static getRawPictureHeader(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 3

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->nextSegment(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    const/16 v2, 0x100

    if-ne v1, v2, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->nextSegment(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getSequenceHeader(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 3

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->nextSegment(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    const/16 v2, 0x1b3

    if-ne v1, v2, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->nextSegment(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getSequenceNumber(Ljava/nio/ByteBuffer;)I
    .locals 0

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getPictureHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget p0, p0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->temporal_reference:I

    return p0
.end method

.method public static final mpegSigned(Lorg/jcodec/common/io/BitReader;I)I
    .locals 1

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    add-int/lit8 v0, p1, -0x1

    ushr-int v0, p0, v0

    xor-int/lit8 v0, v0, 0x1

    add-int/2addr p0, v0

    shl-int p1, v0, p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private mvZero(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGPred;II[[I)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v10, p6

    iget v3, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v13, 0x2

    if-ne v3, v13, :cond_1

    iget-object v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v1, v12

    shl-int/lit8 v4, p4, 0x4

    shl-int/lit8 v5, p5, 0x4

    iget-object v1, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    move v11, v1

    :goto_0
    const/4 v6, 0x0

    move-object/from16 v1, p3

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v11

    move-object/from16 v7, p6

    invoke-virtual/range {v1 .. v7}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16NoMV(Lorg/jcodec/common/model/Picture;IIII[[I)V

    goto :goto_4

    :cond_1
    iget-object v3, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->lastPredB:Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    iget v3, v3, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_backward:I

    const/4 v14, 0x1

    if-ne v3, v14, :cond_3

    iget-object v3, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v4, v3, v12

    shl-int/lit8 v5, p4, 0x4

    shl-int/lit8 v6, p5, 0x4

    iget-object v3, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-nez v3, :cond_2

    const/4 v7, 0x3

    goto :goto_1

    :cond_2
    iget-object v3, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v3, v3, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    move v7, v3

    :goto_1
    const/4 v8, 0x1

    move-object/from16 v3, p3

    move-object/from16 v9, p6

    invoke-virtual/range {v3 .. v9}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16NoMV(Lorg/jcodec/common/model/Picture;IIII[[I)V

    new-array v3, v11, [[I

    aget-object v4, v10, v12

    array-length v4, v4

    new-array v4, v4, [I

    aput-object v4, v3, v12

    aget-object v4, v10, v14

    array-length v4, v4

    new-array v4, v4, [I

    aput-object v4, v3, v14

    aget-object v4, v10, v13

    array-length v4, v4

    new-array v4, v4, [I

    aput-object v4, v3, v13

    goto :goto_2

    :cond_3
    move-object v3, v10

    :goto_2
    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->lastPredB:Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_forward:I

    if-ne v1, v14, :cond_5

    iget-object v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v16, v1, v14

    shl-int/lit8 v17, p4, 0x4

    shl-int/lit8 v18, p5, 0x4

    iget-object v1, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-nez v1, :cond_4

    const/16 v19, 0x3

    goto :goto_3

    :cond_4
    iget-object v1, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v11, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    move/from16 v19, v11

    :goto_3
    const/16 v20, 0x0

    move-object/from16 v15, p3

    move-object/from16 v21, v3

    invoke-virtual/range {v15 .. v21}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predict16x16NoMV(Lorg/jcodec/common/model/Picture;IIII[[I)V

    if-eq v10, v3, :cond_5

    invoke-static {v10, v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->avgPred([[I[[I)V

    :cond_5
    :goto_4
    return-void
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 6

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_5

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->gotoNextMarker(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const/16 v3, 0x100

    if-eq v2, v3, :cond_4

    const/16 v4, 0x1b0

    if-lt v2, v4, :cond_2

    const/16 v5, 0x1b8

    if-gt v2, v5, :cond_2

    goto :goto_1

    :cond_2
    if-le v2, v3, :cond_3

    if-ge v2, v4, :cond_3

    mul-int/lit8 v1, v1, 0xa

    rsub-int/lit8 p0, v1, 0x14

    return p0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    mul-int/lit8 v1, v1, 0xa

    rsub-int/lit8 p0, v1, 0x32

    return p0

    :cond_5
    :goto_2
    return v0
.end method

.method protected static final quantInter(II)I
    .locals 0

    shl-int/lit8 p0, p0, 0x1

    add-int/lit8 p0, p0, 0x1

    mul-int p0, p0, p1

    shr-int/lit8 p0, p0, 0x5

    return p0
.end method

.method protected static final quantInterSigned(II)I
    .locals 0

    if-ltz p0, :cond_0

    invoke-static {p0, p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->quantInter(II)I

    move-result p0

    goto :goto_0

    :cond_0
    neg-int p0, p0

    invoke-static {p0, p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->quantInter(II)I

    move-result p0

    neg-int p0, p0

    :goto_0
    return p0
.end method

.method private final readCbPattern(Lorg/jcodec/common/io/BitReader;)I
    .locals 3

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCBP:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    shl-int/2addr v0, v2

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    :goto_0
    or-int/2addr p1, v0

    return p1

    :cond_1
    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    const/4 v1, 0x6

    shl-int/2addr v0, v1

    invoke-virtual {p1, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p1

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported chroma format: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    return v0
.end method

.method private readHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;
    .locals 5

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-static {v0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->nextSegment(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0xb3

    if-ne v3, v4, :cond_1

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    move-result-object v2

    iget-object v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    if-eqz v3, :cond_0

    invoke-virtual {v2, v3}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->copyExtensions(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;)V

    :cond_0
    iput-object v2, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    goto :goto_2

    :cond_1
    const/16 v4, 0xb8

    if-ne v3, v4, :cond_2

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;

    move-result-object v2

    iput-object v2, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->gh:Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;

    goto :goto_2

    :cond_2
    if-nez v3, :cond_3

    invoke-static {v2}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object v1

    goto :goto_2

    :cond_3
    const/16 v4, 0xb5

    if-ne v3, v4, :cond_6

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    shr-int/lit8 v3, v4, 0x4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_5

    const/4 v4, 0x5

    if-eq v3, v4, :cond_5

    const/4 v4, 0x2

    if-ne v3, v4, :cond_4

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-static {v2, v1, v3}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->readExtension(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;)V

    goto :goto_2

    :cond_5
    :goto_1
    iget-object v3, p0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-static {v2, v3}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->readExtension(Ljava/nio/ByteBuffer;Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;)V

    goto :goto_2

    :cond_6
    const/16 v2, 0xb2

    if-ne v3, v2, :cond_7

    :goto_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_7
    return-object v1
.end method

.method private resetDCPredictors(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)V
    .locals 4

    iget-object v0, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->intra_dc_precision:I

    add-int/lit8 p2, p2, 0x7

    shl-int p2, v1, p2

    goto :goto_0

    :cond_0
    const/16 p2, 0x80

    :goto_0
    iget-object v0, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->intra_dc_predictor:[I

    iget-object v2, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->intra_dc_predictor:[I

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->intra_dc_predictor:[I

    const/4 v3, 0x2

    aput p2, p1, v3

    aput p2, v2, v1

    const/4 p1, 0x0

    aput p2, v0, p1

    return-void
.end method

.method public static final toSigned(II)I
    .locals 0

    shl-int/lit8 p1, p1, 0x1f

    shr-int/lit8 p1, p1, 0x1f

    xor-int/2addr p0, p1

    sub-int/2addr p0, p1

    return p0
.end method

.method public static final twosSigned(Lorg/jcodec/common/io/BitReader;I)I
    .locals 1

    rsub-int/lit8 v0, p1, 0x20

    invoke-virtual {p0, p1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p0

    shl-int/2addr p0, v0

    shr-int/2addr p0, v0

    return p0
.end method

.method private zigzag([I[I)[I
    .locals 3

    const/16 v0, 0x40

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    aget v2, p2, v1

    aget v2, p1, v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method protected blockInter(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;[I[III[I)V
    .locals 4

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCoeff0:Lorg/jcodec/common/io/VLC;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v0, :cond_0

    invoke-virtual {p1, v2}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v0

    if-ne v0, v2, :cond_0

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    aget v0, p7, v1

    mul-int v0, v0, p6

    invoke-static {v2, v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->quantInter(II)I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->toSigned(II)I

    move-result v0

    invoke-static {p3, v0}, Lorg/jcodec/common/dct/SparseIDCT;->start([II)V

    goto :goto_0

    :cond_0
    invoke-static {p3, v1}, Lorg/jcodec/common/dct/SparseIDCT;->start([II)V

    const/4 v1, -0x1

    :goto_0
    const/16 v0, 0x40

    if-ge v1, v0, :cond_3

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    const/16 v3, 0x800

    if-ne v0, v3, :cond_1

    goto :goto_2

    :cond_1
    const/16 v3, 0x801

    if-ne v0, v3, :cond_2

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    add-int/2addr v0, v2

    add-int/2addr v1, v0

    invoke-static {p1, p5}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->twosSigned(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    aget v3, p7, v1

    mul-int v3, v3, p6

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->quantInterSigned(II)I

    move-result v0

    goto :goto_1

    :cond_2
    shr-int/lit8 v3, v0, 0x6

    add-int/2addr v3, v2

    add-int/2addr v1, v3

    and-int/lit8 v0, v0, 0x3f

    aget v3, p7, v1

    mul-int v3, v3, p6

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->quantInter(II)I

    move-result v0

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v3

    invoke-static {v0, v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->toSigned(II)I

    move-result v0

    :goto_1
    aget v3, p4, v1

    invoke-static {p3, v3, v0}, Lorg/jcodec/common/dct/SparseIDCT;->coeff([III)V

    goto :goto_0

    :cond_3
    :goto_2
    invoke-static {p3}, Lorg/jcodec/common/dct/SparseIDCT;->finish([I)V

    return-void
.end method

.method protected blockIntra(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;[I[II[IIII[I)V
    .locals 3

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_TO_CC:[I

    aget p5, v0, p5

    if-nez p5, :cond_0

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDCSizeLuma:Lorg/jcodec/common/io/VLC;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcDCSizeChroma:Lorg/jcodec/common/io/VLC;

    :goto_0
    invoke-virtual {v0, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1, v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->mpegSigned(Lorg/jcodec/common/io/BitReader;I)I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    aget v2, p4, p5

    add-int/2addr v2, v0

    aput v2, p4, p5

    mul-int v2, v2, p8

    invoke-static {p3, v2}, Lorg/jcodec/common/dct/SparseIDCT;->start([II)V

    :goto_2
    const/16 p4, 0x40

    if-ge v1, p4, :cond_5

    invoke-virtual {p2, p1}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result p4

    const/16 p5, 0x800

    if-ne p4, p5, :cond_2

    goto :goto_4

    :cond_2
    const/16 p5, 0x801

    if-ne p4, p5, :cond_4

    const/4 p4, 0x6

    invoke-virtual {p1, p4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result p4

    add-int/lit8 p4, p4, 0x1

    add-int/2addr v1, p4

    invoke-static {p1, p7}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->twosSigned(Lorg/jcodec/common/io/BitReader;I)I

    move-result p4

    mul-int p4, p4, p9

    aget p5, p10, v1

    mul-int p4, p4, p5

    if-ltz p4, :cond_3

    shr-int/lit8 p4, p4, 0x4

    goto :goto_3

    :cond_3
    neg-int p4, p4

    shr-int/lit8 p4, p4, 0x4

    neg-int p4, p4

    goto :goto_3

    :cond_4
    shr-int/lit8 p5, p4, 0x6

    add-int/lit8 p5, p5, 0x1

    add-int/2addr v1, p5

    and-int/lit8 p4, p4, 0x3f

    mul-int p4, p4, p9

    aget p5, p10, v1

    mul-int p4, p4, p5

    shr-int/lit8 p4, p4, 0x4

    invoke-virtual {p1}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result p5

    invoke-static {p4, p5}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->toSigned(II)I

    move-result p4

    :goto_3
    aget p5, p6, v1

    invoke-static {p3, p5, p4}, Lorg/jcodec/common/dct/SparseIDCT;->coeff([III)V

    goto :goto_2

    :cond_5
    :goto_4
    invoke-static {p3}, Lorg/jcodec/common/dct/SparseIDCT;->finish([I)V

    return-void
.end method

.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 20

    move-object/from16 v7, p0

    invoke-direct/range {p0 .. p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->readHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object v8

    iget-object v0, v7, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    const/4 v9, 0x0

    aget-object v0, v0, v9

    const/4 v10, 0x1

    if-nez v0, :cond_0

    iget v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-gt v0, v10, :cond_1

    :cond_0
    iget-object v0, v7, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v0, v0, v10

    const/4 v11, 0x2

    if-nez v0, :cond_3

    iget v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-le v0, v11, :cond_3

    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not enough references to decode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v2, v10, :cond_2

    const-string v2, "P"

    goto :goto_0

    :cond_2
    const-string v2, "B"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " frame"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    iget-object v0, v7, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-virtual {v7, v0, v8}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->initContext(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;

    move-result-object v1

    new-instance v6, Lorg/jcodec/common/model/Picture;

    iget v13, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    iget v14, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    const/16 v16, 0x0

    move-object/from16 v0, v16

    check-cast v0, [[B

    iget-object v0, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->color:Lorg/jcodec/common/model/ColorSpace;

    const/16 v18, 0x0

    new-instance v2, Lorg/jcodec/common/model/Rect;

    iget v3, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picWidth:I

    iget v4, v1, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picHeight:I

    invoke-direct {v2, v9, v9, v3, v4}, Lorg/jcodec/common/model/Rect;-><init>(IIII)V

    move-object v12, v6

    move-object/from16 v15, p2

    move-object/from16 v17, v0

    move-object/from16 v19, v2

    invoke-direct/range {v12 .. v19}, Lorg/jcodec/common/model/Picture;-><init>(II[[B[[BLorg/jcodec/common/model/ColorSpace;ILorg/jcodec/common/model/Rect;)V

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_4

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_4

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    add-int/lit8 v5, v0, -0x1

    const/4 v12, 0x1

    move-object/from16 v0, p0

    move-object v2, v8

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v13, v6

    move v6, v12

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->decodePicture(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Ljava/nio/ByteBuffer;[[BII)Lorg/jcodec/common/model/Picture;

    invoke-direct/range {p0 .. p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->readHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object v8

    iget-object v0, v7, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-virtual {v7, v0, v8}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->initContext(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;

    move-result-object v1

    iget-object v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    add-int/lit8 v5, v0, -0x1

    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object v2, v8

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->decodePicture(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Ljava/nio/ByteBuffer;[[BII)Lorg/jcodec/common/model/Picture;

    goto :goto_1

    :cond_4
    move-object v13, v6

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object v2, v8

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-virtual/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->decodePicture(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Ljava/nio/ByteBuffer;[[BII)Lorg/jcodec/common/model/Picture;

    :goto_1
    iget v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-eq v0, v10, :cond_5

    iget v0, v8, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v0, v11, :cond_6

    :cond_5
    iget-object v0, v7, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v1, v0, v10

    aget-object v2, v0, v9

    aput-object v2, v0, v10

    invoke-direct {v7, v13, v1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->copyAndCreateIfNeeded(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;

    move-result-object v1

    aput-object v1, v0, v9

    :cond_6
    return-object v13
.end method

.method public decodeMacroblock(Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;I[I[[BILorg/jcodec/common/io/BitReader;IILorg/jcodec/codecs/mpeg12/MPEGPred;)I
    .locals 34

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p7

    move/from16 v0, p3

    :goto_0
    const/16 v1, 0xb

    invoke-virtual {v14, v1}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v2

    const/16 v15, 0x8

    if-ne v2, v15, :cond_0

    invoke-virtual {v14, v1}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    add-int/lit8 v0, v0, 0x21

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcAddressIncrement:Lorg/jcodec/common/io/VLC;

    invoke-virtual {v1, v14}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v1

    const/4 v10, 0x1

    add-int/2addr v1, v10

    add-int v9, v0, v1

    iget-object v0, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    if-eqz v0, :cond_1

    iget-object v0, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    move v8, v0

    goto :goto_1

    :cond_1
    const/4 v8, 0x1

    :goto_1
    add-int/lit8 v0, p3, 0x1

    move v7, v0

    :goto_2
    const/16 v6, 0x100

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/16 v16, 0x0

    if-ge v7, v9, :cond_3

    new-array v5, v5, [[I

    new-array v0, v6, [I

    aput-object v0, v5, v16

    add-int/lit8 v0, v8, 0x5

    shl-int v0, v10, v0

    new-array v1, v0, [I

    aput-object v1, v5, v10

    new-array v0, v0, [I

    aput-object v0, v5, v4

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbWidth:I

    rem-int v16, v7, v0

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbWidth:I

    div-int v17, v7, v0

    iget v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v0, v4, :cond_2

    invoke-virtual/range {p10 .. p10}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->reset()V

    :cond_2
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    move-object/from16 v3, p10

    move/from16 v4, v16

    move-object/from16 v18, v5

    move/from16 v5, v17

    move-object/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->mvZero(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGPred;II[[I)V

    iget v6, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    shr-int v19, v0, p9

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p5

    move/from16 v3, p6

    move v4, v8

    move/from16 v5, v16

    move/from16 v16, v6

    move/from16 v6, v17

    move/from16 v17, v7

    move/from16 v7, v16

    move v15, v8

    move/from16 v8, v19

    move/from16 v19, v9

    move/from16 v9, p8

    move/from16 v20, v15

    const/4 v15, 0x1

    move/from16 v10, p9

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->put([[I[[BIIIIIIII)V

    add-int/lit8 v7, v17, 0x1

    move/from16 v9, v19

    move/from16 v8, v20

    const/4 v10, 0x1

    const/16 v15, 0x8

    goto :goto_2

    :cond_3
    move/from16 v20, v8

    move/from16 v19, v9

    const/4 v15, 0x1

    iget v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    invoke-static {v0, v1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->vlcMBType(ILorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;)Lorg/jcodec/common/io/VLC;

    move-result-object v0

    iget v1, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    iget-object v2, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v2, v2, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    invoke-static {v1, v2}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->mbTypeVal(ILorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;)[Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    move-result-object v1

    invoke-virtual {v0, v14}, Lorg/jcodec/common/io/VLC;->readVLC(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    aget-object v10, v1, v0

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    if-ne v0, v15, :cond_4

    sub-int v9, v19, p3

    if-le v9, v15, :cond_5

    :cond_4
    invoke-direct {v11, v13, v12}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->resetDCPredictors(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)V

    :cond_5
    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->spatial_temporal_weight_code_flag:I

    if-ne v0, v15, :cond_6

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureSpatialScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    if-eqz v0, :cond_6

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureSpatialScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->spatial_temporal_weight_code_table_index:I

    if-eqz v0, :cond_6

    invoke-virtual {v14, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    move v9, v0

    goto :goto_3

    :cond_6
    const/4 v9, 0x0

    :goto_3
    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_forward:I

    if-nez v0, :cond_8

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_backward:I

    if-eqz v0, :cond_7

    goto :goto_4

    :cond_7
    const/4 v0, -0x1

    const/16 v17, -0x1

    goto :goto_6

    :cond_8
    :goto_4
    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_a

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    if-ne v0, v5, :cond_9

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->frame_pred_frame_dct:I

    if-ne v0, v15, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {v14, v4}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    move/from16 v17, v0

    goto :goto_6

    :cond_a
    :goto_5
    const/16 v17, 0x2

    :goto_6
    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_c

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    if-ne v0, v5, :cond_c

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->frame_pred_frame_dct:I

    if-nez v0, :cond_c

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    if-nez v0, :cond_b

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_pattern:I

    if-eqz v0, :cond_c

    :cond_b
    invoke-virtual/range {p7 .. p7}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    move/from16 v21, v0

    goto :goto_7

    :cond_c
    const/16 v21, 0x0

    :goto_7
    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_quant:I

    if-eqz v0, :cond_d

    const/4 v0, 0x5

    invoke-virtual {v14, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v0

    aput v0, p4, v16

    :cond_d
    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_e

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->concealment_motion_vectors:I

    if-eqz v0, :cond_e

    const/16 v22, 0x1

    goto :goto_8

    :cond_e
    const/16 v22, 0x0

    :goto_8
    const/16 v23, 0x0

    move-object/from16 v0, v23

    check-cast v0, [[I

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbWidth:I

    rem-int v24, v19, v0

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbWidth:I

    div-int v25, v19, v0

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    if-ne v0, v15, :cond_10

    if-eqz v22, :cond_f

    goto/16 :goto_c

    :cond_f
    invoke-virtual/range {p10 .. p10}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->reset()V

    goto/16 :goto_c

    :cond_10
    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_forward:I

    if-eqz v0, :cond_15

    iget v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v0, v4, :cond_11

    const/4 v0, 0x0

    goto :goto_9

    :cond_11
    const/4 v0, 0x1

    :goto_9
    new-array v8, v5, [[I

    new-array v1, v6, [I

    aput-object v1, v8, v16

    add-int/lit8 v1, v20, 0x5

    shl-int v1, v15, v1

    new-array v2, v1, [I

    aput-object v2, v8, v15

    new-array v1, v1, [I

    aput-object v1, v8, v4

    iget-object v1, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v1, :cond_14

    iget-object v1, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    if-ne v1, v5, :cond_12

    goto :goto_a

    :cond_12
    iget v1, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v1, v4, :cond_13

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFields:[Lorg/jcodec/common/model/Picture;

    shl-int/lit8 v2, v24, 0x4

    shl-int/lit8 v3, v25, 0x4

    const/4 v7, 0x0

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    add-int/lit8 v26, v0, -0x1

    move-object/from16 v0, p10

    const/4 v15, 0x2

    move-object v4, v8

    move-object/from16 v5, p7

    move/from16 v6, v17

    move-object/from16 v30, v8

    move/from16 v8, v26

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictInField([Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V

    goto :goto_b

    :cond_13
    move-object/from16 v30, v8

    const/4 v15, 0x2

    new-array v1, v15, [Lorg/jcodec/common/model/Picture;

    iget-object v2, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v3, v2, v0

    aput-object v3, v1, v16

    aget-object v0, v2, v0

    const/4 v2, 0x1

    aput-object v0, v1, v2

    shl-int/lit8 v3, v24, 0x4

    shl-int/lit8 v4, v25, 0x4

    const/4 v7, 0x0

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    add-int/lit8 v8, v0, -0x1

    move-object/from16 v0, p10

    move v2, v3

    move v3, v4

    move-object/from16 v4, v30

    move-object/from16 v5, p7

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictInField([Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V

    goto :goto_b

    :cond_14
    :goto_a
    move-object/from16 v30, v8

    const/4 v15, 0x2

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v1, v1, v0

    shl-int/lit8 v2, v24, 0x4

    shl-int/lit8 v3, v25, 0x4

    const/4 v7, 0x0

    move-object/from16 v0, p10

    move-object/from16 v4, v30

    move-object/from16 v5, p7

    move/from16 v6, v17

    move v8, v9

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictInFrame(Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V

    :goto_b
    move-object/from16 v7, v30

    const/4 v8, 0x3

    const/16 v15, 0x100

    goto :goto_d

    :cond_15
    const/4 v15, 0x2

    iget v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v0, v15, :cond_16

    const/4 v8, 0x3

    new-array v7, v8, [[I

    const/16 v6, 0x100

    new-array v0, v6, [I

    aput-object v0, v7, v16

    add-int/lit8 v0, v20, 0x5

    const/4 v1, 0x1

    shl-int v0, v1, v0

    new-array v2, v0, [I

    aput-object v2, v7, v1

    new-array v0, v0, [I

    aput-object v0, v7, v15

    invoke-virtual/range {p10 .. p10}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->reset()V

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    move-object/from16 v3, p10

    move/from16 v4, v24

    move/from16 v5, v25

    const/16 v15, 0x100

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->mvZero(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGPred;II[[I)V

    goto :goto_d

    :cond_16
    :goto_c
    const/4 v8, 0x3

    const/16 v15, 0x100

    move-object/from16 v7, v23

    :goto_d
    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_motion_backward:I

    if-eqz v0, :cond_19

    new-array v6, v8, [[I

    new-array v0, v15, [I

    aput-object v0, v6, v16

    add-int/lit8 v0, v20, 0x5

    const/4 v1, 0x1

    shl-int v0, v1, v0

    new-array v2, v0, [I

    aput-object v2, v6, v1

    new-array v0, v0, [I

    const/4 v1, 0x2

    aput-object v0, v6, v1

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_18

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    if-ne v0, v8, :cond_17

    goto :goto_e

    :cond_17
    new-array v2, v1, [Lorg/jcodec/common/model/Picture;

    iget-object v0, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v1, v0, v16

    aput-object v1, v2, v16

    aget-object v0, v0, v16

    const/4 v1, 0x1

    aput-object v0, v2, v1

    shl-int/lit8 v3, v24, 0x4

    shl-int/lit8 v4, v25, 0x4

    const/4 v9, 0x1

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    add-int/lit8 v23, v0, -0x1

    move-object/from16 v0, p10

    move-object v1, v2

    move v2, v3

    move v3, v4

    move-object v4, v6

    move-object/from16 v5, p7

    move-object/from16 v28, v6

    move/from16 v6, v17

    move-object/from16 v31, v7

    move v7, v9

    const/4 v9, 0x3

    move/from16 v8, v23

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictInField([Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V

    const/4 v15, 0x3

    goto :goto_f

    :cond_18
    :goto_e
    move-object/from16 v28, v6

    move-object/from16 v31, v7

    iget-object v0, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFrames:[Lorg/jcodec/common/model/Picture;

    aget-object v1, v0, v16

    shl-int/lit8 v2, v24, 0x4

    shl-int/lit8 v3, v25, 0x4

    const/4 v7, 0x1

    move-object/from16 v0, p10

    move-object/from16 v4, v28

    move-object/from16 v5, p7

    move/from16 v6, v17

    const/4 v15, 0x3

    move v8, v9

    invoke-virtual/range {v0 .. v8}, Lorg/jcodec/codecs/mpeg12/MPEGPred;->predictInFrame(Lorg/jcodec/common/model/Picture;II[[ILorg/jcodec/common/io/BitReader;III)V

    :goto_f
    move-object/from16 v0, v28

    goto :goto_10

    :cond_19
    move-object/from16 v31, v7

    const/4 v15, 0x3

    move-object/from16 v0, v23

    :goto_10
    iput-object v10, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->lastPredB:Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;

    iget v1, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1a

    new-array v0, v15, [[I

    const/16 v1, 0x100

    new-array v1, v1, [I

    aput-object v1, v0, v16

    add-int/lit8 v8, v20, 0x5

    shl-int v1, v2, v8

    new-array v3, v1, [I

    aput-object v3, v0, v2

    new-array v1, v1, [I

    const/4 v3, 0x2

    aput-object v1, v0, v3

    goto :goto_11

    :cond_1a
    move-object/from16 v7, v31

    invoke-static {v7, v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->buildPred([[I[[I)[[I

    move-result-object v0

    :goto_11
    move-object v15, v0

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    if-eqz v0, :cond_1b

    if-eqz v22, :cond_1b

    invoke-virtual/range {p7 .. p7}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v0

    invoke-static {v2, v0}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    :cond_1b
    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    if-ne v0, v2, :cond_1c

    const/16 v0, 0xfff

    goto :goto_12

    :cond_1c
    const/4 v0, 0x0

    :goto_12
    iget v1, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_pattern:I

    if-eqz v1, :cond_1d

    invoke-direct {v11, v14}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->readCbPattern(Lorg/jcodec/common/io/BitReader;)I

    move-result v0

    :cond_1d
    move/from16 v17, v0

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCoeff0:Lorg/jcodec/common/io/VLC;

    iget-object v1, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v1, :cond_1e

    iget v1, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1f

    iget-object v1, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->intra_vlc_format:I

    if-ne v1, v2, :cond_1f

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->vlcCoeff1:Lorg/jcodec/common/io/VLC;

    goto :goto_13

    :cond_1e
    const/4 v2, 0x1

    :cond_1f
    :goto_13
    move-object/from16 v22, v0

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_20

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->q_scale_type:I

    if-ne v0, v2, :cond_20

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->qScaleTab2:[I

    goto :goto_14

    :cond_20
    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->qScaleTab1:[I

    :goto_14
    aget v1, p4, v16

    aget v23, v0, v1

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_21

    iget-object v0, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->intra_dc_precision:I

    const/16 v18, 0x8

    shr-int v0, v18, v0

    move/from16 v28, v0

    goto :goto_15

    :cond_21
    const/16 v18, 0x8

    const/16 v28, 0x8

    :goto_15
    const/4 v4, 0x6

    move/from16 v9, v20

    const/4 v0, 0x1

    if-ne v9, v0, :cond_22

    const/4 v1, 0x0

    goto :goto_16

    :cond_22
    const/4 v1, 0x2

    if-ne v9, v1, :cond_23

    goto :goto_16

    :cond_23
    const/4 v1, 0x6

    :goto_16
    add-int/lit8 v8, v1, 0x6

    const/16 v1, 0x40

    new-array v7, v1, [I

    add-int/lit8 v1, v8, -0x1

    shl-int v1, v0, v1

    move/from16 v20, v1

    const/4 v6, 0x0

    :goto_17
    if-ge v6, v8, :cond_2b

    and-int v0, v17, v20

    if-nez v0, :cond_24

    move/from16 v31, v6

    move-object/from16 v29, v7

    move/from16 v27, v8

    move/from16 v32, v9

    move-object/from16 v33, v10

    const/16 v30, 0x1

    goto/16 :goto_1e

    :cond_24
    iget-object v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->qMats:[[I

    const/4 v1, 0x4

    if-lt v6, v1, :cond_25

    const/4 v1, 0x1

    goto :goto_18

    :cond_25
    const/4 v1, 0x0

    :goto_18
    iget v2, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    const/4 v5, 0x1

    shl-int/2addr v2, v5

    add-int/2addr v1, v2

    aget-object v26, v0, v1

    iget v0, v10, Lorg/jcodec/codecs/mpeg12/MPEGConst$MBType;->macroblock_intra:I

    const/16 v1, 0xc

    if-ne v0, v5, :cond_28

    iget-object v4, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->intra_dc_predictor:[I

    iget-object v3, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->scan:[I

    iget-object v0, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-virtual {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->hasExtensions()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->hasExtensions()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_19

    :cond_26
    const/16 v27, 0x8

    goto :goto_1a

    :cond_27
    :goto_19
    const/16 v27, 0xc

    :goto_1a
    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, v22

    move-object/from16 v29, v3

    move-object v3, v7

    const/16 v30, 0x1

    move v5, v6

    move/from16 v31, v6

    move-object/from16 v6, v29

    move-object/from16 v29, v7

    move/from16 v7, v27

    move/from16 v27, v8

    move/from16 v8, v28

    move/from16 v32, v9

    move/from16 v9, v23

    move-object/from16 v33, v10

    move-object/from16 v10, v26

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->blockIntra(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;[I[II[IIII[I)V

    goto :goto_1d

    :cond_28
    move/from16 v31, v6

    move-object/from16 v29, v7

    move/from16 v27, v8

    move/from16 v32, v9

    move-object/from16 v33, v10

    const/16 v30, 0x1

    iget-object v4, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->scan:[I

    iget-object v0, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    invoke-virtual {v0}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->hasExtensions()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->hasExtensions()Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_1b

    :cond_29
    const/16 v5, 0x8

    goto :goto_1c

    :cond_2a
    :goto_1b
    const/16 v5, 0xc

    :goto_1c
    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, v22

    move-object/from16 v3, v29

    move/from16 v6, v23

    move-object/from16 v7, v26

    invoke-virtual/range {v0 .. v7}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->blockInter(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/common/io/VLC;[I[III[I)V

    :goto_1d
    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_TO_CC:[I

    aget v0, v0, v31

    aget-object v2, v15, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v29

    move/from16 v3, v31

    move/from16 v4, v21

    move/from16 v5, v32

    invoke-virtual/range {v0 .. v5}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->mapBlock([I[IIII)V

    :goto_1e
    add-int/lit8 v6, v31, 0x1

    shr-int/lit8 v20, v20, 0x1

    move/from16 v8, v27

    move-object/from16 v7, v29

    move/from16 v9, v32

    move-object/from16 v10, v33

    goto/16 :goto_17

    :cond_2b
    move/from16 v32, v9

    iget v7, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    shr-int v8, v0, p9

    move-object/from16 v0, p0

    move-object v1, v15

    move-object/from16 v2, p5

    move/from16 v3, p6

    move/from16 v4, v32

    move/from16 v5, v24

    move/from16 v6, v25

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->put([[I[[BIIIIIIII)V

    return v19
.end method

.method public decodePicture(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Ljava/nio/ByteBuffer;[[BII)Lorg/jcodec/common/model/Picture;
    .locals 14

    move-object v8, p0

    move-object v0, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    iget v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    iget v2, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    mul-int v1, v1, v2

    array-length v2, v10

    const/4 v11, 0x3

    if-lt v2, v11, :cond_7

    const/4 v2, 0x0

    aget-object v2, v10, v2

    array-length v2, v2

    if-lt v2, v1, :cond_7

    const/4 v12, 0x1

    aget-object v2, v10, v12

    array-length v2, v2

    if-lt v2, v1, :cond_7

    const/4 v13, 0x2

    aget-object v2, v10, v13

    array-length v2, v2

    if-lt v2, v1, :cond_7

    :cond_0
    :goto_0
    :try_start_0
    invoke-static/range {p3 .. p3}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->nextSegment(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    if-lt v1, v12, :cond_1

    const/16 v2, 0xaf

    if-gt v1, v2, :cond_1

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v1 .. v7}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->doDecodeSlice(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;[[BIILjava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_1
    const/16 v2, 0xb3

    if-lt v1, v2, :cond_3

    const/16 v2, 0xb6

    if-eq v1, v2, :cond_3

    const/16 v2, 0xb7

    if-ne v1, v2, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected start code "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_1
    if-nez v1, :cond_0

    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    :cond_4
    iget v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    iget v2, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    iget-object v0, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->color:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v1, v2, v10, v0}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object v0

    iget v1, v9, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-eq v1, v12, :cond_5

    iget v1, v9, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    if-ne v1, v13, :cond_6

    :cond_5
    iget-object v1, v9, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v1, :cond_6

    iget-object v1, v9, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    if-eq v1, v11, :cond_6

    iget-object v1, v8, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFields:[Lorg/jcodec/common/model/Picture;

    iget-object v2, v9, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v2, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    sub-int/2addr v2, v12

    iget-object v3, v8, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->refFields:[Lorg/jcodec/common/model/Picture;

    iget-object v4, v9, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v4, v4, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->picture_structure:I

    sub-int/2addr v4, v12

    aget-object v3, v3, v4

    invoke-direct {p0, v0, v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->copyAndCreateIfNeeded(Lorg/jcodec/common/model/Picture;Lorg/jcodec/common/model/Picture;)Lorg/jcodec/common/model/Picture;

    move-result-object v3

    aput-object v3, v1, v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_7
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ByteBuffer too small to hold output picture ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method public decodeSlice(Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;ILorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;[[BLorg/jcodec/common/io/BitReader;II)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p3

    move-object/from16 v14, p5

    iget v15, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    invoke-direct {v11, v13, v12}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->resetDCPredictors(Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)V

    const/4 v10, 0x1

    add-int/lit8 v0, p2, -0x1

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    const/16 v2, 0xaf0

    const/4 v3, 0x7

    if-le v1, v2, :cond_0

    const/4 v1, 0x3

    invoke-virtual {v14, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    shl-int/2addr v1, v3

    add-int/2addr v0, v1

    :cond_0
    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    if-eqz v1, :cond_1

    iget-object v1, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceScalableExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->scalable_mode:I

    if-nez v1, :cond_1

    invoke-virtual {v14, v3}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    :cond_1
    const/4 v1, 0x5

    invoke-virtual {v14, v1}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    if-ne v2, v10, :cond_2

    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    invoke-virtual {v14, v3}, Lorg/jcodec/common/io/BitReader;->skip(I)I

    :goto_0
    invoke-virtual/range {p5 .. p5}, Lorg/jcodec/common/io/BitReader;->read1Bit()I

    move-result v2

    if-ne v2, v10, :cond_2

    const/16 v2, 0x8

    invoke-virtual {v14, v2}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    goto :goto_0

    :cond_2
    new-instance v9, Lorg/jcodec/codecs/mpeg12/MPEGPred;

    iget-object v2, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    iget-object v2, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget-object v2, v2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->f_code:[[I

    goto :goto_1

    :cond_3
    const/4 v2, 0x2

    new-array v4, v2, [[I

    new-array v5, v2, [I

    iget v6, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->forward_f_code:I

    aput v6, v5, v3

    iget v6, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->forward_f_code:I

    aput v6, v5, v10

    aput-object v5, v4, v3

    new-array v2, v2, [I

    iget v5, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->backward_f_code:I

    aput v5, v2, v3

    iget v5, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->backward_f_code:I

    aput v5, v2, v10

    aput-object v2, v4, v10

    move-object v2, v4

    :goto_1
    iget-object v4, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v4, v4, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    if-eqz v4, :cond_4

    iget-object v4, v11, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->sh:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    iget-object v4, v4, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v4, v4, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    goto :goto_2

    :cond_4
    const/4 v4, 0x1

    :goto_2
    iget-object v5, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v5, :cond_5

    iget-object v5, v12, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v5, v5, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->top_field_first:I

    if-nez v5, :cond_5

    const/4 v5, 0x0

    goto :goto_3

    :cond_5
    const/4 v5, 0x1

    :goto_3
    invoke-direct {v9, v2, v4, v5}, Lorg/jcodec/codecs/mpeg12/MPEGPred;-><init>([[IIZ)V

    new-array v8, v10, [I

    aput v1, v8, v3

    iget v1, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbWidth:I

    mul-int v0, v0, v1

    sub-int/2addr v0, v10

    move v3, v0

    :goto_4
    const/16 v0, 0x17

    invoke-virtual {v14, v0}, Lorg/jcodec/common/io/BitReader;->checkNBit(I)I

    move-result v0

    if-eqz v0, :cond_6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object v4, v8

    move-object/from16 v5, p4

    move v6, v15

    move-object/from16 v7, p5

    move-object/from16 v16, v8

    move/from16 v8, p6

    move-object/from16 v17, v9

    move/from16 v9, p7

    const/16 v18, 0x1

    move-object/from16 v10, v17

    invoke-virtual/range {v0 .. v10}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->decodeMacroblock(Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;I[I[[BILorg/jcodec/common/io/BitReader;IILorg/jcodec/codecs/mpeg12/MPEGPred;)I

    move-result v3

    iget v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbNo:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v13, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbNo:I

    move-object/from16 v8, v16

    move-object/from16 v9, v17

    const/4 v10, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getSequenceHeader(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    move-result-object p1

    new-instance v0, Lorg/jcodec/common/model/Size;

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    iget p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    invoke-direct {v0, v1, p1}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object p1, Lorg/jcodec/common/model/ColorSpace;->YUV420:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {v0, p1}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1
.end method

.method protected initContext(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;
    .locals 6

    new-instance v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;

    invoke-direct {v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;-><init>()V

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    add-int/lit8 v1, v1, 0xf

    and-int/lit8 v1, v1, -0x10

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedWidth:I

    invoke-static {p1, p2}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getCodedHeight(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;)I

    move-result v1

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->codedHeight:I

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    add-int/lit8 v1, v1, 0xf

    const/4 v2, 0x4

    shr-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbWidth:I

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    add-int/lit8 v1, v1, 0xf

    shr-int/2addr v1, v2

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->mbHeight:I

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->horizontal_size:I

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picWidth:I

    iget v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->vertical_size:I

    iput v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->picHeight:I

    iget-object v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->chroma_format:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    invoke-direct {p0, v1}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->getColor(I)Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->color:Lorg/jcodec/common/model/ColorSpace;

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->scan:[[I

    iget-object v4, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    const/4 v5, 0x0

    if-nez v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    iget-object v4, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iget v4, v4, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->alternate_scan:I

    :goto_1
    aget-object v1, v1, v4

    iput-object v1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->scan:[I

    iget-object v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    if-nez v1, :cond_2

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->defaultQMatInter:[I

    iget-object v4, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->scan:[I

    invoke-direct {p0, v1, v4}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->zigzag([I[I)[I

    move-result-object v1

    goto :goto_2

    :cond_2
    iget-object v1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->non_intra_quantiser_matrix:[I

    :goto_2
    iget-object v4, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    if-nez v4, :cond_3

    sget-object p1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->defaultQMatIntra:[I

    iget-object v4, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->scan:[I

    invoke-direct {p0, p1, v4}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->zigzag([I[I)[I

    move-result-object p1

    goto :goto_3

    :cond_3
    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->intra_quantiser_matrix:[I

    :goto_3
    new-array v2, v2, [[I

    aput-object v1, v2, v5

    aput-object v1, v2, v3

    const/4 v1, 0x2

    aput-object p1, v2, v1

    const/4 v4, 0x3

    aput-object p1, v2, v4

    iput-object v2, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->qMats:[[I

    iget-object p1, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    if-eqz p1, :cond_7

    iget-object p1, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->non_intra_quantiser_matrix:[I

    if-eqz p1, :cond_4

    iget-object p1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->qMats:[[I

    iget-object v2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object v2, v2, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->non_intra_quantiser_matrix:[I

    aput-object v2, p1, v5

    :cond_4
    iget-object p1, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->chroma_non_intra_quantiser_matrix:[I

    if-eqz p1, :cond_5

    iget-object p1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->qMats:[[I

    iget-object v2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object v2, v2, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->chroma_non_intra_quantiser_matrix:[I

    aput-object v2, p1, v3

    :cond_5
    iget-object p1, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->intra_quantiser_matrix:[I

    if-eqz p1, :cond_6

    iget-object p1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->qMats:[[I

    iget-object v2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object v2, v2, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->intra_quantiser_matrix:[I

    aput-object v2, p1, v1

    :cond_6
    iget-object p1, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object p1, p1, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->chroma_intra_quantiser_matrix:[I

    if-eqz p1, :cond_7

    iget-object p1, v0, Lorg/jcodec/codecs/mpeg12/MPEGDecoder$Context;->qMats:[[I

    iget-object p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->quantMatrixExtension:Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    iget-object p2, p2, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->chroma_intra_quantiser_matrix:[I

    aput-object p2, p1, v4

    :cond_7
    return-object v0
.end method

.method protected mapBlock([I[IIII)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne p5, v2, :cond_1

    if-eq p3, v1, :cond_0

    const/4 v3, 0x5

    if-ne p3, v3, :cond_1

    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    move v3, p4

    :goto_0
    if-ge p3, v1, :cond_2

    const/4 p5, 0x4

    goto :goto_1

    :cond_2
    sget-object v4, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget p5, v4, p5

    rsub-int/lit8 p5, p5, 0x4

    :goto_1
    shl-int/2addr p4, v1

    add-int/2addr p3, p4

    sget-object p4, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_POS_X:[I

    aget p4, p4, p3

    sget-object v1, Lorg/jcodec/codecs/mpeg12/MPEGConst;->BLOCK_POS_Y:[I

    aget p3, v1, p3

    shl-int/2addr p3, p5

    add-int/2addr p3, p4

    add-int/2addr p5, v3

    shl-int p4, v2, p5

    const/4 p5, 0x0

    :goto_2
    const/16 v1, 0x8

    if-ge v0, v1, :cond_3

    aget v2, p2, p3

    aget v3, p1, p5

    add-int/2addr v2, v3

    aput v2, p2, p3

    add-int/lit8 v2, p3, 0x1

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x1

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/lit8 v2, p3, 0x2

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x2

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/lit8 v2, p3, 0x3

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x3

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/lit8 v2, p3, 0x4

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x4

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/lit8 v2, p3, 0x5

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x5

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/lit8 v2, p3, 0x6

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x6

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/lit8 v2, p3, 0x7

    aget v3, p2, v2

    add-int/lit8 v4, p5, 0x7

    aget v4, p1, v4

    add-int/2addr v3, v4

    aput v3, p2, v2

    add-int/2addr p3, p4

    add-int/lit8 v0, v0, 0x1

    add-int/2addr p5, v1

    goto :goto_2

    :cond_3
    return-void
.end method

.method protected put([[I[[BIIIIIIII)V
    .locals 12

    sget-object v0, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget v0, v0, p4

    const/4 v1, 0x1

    shl-int v0, v1, v0

    add-int/2addr v0, p3

    sub-int/2addr v0, v1

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget v2, v2, p4

    shr-int/2addr v0, v2

    sget-object v2, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_X:[I

    aget v2, v2, p4

    rsub-int/lit8 v2, v2, 0x4

    sget-object v3, Lorg/jcodec/codecs/mpeg12/MPEGConst;->SQUEEZE_Y:[I

    aget v3, v3, p4

    rsub-int/lit8 v3, v3, 0x4

    const/4 v4, 0x0

    aget-object v6, p2, v4

    shl-int/lit8 v5, p6, 0x4

    shl-int v8, p3, p10

    mul-int v5, v5, v8

    mul-int v7, p9, p3

    add-int/2addr v5, v7

    shl-int/lit8 v7, p5, 0x4

    add-int/2addr v7, v5

    aget-object v9, p1, v4

    const/4 v10, 0x4

    const/4 v11, 0x4

    move-object v5, p0

    invoke-virtual/range {v5 .. v11}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->putSub([BII[III)V

    aget-object v4, p2, v1

    shl-int v5, p6, v3

    shl-int v6, v0, p10

    mul-int v5, v5, v6

    mul-int v0, v0, p9

    add-int/2addr v5, v0

    shl-int v0, p5, v2

    add-int/2addr v0, v5

    aget-object v1, p1, v1

    move-object p3, p0

    move-object/from16 p4, v4

    move/from16 p5, v0

    move/from16 p6, v6

    move-object/from16 p7, v1

    move/from16 p8, v2

    move/from16 p9, v3

    invoke-virtual/range {p3 .. p9}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->putSub([BII[III)V

    const/4 v1, 0x2

    aget-object v4, p2, v1

    aget-object v1, p1, v1

    move-object p1, p0

    move-object p2, v4

    move p3, v0

    move/from16 p4, v6

    move-object/from16 p5, v1

    move/from16 p6, v2

    move/from16 p7, v3

    invoke-virtual/range {p1 .. p7}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->putSub([BII[III)V

    return-void
.end method

.method protected putSub([BII[III)V
    .locals 4

    const/4 v0, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p5, v0, :cond_0

    const/4 p5, 0x0

    :goto_0
    shl-int v0, v1, p6

    if-ge v2, v0, :cond_1

    aget v0, p4, p5

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v0

    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    add-int/lit8 v3, p5, 0x1

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x2

    add-int/lit8 v3, p5, 0x2

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x3

    add-int/lit8 v3, p5, 0x3

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x4

    add-int/lit8 v3, p5, 0x4

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x5

    add-int/lit8 v3, p5, 0x5

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x6

    add-int/lit8 v3, p5, 0x6

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x7

    add-int/lit8 v3, p5, 0x7

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 p5, p5, 0x8

    add-int/2addr p2, p3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/4 p5, 0x0

    :goto_1
    shl-int v0, v1, p6

    if-ge v2, v0, :cond_1

    aget v0, p4, p5

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v0

    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    add-int/lit8 v3, p5, 0x1

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x2

    add-int/lit8 v3, p5, 0x2

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x3

    add-int/lit8 v3, p5, 0x3

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x4

    add-int/lit8 v3, p5, 0x4

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x5

    add-int/lit8 v3, p5, 0x5

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x6

    add-int/lit8 v3, p5, 0x6

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x7

    add-int/lit8 v3, p5, 0x7

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x8

    add-int/lit8 v3, p5, 0x8

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0x9

    add-int/lit8 v3, p5, 0x9

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0xa

    add-int/lit8 v3, p5, 0xa

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0xb

    add-int/lit8 v3, p5, 0xb

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0xc

    add-int/lit8 v3, p5, 0xc

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0xd

    add-int/lit8 v3, p5, 0xd

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0xe

    add-int/lit8 v3, p5, 0xe

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 v0, p2, 0xf

    add-int/lit8 v3, p5, 0xf

    aget v3, p4, v3

    invoke-static {v3}, Lorg/jcodec/codecs/mpeg12/MPEGDecoder;->clipTo8Bit(I)B

    move-result v3

    aput-byte v3, p1, v0

    add-int/lit8 p5, p5, 0x10

    add-int/2addr p2, p3

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_1
    return-void
.end method
