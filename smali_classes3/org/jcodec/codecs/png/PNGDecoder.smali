.class public Lorg/jcodec/codecs/png/PNGDecoder;
.super Lorg/jcodec/common/VideoDecoder;
.source "PNGDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/codecs/png/PNGDecoder$TRNS;,
        Lorg/jcodec/codecs/png/PNGDecoder$PLTE;,
        Lorg/jcodec/codecs/png/PNGDecoder$IHDR;
    }
.end annotation


# static fields
.field private static final FILTER_TYPE_LOCO:I = 0x40

.field private static final FILTER_VALUE_AVG:I = 0x3

.field private static final FILTER_VALUE_NONE:I = 0x0

.field private static final FILTER_VALUE_PAETH:I = 0x4

.field private static final FILTER_VALUE_SUB:I = 0x1

.field private static final FILTER_VALUE_UP:I = 0x2

.field private static final MNGSIG:J = -0x75b2b1b8f2f5e5f6L

.field private static final PNGSIG:J = -0x76afb1b8f2f5e5f6L

.field private static final PNG_COLOR_MASK_ALPHA:I = 0x4

.field private static final PNG_COLOR_MASK_COLOR:I = 0x2

.field private static final PNG_COLOR_MASK_PALETTE:I = 0x1

.field private static final PNG_COLOR_TYPE_GRAY:I = 0x0

.field private static final PNG_COLOR_TYPE_PALETTE:I = 0x3

.field private static final PNG_COLOR_TYPE_RGB:I = 0x2

.field private static final TAG_IDAT:I = 0x49444154

.field private static final TAG_IEND:I = 0x49454e44

.field private static final TAG_IHDR:I = 0x49484452

.field private static final TAG_PLTE:I = 0x504c5445

.field private static final TAG_tRNS:I = 0x74524e53

.field private static final alphaB:I = 0x7f

.field private static final alphaG:I = 0x7f

.field private static final alphaR:I = 0x7f

.field public static final logPassRowStep:[I

.field public static final logPassStep:[I

.field public static final passOff:[I

.field public static final passRowOff:[I


# instance fields
.field private ca:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lorg/jcodec/codecs/png/PNGDecoder;->logPassStep:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lorg/jcodec/codecs/png/PNGDecoder;->logPassRowStep:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lorg/jcodec/codecs/png/PNGDecoder;->passOff:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lorg/jcodec/codecs/png/PNGDecoder;->passRowOff:[I

    return-void

    :array_0
    .array-data 4
        0x3
        0x3
        0x2
        0x2
        0x1
        0x1
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x3
        0x3
        0x2
        0x2
        0x1
        0x1
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x4
        0x0
        0x2
        0x0
        0x1
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
        0x4
        0x0
        0x2
        0x0
        0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lorg/jcodec/common/VideoDecoder;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [B

    iput-object v0, p0, Lorg/jcodec/codecs/png/PNGDecoder;->ca:[B

    return-void
.end method

.method private decodeData(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;Lorg/jcodec/codecs/png/PNGDecoder$PLTE;Lorg/jcodec/codecs/png/PNGDecoder$TRNS;Ljava/util/List;[[B)V
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/codecs/png/PNGDecoder$IHDR;",
            "Lorg/jcodec/codecs/png/PNGDecoder$PLTE;",
            "Lorg/jcodec/codecs/png/PNGDecoder$TRNS;",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;[[B)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->getBitsPerPixel()I

    move-result v1

    const/4 v2, 0x7

    add-int/2addr v1, v2

    const/4 v3, 0x3

    shr-int/2addr v1, v3

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$500(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_0

    const/4 v2, 0x1

    :cond_0
    new-instance v4, Ljava/util/zip/Inflater;

    invoke-direct {v4}, Ljava/util/zip/Inflater;-><init>()V

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v2, :cond_19

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$500(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->rowSize()I

    move-result v9

    add-int/2addr v9, v5

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    goto :goto_1

    :cond_1
    sget-object v9, Lorg/jcodec/codecs/png/PNGDecoder;->logPassStep:[I

    aget v10, v9, v8

    shl-int v10, v5, v10

    sub-int/2addr v10, v5

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$300(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v11

    add-int/2addr v11, v10

    aget v9, v9, v8

    shr-int v10, v11, v9

    add-int/2addr v10, v5

    sget-object v11, Lorg/jcodec/codecs/png/PNGDecoder;->passRowOff:[I

    aget v11, v11, v8

    sget-object v12, Lorg/jcodec/codecs/png/PNGDecoder;->logPassRowStep:[I

    aget v12, v12, v8

    shl-int v12, v5, v12

    sget-object v13, Lorg/jcodec/codecs/png/PNGDecoder;->passOff:[I

    aget v13, v13, v8

    shl-int v9, v5, v9

    move/from16 v22, v10

    move v10, v9

    move/from16 v9, v22

    :goto_1
    add-int/lit8 v14, v9, -0x1

    new-array v15, v14, [B

    new-array v7, v9, [B

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$300(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v16

    mul-int v16, v16, v11

    add-int v16, v16, v13

    mul-int/lit8 v16, v16, 0x3

    :goto_2
    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$400(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v13

    if-ge v11, v13, :cond_18

    invoke-virtual {v4, v7}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v13

    if-ge v13, v9, :cond_3

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v17

    if-eqz v17, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    const-string v3, "Data truncation at row %d"

    if-nez v17, :cond_2

    new-array v7, v5, [Ljava/lang/Object;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v7, v10

    invoke-static {v3, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_f

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/nio/ByteBuffer;

    invoke-static/range {v17 .. v17}, Lorg/jcodec/common/io/NIOUtils;->toArray(Ljava/nio/ByteBuffer;)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/zip/Inflater;->setInput([B)V

    sub-int v5, v9, v13

    invoke-virtual {v4, v7, v13, v5}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v13

    if-eq v13, v5, :cond_3

    const/4 v5, 0x1

    new-array v7, v5, [Ljava/lang/Object;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v13, 0x0

    aput-object v5, v7, v13

    invoke-static {v3, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/jcodec/common/logging/Logger;->warn(Ljava/lang/String;)V

    goto/16 :goto_f

    :cond_3
    const/4 v13, 0x0

    aget-byte v3, v7, v13

    const/4 v13, 0x2

    if-eqz v3, :cond_8

    const/4 v5, 0x1

    if-eq v3, v5, :cond_7

    if-eq v3, v13, :cond_6

    const/4 v5, 0x3

    if-eq v3, v5, :cond_5

    const/4 v5, 0x4

    if-eq v3, v5, :cond_4

    goto :goto_4

    :cond_4
    invoke-direct {v0, v7, v14, v15, v1}, Lorg/jcodec/codecs/png/PNGDecoder;->filterPaeth([BI[BI)V

    goto :goto_4

    :cond_5
    invoke-direct {v0, v7, v14, v15, v1}, Lorg/jcodec/codecs/png/PNGDecoder;->filterAvg([BI[BI)V

    goto :goto_4

    :cond_6
    invoke-direct {v0, v7, v14, v15}, Lorg/jcodec/codecs/png/PNGDecoder;->filterUp([BI[B)V

    goto :goto_4

    :cond_7
    invoke-direct {v0, v7, v14, v15, v1}, Lorg/jcodec/codecs/png/PNGDecoder;->filterSub([BI[BI)V

    goto :goto_4

    :cond_8
    const/4 v3, 0x0

    :goto_3
    if-ge v3, v14, :cond_9

    add-int/lit8 v5, v3, 0x1

    aget-byte v19, v7, v5

    aput-byte v19, v15, v3

    move v3, v5

    goto :goto_3

    :cond_9
    :goto_4
    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v3

    const/4 v5, 0x1

    and-int/2addr v3, v5

    if-eqz v3, :cond_b

    move/from16 v18, v16

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v14, :cond_a

    invoke-static/range {p2 .. p2}, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;->access$600(Lorg/jcodec/codecs/png/PNGDecoder$PLTE;)[I

    move-result-object v19

    aget-byte v5, v15, v3

    and-int/lit16 v5, v5, 0xff

    aget v5, v19, v5

    const/16 v19, 0x0

    aget-object v20, p5, v19

    shr-int/lit8 v13, v5, 0x10

    and-int/lit16 v13, v13, 0xff

    add-int/lit8 v13, v13, -0x80

    int-to-byte v13, v13

    aput-byte v13, v20, v18

    add-int/lit8 v13, v18, 0x1

    shr-int/lit8 v0, v5, 0x8

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v0, v0, -0x80

    int-to-byte v0, v0

    aput-byte v0, v20, v13

    add-int/lit8 v0, v18, 0x2

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v5, v5, -0x80

    int-to-byte v5, v5

    aput-byte v5, v20, v0

    add-int/2addr v3, v1

    mul-int/lit8 v0, v10, 0x3

    add-int v18, v18, v0

    move-object/from16 v0, p0

    const/4 v5, 0x1

    const/4 v13, 0x2

    goto :goto_5

    :cond_a
    move/from16 v20, v2

    goto :goto_8

    :cond_b
    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v0

    const/4 v3, 0x2

    and-int/2addr v0, v3

    if-eqz v0, :cond_c

    move/from16 v3, v16

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v14, :cond_a

    const/4 v5, 0x0

    aget-object v13, p5, v5

    aget-byte v5, v15, v0

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v5, v5, -0x80

    int-to-byte v5, v5

    aput-byte v5, v13, v3

    add-int/lit8 v5, v3, 0x1

    add-int/lit8 v18, v0, 0x1

    move/from16 v20, v2

    aget-byte v2, v15, v18

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x80

    int-to-byte v2, v2

    aput-byte v2, v13, v5

    add-int/lit8 v2, v3, 0x2

    add-int/lit8 v5, v0, 0x2

    aget-byte v5, v15, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v5, v5, -0x80

    int-to-byte v5, v5

    aput-byte v5, v13, v2

    add-int/2addr v0, v1

    mul-int/lit8 v2, v10, 0x3

    add-int/2addr v3, v2

    move/from16 v2, v20

    goto :goto_6

    :cond_c
    move/from16 v20, v2

    move/from16 v2, v16

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v14, :cond_d

    const/4 v3, 0x0

    aget-object v5, p5, v3

    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v13, v2, 0x2

    move-object/from16 v18, v4

    aget-byte v4, v15, v0

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v4, v4, -0x80

    int-to-byte v4, v4

    aput-byte v4, v5, v13

    aput-byte v4, v5, v3

    aput-byte v4, v5, v2

    add-int/2addr v0, v1

    mul-int/lit8 v3, v10, 0x3

    add-int/2addr v2, v3

    move-object/from16 v4, v18

    goto :goto_7

    :cond_d
    :goto_8
    move-object/from16 v18, v4

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v0

    const/4 v2, 0x4

    and-int/2addr v0, v2

    const/16 v2, 0x7f

    if-eqz v0, :cond_e

    add-int/lit8 v0, v1, -0x1

    move/from16 v3, v16

    :goto_9
    if-ge v0, v14, :cond_16

    aget-byte v4, v15, v0

    and-int/lit16 v4, v4, 0xff

    rsub-int v5, v4, 0x100

    const/4 v13, 0x0

    aget-object v17, p5, v13

    mul-int/lit8 v5, v5, 0x7f

    aget-byte v13, v17, v3

    mul-int v13, v13, v4

    add-int/2addr v13, v5

    shr-int/lit8 v13, v13, 0x8

    int-to-byte v13, v13

    aput-byte v13, v17, v3

    add-int/lit8 v13, v3, 0x1

    aget-byte v19, v17, v13

    mul-int v19, v19, v4

    add-int v19, v5, v19

    shr-int/lit8 v2, v19, 0x8

    int-to-byte v2, v2

    aput-byte v2, v17, v13

    add-int/lit8 v2, v3, 0x2

    aget-byte v13, v17, v2

    mul-int v13, v13, v4

    add-int/2addr v5, v13

    shr-int/lit8 v4, v5, 0x8

    int-to-byte v4, v4

    aput-byte v4, v17, v2

    add-int/2addr v0, v1

    mul-int/lit8 v2, v10, 0x3

    add-int/2addr v3, v2

    const/16 v2, 0x7f

    goto :goto_9

    :cond_e
    if-eqz p3, :cond_16

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_f

    move/from16 v2, v16

    const/4 v0, 0x0

    :goto_a
    if-ge v0, v14, :cond_16

    invoke-static/range {p3 .. p3}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->access$700(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)[B

    move-result-object v3

    aget-byte v4, v15, v0

    and-int/lit16 v4, v4, 0xff

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    rsub-int v4, v3, 0x100

    const/4 v5, 0x0

    aget-object v13, p5, v5

    const/16 v5, 0x7f

    mul-int/lit8 v4, v4, 0x7f

    aget-byte v5, v13, v2

    mul-int v5, v5, v3

    add-int/2addr v5, v4

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v13, v2

    add-int/lit8 v5, v2, 0x1

    aget-byte v17, v13, v5

    mul-int v17, v17, v3

    add-int v17, v4, v17

    move-object/from16 v21, v6

    shr-int/lit8 v6, v17, 0x8

    int-to-byte v6, v6

    aput-byte v6, v13, v5

    add-int/lit8 v5, v2, 0x2

    aget-byte v6, v13, v5

    mul-int v6, v6, v3

    add-int/2addr v4, v6

    shr-int/lit8 v3, v4, 0x8

    int-to-byte v3, v3

    aput-byte v3, v13, v5

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v3, v10, 0x3

    add-int/2addr v2, v3

    move-object/from16 v6, v21

    goto :goto_a

    :cond_f
    move-object/from16 v21, v6

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_14

    invoke-static/range {p3 .. p3}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->access$800(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v0, v0, -0x80

    invoke-static/range {p3 .. p3}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->access$900(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v2, v2, -0x80

    invoke-static/range {p3 .. p3}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->access$1000(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v3, v3, -0x80

    const/16 v4, 0x7f

    if-ne v3, v4, :cond_10

    if-ne v2, v4, :cond_10

    if-eq v0, v4, :cond_17

    :cond_10
    move/from16 v5, v16

    const/4 v4, 0x0

    :goto_b
    if-ge v4, v14, :cond_17

    const/4 v6, 0x0

    aget-object v13, p5, v6

    aget-byte v6, v13, v5

    if-ne v6, v0, :cond_11

    add-int/lit8 v6, v5, 0x1

    move/from16 v17, v0

    aget-byte v0, v13, v6

    if-ne v0, v2, :cond_12

    add-int/lit8 v0, v5, 0x2

    move/from16 v19, v2

    aget-byte v2, v13, v0

    if-ne v2, v3, :cond_13

    const/16 v2, 0x7f

    aput-byte v2, v13, v5

    aput-byte v2, v13, v6

    aput-byte v2, v13, v0

    goto :goto_c

    :cond_11
    move/from16 v17, v0

    :cond_12
    move/from16 v19, v2

    :cond_13
    :goto_c
    add-int/2addr v4, v1

    mul-int/lit8 v0, v10, 0x3

    add-int/2addr v5, v0

    move/from16 v0, v17

    move/from16 v2, v19

    goto :goto_b

    :cond_14
    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v0

    if-nez v0, :cond_17

    move/from16 v2, v16

    const/4 v0, 0x0

    :goto_d
    if-ge v0, v14, :cond_17

    aget-byte v3, v15, v0

    invoke-static/range {p3 .. p3}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->access$1100(Lorg/jcodec/codecs/png/PNGDecoder$TRNS;)B

    move-result v4

    if-ne v3, v4, :cond_15

    const/4 v3, 0x0

    aget-object v4, p5, v3

    const/16 v5, 0x7f

    aput-byte v5, v4, v2

    add-int/lit8 v6, v2, 0x1

    aput-byte v5, v4, v6

    add-int/lit8 v6, v2, 0x2

    aput-byte v5, v4, v6

    goto :goto_e

    :cond_15
    const/4 v3, 0x0

    const/16 v5, 0x7f

    :goto_e
    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v4, v10, 0x3

    add-int/2addr v2, v4

    goto :goto_d

    :cond_16
    move-object/from16 v21, v6

    :cond_17
    const/4 v3, 0x0

    invoke-static/range {p1 .. p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$300(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v0

    const/4 v2, 0x3

    mul-int/lit8 v0, v0, 0x3

    mul-int v0, v0, v12

    add-int v16, v16, v0

    add-int/2addr v11, v12

    move-object/from16 v0, p0

    move-object/from16 v4, v18

    move/from16 v2, v20

    move-object/from16 v6, v21

    const/4 v3, 0x3

    const/4 v5, 0x1

    goto/16 :goto_2

    :cond_18
    :goto_f
    move/from16 v20, v2

    move-object/from16 v18, v4

    move-object/from16 v21, v6

    const/4 v2, 0x3

    const/4 v3, 0x0

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, v18

    move/from16 v2, v20

    move-object/from16 v6, v21

    const/4 v3, 0x3

    const/4 v5, 0x1

    goto/16 :goto_0

    :cond_19
    return-void
.end method

.method public static deflate([BLjava/util/zip/Inflater;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/zip/DataFormatException;
        }
    .end annotation

    invoke-virtual {p1, p0}, Ljava/util/zip/Inflater;->setInput([B)V

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    invoke-direct {v0, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p0, 0x4000

    new-array p0, p0, [B

    :goto_0
    invoke-virtual {p1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1, p0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private filterAvg([BI[BI)V
    .locals 1

    const/4 v0, 0x1

    if-eq p4, v0, :cond_2

    const/4 v0, 0x2

    if-eq p4, v0, :cond_1

    const/4 v0, 0x3

    if-eq p4, v0, :cond_0

    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterAvg4([B[BI)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterAvg3([B[BI)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterAvg2([B[BI)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterAvg1([B[BI)V

    :goto_0
    return-void
.end method

.method private filterAvg1([B[BI)V
    .locals 5

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x0

    aget-byte v3, p2, v2

    and-int/lit16 v3, v3, 0xff

    shr-int/2addr v3, v0

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    const/4 v2, 0x1

    :goto_0
    if-ge v2, p3, :cond_0

    aget-byte v3, p2, v2

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v3, v1

    shr-int/lit8 v1, v3, 0x1

    add-int/lit8 v3, v2, 0x1

    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v1, v4

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    move v2, v3

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterAvg2([B[BI)V
    .locals 6

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x0

    aget-byte v3, p2, v2

    and-int/lit16 v3, v3, 0xff

    shr-int/2addr v3, v0

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    aget-byte v4, p2, v0

    and-int/lit16 v4, v4, 0xff

    shr-int/2addr v4, v0

    add-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p2, v0

    :goto_0
    if-ge v2, p3, :cond_0

    aget-byte v4, p2, v2

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v4, v1

    shr-int/lit8 v1, v4, 0x1

    add-int/lit8 v4, v2, 0x1

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v1, v5

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    aget-byte v5, p2, v4

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v5, v3

    shr-int/lit8 v3, v5, 0x1

    add-int/lit8 v2, v2, 0x2

    aget-byte v5, p1, v2

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, p2, v4

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterAvg3([B[BI)V
    .locals 8

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x0

    aget-byte v3, p2, v2

    and-int/lit16 v3, v3, 0xff

    shr-int/2addr v3, v0

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    aget-byte v4, p2, v0

    and-int/lit16 v4, v4, 0xff

    shr-int/2addr v4, v0

    add-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p2, v0

    const/4 v4, 0x3

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    aget-byte v6, p2, v2

    and-int/lit16 v6, v6, 0xff

    shr-int/2addr v6, v0

    add-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p2, v2

    :goto_0
    if-ge v4, p3, :cond_0

    aget-byte v2, p2, v4

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v2, v1

    shr-int/lit8 v1, v2, 0x1

    add-int/lit8 v2, v4, 0x1

    aget-byte v6, p1, v2

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v1, v6

    int-to-byte v1, v1

    aput-byte v1, p2, v4

    aget-byte v6, p2, v2

    and-int/lit16 v6, v6, 0xff

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v6, v3

    shr-int/lit8 v3, v6, 0x1

    add-int/lit8 v6, v4, 0x2

    aget-byte v7, p1, v6

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v3, v7

    int-to-byte v3, v3

    aput-byte v3, p2, v2

    aget-byte v2, p2, v6

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v2, v5

    shr-int/2addr v2, v0

    add-int/lit8 v4, v4, 0x3

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v2, v5

    int-to-byte v5, v2

    aput-byte v5, p2, v6

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterAvg4([B[BI)V
    .locals 9

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x0

    aget-byte v3, p2, v2

    and-int/lit16 v3, v3, 0xff

    shr-int/2addr v3, v0

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    aget-byte v4, p2, v0

    and-int/lit16 v4, v4, 0xff

    shr-int/2addr v4, v0

    add-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p2, v0

    const/4 v4, 0x3

    aget-byte v5, p1, v4

    and-int/lit16 v5, v5, 0xff

    aget-byte v6, p2, v2

    and-int/lit16 v6, v6, 0xff

    shr-int/2addr v6, v0

    add-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p2, v2

    const/4 v2, 0x4

    aget-byte v6, p1, v2

    and-int/lit16 v6, v6, 0xff

    aget-byte v7, p2, v4

    and-int/lit16 v7, v7, 0xff

    shr-int/2addr v7, v0

    add-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p2, v4

    :goto_0
    if-ge v2, p3, :cond_0

    aget-byte v4, p2, v2

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v4, v1

    shr-int/lit8 v1, v4, 0x1

    add-int/lit8 v4, v2, 0x1

    aget-byte v7, p1, v4

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v1, v7

    int-to-byte v1, v1

    aput-byte v1, p2, v2

    aget-byte v7, p2, v4

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v7, v3

    shr-int/lit8 v3, v7, 0x1

    add-int/lit8 v7, v2, 0x2

    aget-byte v8, p1, v7

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v3, v8

    int-to-byte v3, v3

    aput-byte v3, p2, v4

    aget-byte v4, p2, v7

    and-int/lit16 v4, v4, 0xff

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v4, v5

    shr-int/2addr v4, v0

    add-int/lit8 v5, v2, 0x3

    aget-byte v8, p1, v5

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v4, v8

    int-to-byte v4, v4

    aput-byte v4, p2, v7

    aget-byte v7, p2, v5

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v7, v6

    shr-int/lit8 v6, v7, 0x1

    add-int/lit8 v2, v2, 0x4

    aget-byte v7, p1, v2

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v6, v7

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    move v5, v4

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterPaeth([BI[BI)V
    .locals 9

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p4, :cond_0

    iget-object v1, p0, Lorg/jcodec/codecs/png/PNGDecoder;->ca:[B

    aget-byte v2, p3, v0

    aput-byte v2, v1, v0

    add-int/lit8 v1, v0, 0x1

    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    aget-byte v3, p3, v0

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, v0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, p4

    :goto_1
    if-ge v0, p2, :cond_3

    sub-int v1, v0, p4

    aget-byte v1, p3, v1

    and-int/lit16 v1, v1, 0xff

    aget-byte v2, p3, v0

    and-int/lit16 v2, v2, 0xff

    iget-object v3, p0, Lorg/jcodec/codecs/png/PNGDecoder;->ca:[B

    rem-int v4, v0, p4

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    sub-int v5, v2, v3

    sub-int v6, v1, v3

    invoke-static {v5}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v7

    invoke-static {v6}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v8

    add-int/2addr v5, v6

    invoke-static {v5}, Lorg/jcodec/common/tools/MathUtil;->abs(I)I

    move-result v5

    if-gt v7, v8, :cond_1

    if-gt v7, v5, :cond_1

    goto :goto_2

    :cond_1
    if-gt v8, v5, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    iget-object v2, p0, Lorg/jcodec/codecs/png/PNGDecoder;->ca:[B

    aget-byte v3, p3, v0

    aput-byte v3, v2, v4

    add-int/lit8 v2, v0, 0x1

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p3, v0

    move v0, v2

    goto :goto_1

    :cond_3
    return-void
.end method

.method private filterSub([BI[BI)V
    .locals 1

    const/4 v0, 0x1

    if-eq p4, v0, :cond_2

    const/4 v0, 0x2

    if-eq p4, v0, :cond_1

    const/4 v0, 0x3

    if-eq p4, v0, :cond_0

    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterSub4([B[BI)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterSub3([B[BI)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterSub2([B[BI)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1, p3, p2}, Lorg/jcodec/codecs/png/PNGDecoder;->filterSub1([B[BI)V

    :goto_0
    return-void
.end method

.method private filterSub1([B[BI)V
    .locals 4

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    const/4 v2, 0x0

    aput-byte v1, p2, v2

    :goto_0
    if-ge v0, p3, :cond_0

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, v0, 0x1

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    move v0, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterSub2([B[BI)V
    .locals 5

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    const/4 v2, 0x0

    aput-byte v1, p2, v2

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    aput-byte v3, p2, v0

    :goto_0
    if-ge v2, p3, :cond_0

    and-int/lit16 v0, v1, 0xff

    add-int/lit8 v1, v2, 0x1

    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v0, v4

    int-to-byte v0, v0

    aput-byte v0, p2, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v2, v2, 0x2

    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterSub3([B[BI)V
    .locals 7

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    const/4 v2, 0x0

    aput-byte v1, p2, v2

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    aput-byte v3, p2, v0

    const/4 v0, 0x3

    aget-byte v4, p1, v0

    aput-byte v4, p2, v2

    :goto_0
    if-ge v0, p3, :cond_0

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, v0, 0x1

    aget-byte v5, p1, v2

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v1, v5

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v5, v0, 0x2

    aget-byte v6, p1, v5

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v3, v6

    int-to-byte v3, v3

    aput-byte v3, p2, v2

    and-int/lit16 v2, v4, 0xff

    add-int/lit8 v0, v0, 0x3

    aget-byte v4, p1, v0

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v2, v4

    int-to-byte v4, v2

    aput-byte v4, p2, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterSub4([B[BI)V
    .locals 8

    const/4 v0, 0x1

    aget-byte v1, p1, v0

    const/4 v2, 0x0

    aput-byte v1, p2, v2

    const/4 v2, 0x2

    aget-byte v3, p1, v2

    aput-byte v3, p2, v0

    const/4 v0, 0x3

    aget-byte v4, p1, v0

    aput-byte v4, p2, v2

    const/4 v2, 0x4

    aget-byte v5, p1, v2

    aput-byte v5, p2, v0

    :goto_0
    if-ge v2, p3, :cond_0

    and-int/lit16 v0, v1, 0xff

    add-int/lit8 v1, v2, 0x1

    aget-byte v6, p1, v1

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v0, v6

    int-to-byte v0, v0

    aput-byte v0, p2, v2

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v6, v2, 0x2

    aget-byte v7, p1, v6

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v3, v7

    int-to-byte v3, v3

    aput-byte v3, p2, v1

    and-int/lit16 v1, v4, 0xff

    add-int/lit8 v4, v2, 0x3

    aget-byte v7, p1, v4

    and-int/lit16 v7, v7, 0xff

    add-int/2addr v1, v7

    int-to-byte v1, v1

    aput-byte v1, p2, v6

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v2, v2, 0x4

    aget-byte v6, p1, v2

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v5, v6

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    move v4, v1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private filterUp([BI[B)V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-byte v1, p3, v0

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, v0, 0x1

    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v1, v3

    int-to-byte v1, v1

    aput-byte v1, p3, v0

    move v0, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    const-wide v2, -0x76afb1b8f2f5e5f6L    # -8.091055181950927E-264

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const-wide v2, -0x75b2b1b8f2f5e5f6L    # -4.765043868825482E-259

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/16 p0, 0x64

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public decodeFrame(Ljava/nio/ByteBuffer;[[B)Lorg/jcodec/common/model/Picture;
    .locals 8

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    const-wide v2, -0x76afb1b8f2f5e5f6L    # -8.091055181950927E-264

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const-wide v2, -0x75b2b1b8f2f5e5f6L    # -4.765043868825482E-259

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not a PNG file."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    move-object v2, v6

    move-object v3, v2

    move-object v7, v3

    :goto_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    if-ge v5, v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v5, 0x4

    sparse-switch v1, :sswitch_data_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v1, v0

    add-int/2addr v1, v5

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_1

    :sswitch_0
    if-eqz v7, :cond_3

    new-instance v3, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;

    invoke-static {v7}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$200(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)B

    move-result v1

    invoke-direct {v3, v1}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;-><init>(B)V

    invoke-virtual {v3, p1, v0}, Lorg/jcodec/codecs/png/PNGDecoder$TRNS;->parse(Ljava/nio/ByteBuffer;I)V

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string/jumbo p2, "tRNS tag before IHDR"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_1
    new-instance v2, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;

    invoke-direct {v2, v6}, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;-><init>(Lorg/jcodec/codecs/png/PNGDecoder$1;)V

    invoke-virtual {v2, p1, v0}, Lorg/jcodec/codecs/png/PNGDecoder$PLTE;->parse(Ljava/nio/ByteBuffer;I)V

    goto :goto_1

    :sswitch_2
    new-instance v7, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;

    invoke-direct {v7, v6}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;-><init>(Lorg/jcodec/codecs/png/PNGDecoder$1;)V

    invoke-virtual {v7, p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->parse(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    :sswitch_3
    invoke-static {p1, v5}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    goto :goto_1

    :sswitch_4
    invoke-static {p1, v0}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p1, v5}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    goto :goto_1

    :cond_4
    :goto_2
    move-object v0, p0

    move-object v1, v7

    move-object v5, p2

    :try_start_0
    invoke-direct/range {v0 .. v5}, Lorg/jcodec/codecs/png/PNGDecoder;->decodeData(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;Lorg/jcodec/codecs/png/PNGDecoder$PLTE;Lorg/jcodec/codecs/png/PNGDecoder$TRNS;Ljava/util/List;[[B)V
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_5

    invoke-static {v7}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$300(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result p1

    invoke-static {v7}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$400(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v0

    invoke-virtual {v7}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->colorSpace()Lorg/jcodec/common/model/ColorSpace;

    move-result-object v1

    invoke-static {p1, v0, p2, v1}, Lorg/jcodec/common/model/Picture;->createPicture(II[[BLorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/model/Picture;

    move-result-object p1

    return-object p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no IHDR tag"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    return-object v6

    :sswitch_data_0
    .sparse-switch
        0x49444154 -> :sswitch_4
        0x49454e44 -> :sswitch_3
        0x49484452 -> :sswitch_2
        0x504c5445 -> :sswitch_1
        0x74524e53 -> :sswitch_0
    .end sparse-switch
.end method

.method public getCodecMeta(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/VideoCodecMeta;
    .locals 5

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    const-wide v2, -0x76afb1b8f2f5e5f6L    # -8.091055181950927E-264

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const-wide v2, -0x75b2b1b8f2f5e5f6L    # -4.765043868825482E-259

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not a PNG file."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-lt v0, v1, :cond_4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-ge v3, v0, :cond_2

    goto :goto_1

    :cond_2
    const v3, 0x49484452

    if-eq v1, v3, :cond_3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_3
    new-instance v0, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;

    invoke-direct {v0, v2}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;-><init>(Lorg/jcodec/codecs/png/PNGDecoder$1;)V

    invoke-virtual {v0, p1}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->parse(Ljava/nio/ByteBuffer;)V

    new-instance p1, Lorg/jcodec/common/model/Size;

    invoke-static {v0}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$300(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v1

    invoke-static {v0}, Lorg/jcodec/codecs/png/PNGDecoder$IHDR;->access$400(Lorg/jcodec/codecs/png/PNGDecoder$IHDR;)I

    move-result v0

    invoke-direct {p1, v1, v0}, Lorg/jcodec/common/model/Size;-><init>(II)V

    sget-object v0, Lorg/jcodec/common/model/ColorSpace;->RGB:Lorg/jcodec/common/model/ColorSpace;

    invoke-static {p1, v0}, Lorg/jcodec/common/VideoCodecMeta;->createSimpleVideoCodecMeta(Lorg/jcodec/common/model/Size;Lorg/jcodec/common/model/ColorSpace;)Lorg/jcodec/common/VideoCodecMeta;

    move-result-object p1

    return-object p1

    :cond_4
    :goto_1
    return-object v2
.end method
