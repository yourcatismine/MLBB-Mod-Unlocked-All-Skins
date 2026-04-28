.class public Lorg/jcodec/containers/avi/AVIReader;
.super Ljava/lang/Object;
.source "AVIReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;,
        Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;,
        Lorg/jcodec/containers/avi/AVIReader$AVI_SEGM;,
        Lorg/jcodec/containers/avi/AVIReader$AVIList;,
        Lorg/jcodec/containers/avi/AVIReader$AVIChunk;
    }
.end annotation


# static fields
.field public static final AUDIO_FORMAT_AC3:I = 0x2000

.field public static final AUDIO_FORMAT_DTS:I = 0x2001

.field public static final AUDIO_FORMAT_EXTENSIBLE:I = 0xfffe

.field public static final AUDIO_FORMAT_MP3:I = 0x55

.field public static final AUDIO_FORMAT_PCM:I = 0x1

.field public static final AUDIO_FORMAT_VORBIS:I = 0x566f

.field public static final AVIF_COPYRIGHTED:I = 0x20000

.field public static final AVIF_HASINDEX:I = 0x10

.field public static final AVIF_ISINTERLEAVED:I = 0x100

.field public static final AVIF_MUSTUSEINDEX:I = 0x20

.field public static final AVIF_TRUSTCKTYPE:I = 0x800

.field public static final AVIF_WASCAPTUREFILE:I = 0x10000

.field public static final AVIIF_FIRSTPART:I = 0x20

.field public static final AVIIF_KEYFRAME:I = 0x10

.field public static final AVIIF_LASTPART:I = 0x40

.field public static final AVIIF_LIST:I = 0x1

.field public static final AVIIF_NOTIME:I = 0x100

.field public static final FOURCC_AUDS:I = 0x73647561

.field public static final FOURCC_AVI:I = 0x20495641

.field public static final FOURCC_AVIH:I = 0x68697661

.field public static final FOURCC_AVIX:I = 0x58495641

.field public static final FOURCC_HDRL:I = 0x6c726468

.field public static final FOURCC_IDXL:I = 0x31786469

.field public static final FOURCC_INDX:I = 0x78646e69

.field public static final FOURCC_JUNK:I = 0x4b4e554a

.field public static final FOURCC_LIST:I = 0x5453494c

.field public static final FOURCC_MIDS:I = 0x7364696d

.field public static final FOURCC_MOVI:I = 0x69766f6d

.field public static final FOURCC_ODML:I = 0x6c6d646f

.field public static final FOURCC_REC:I = 0x20636572

.field public static final FOURCC_RIFF:I = 0x46464952

.field public static final FOURCC_SEGM:I = 0x6d676573

.field public static final FOURCC_STRF:I = 0x66727473

.field public static final FOURCC_STRH:I = 0x68727473

.field public static final FOURCC_STRL:I = 0x6c727473

.field public static final FOURCC_TXTS:I = 0x73747874

.field public static final FOURCC_VIDS:I = 0x73646976

.field public static final FOURCC_strd:I = 0x64727473

.field public static final FOURCC_strn:I = 0x6e727473

.field private static final SIZE_MASK:J = 0xffffffffL

.field public static final STDINDEXSIZE:I = 0x4000


# instance fields
.field public final AVI_INDEX_IS_DATA:I

.field public final AVI_INDEX_OF_CHUNKS:I

.field public final AVI_INDEX_OF_INDEXES:I

.field public final AVI_INDEX_OF_SUB_2FIELD:I

.field public final AVI_INDEX_OF_TIMED_CHUNKS:I

.field private aviHeader:Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;

.field private aviIndexes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;",
            ">;"
        }
    .end annotation
.end field

.field private fileLeft:J

.field private openDmlSuperIndex:[Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

.field private ps:Ljava/io/PrintStream;

.field private raf:Lorg/jcodec/common/io/DataReader;

.field private skipFrames:Z

.field private streamFormats:[Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

.field private streamHeaders:[Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader;->AVI_INDEX_OF_INDEXES:I

    const/4 v0, 0x1

    iput v0, p0, Lorg/jcodec/containers/avi/AVIReader;->AVI_INDEX_OF_CHUNKS:I

    const/4 v1, 0x2

    iput v1, p0, Lorg/jcodec/containers/avi/AVIReader;->AVI_INDEX_OF_TIMED_CHUNKS:I

    const/4 v1, 0x3

    iput v1, p0, Lorg/jcodec/containers/avi/AVIReader;->AVI_INDEX_OF_SUB_2FIELD:I

    const/16 v1, 0x80

    iput v1, p0, Lorg/jcodec/containers/avi/AVIReader;->AVI_INDEX_IS_DATA:I

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lorg/jcodec/containers/avi/AVIReader;->fileLeft:J

    iput-object v1, p0, Lorg/jcodec/containers/avi/AVIReader;->ps:Ljava/io/PrintStream;

    iput-boolean v0, p0, Lorg/jcodec/containers/avi/AVIReader;->skipFrames:Z

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {p1, v0}, Lorg/jcodec/common/io/DataReader;->createDataReader(Lorg/jcodec/common/io/SeekableByteChannel;Ljava/nio/ByteOrder;)Lorg/jcodec/common/io/DataReader;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/avi/AVIReader;->aviIndexes:Ljava/util/List;

    return-void
.end method

.method public static fromFourCC(Ljava/lang/String;)I
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    aget-byte v0, p0, v0

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    or-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0x8

    const/4 v1, 0x0

    aget-byte p0, p0, v1

    or-int/2addr p0, v0

    return p0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected 4 bytes not "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static toFourCC(I)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    and-int/lit16 v2, p0, 0xff

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 p0, p0, 0x8

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getAviIndexes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/avi/AVIReader;->aviIndexes:Ljava/util/List;

    return-object v0
.end method

.method public getFileLeft()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lorg/jcodec/containers/avi/AVIReader;->fileLeft:J

    return-wide v0
.end method

.method public parse()V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->size()J

    move-result-wide v4

    iput-wide v4, v1, Lorg/jcodec/containers/avi/AVIReader;->fileLeft:J

    iget-object v0, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v0}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v0

    const v6, 0x46464952

    if-ne v0, v6, :cond_d

    new-instance v6, Lorg/jcodec/containers/avi/AVIReader$AVIList;

    invoke-direct {v6}, Lorg/jcodec/containers/avi/AVIReader$AVIList;-><init>()V

    iget-object v7, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v6, v0, v7}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    invoke-virtual {v6}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    const/4 v0, 0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    :cond_0
    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v11}, Lorg/jcodec/common/io/DataReader;->readInt()I

    move-result v11

    invoke-static {v11}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v13, "]"

    sparse-switch v11, :sswitch_data_0

    :try_start_1
    const-string v14, "db"

    goto/16 :goto_2

    :sswitch_0
    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->openDmlSuperIndex:[Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

    new-instance v14, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

    invoke-direct {v14}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;-><init>()V

    aput-object v14, v12, v7

    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->openDmlSuperIndex:[Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

    aget-object v12, v12, v7

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->openDmlSuperIndex:[Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

    aget-object v11, v11, v7

    goto/16 :goto_3

    :sswitch_1
    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVI_SEGM;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVI_SEGM;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto/16 :goto_1

    :sswitch_2
    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVIList;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVIList;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    goto/16 :goto_1

    :sswitch_3
    if-ge v7, v9, :cond_1

    add-int/lit8 v7, v7, 0x1

    iget-object v8, v1, Lorg/jcodec/containers/avi/AVIReader;->streamHeaders:[Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;

    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;-><init>()V

    aput-object v12, v8, v7

    iget-object v8, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v8}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    move-object v8, v12

    check-cast v8, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;

    invoke-virtual {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;->getType()I

    move-result v8

    goto/16 :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Read more stream headers than expected, expected ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_4
    new-instance v9, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;

    invoke-direct {v9}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;-><init>()V

    iput-object v9, v1, Lorg/jcodec/containers/avi/AVIReader;->aviHeader:Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;

    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v9, v11, v12}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->aviHeader:Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;

    invoke-virtual {v11}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AVIH;->getStreams()I

    move-result v11

    new-array v12, v11, [Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;

    iput-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->streamHeaders:[Lorg/jcodec/containers/avi/AVIReader$AVITag_STRH;

    new-array v12, v11, [Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

    iput-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->streamFormats:[Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

    new-array v12, v11, [Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

    iput-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->openDmlSuperIndex:[Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlSuperIndex;

    move/from16 v17, v11

    move-object v11, v9

    move/from16 v9, v17

    goto/16 :goto_3

    :sswitch_5
    const v12, 0x73646976

    if-eq v8, v12, :cond_3

    const v12, 0x73647561

    if-ne v8, v12, :cond_2

    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->streamFormats:[Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

    new-instance v14, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;

    invoke-direct {v14}, Lorg/jcodec/containers/avi/AVIReader$AVITag_WaveFormatEx;-><init>()V

    aput-object v14, v12, v7

    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v14, v11, v12}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expected vids or auds got ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->streamFormats:[Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

    new-instance v14, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;

    invoke-direct {v14}, Lorg/jcodec/containers/avi/AVIReader$AVITag_BitmapInfoHeader;-><init>()V

    aput-object v14, v12, v7

    iget-object v12, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v14, v11, v12}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    :goto_0
    move-object v11, v14

    goto/16 :goto_3

    :sswitch_6
    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVIList;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVIList;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    move-object v11, v12

    check-cast v11, Lorg/jcodec/containers/avi/AVIReader$AVIList;

    invoke-virtual {v12}, Lorg/jcodec/containers/avi/AVIReader$AVIList;->getListType()I

    move-result v11

    const v14, 0x69766f6d

    if-ne v11, v14, :cond_4

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto :goto_1

    :sswitch_7
    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVIList;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVIList;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    :cond_4
    :goto_1
    move-object v11, v12

    goto/16 :goto_3

    :sswitch_8
    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->aviIndexes:Ljava/util/List;

    move-object v14, v12

    check-cast v14, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviIndex;

    invoke-interface {v11, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :goto_2
    invoke-virtual {v12, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_6

    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-direct {v12, v6, v14}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;-><init>(ZLorg/jcodec/common/io/DataReader;)V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-boolean v11, v1, Lorg/jcodec/containers/avi/AVIReader;->skipFrames:Z

    if-eqz v11, :cond_5

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto :goto_1

    :cond_5
    move-object v11, v12

    check-cast v11, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;

    invoke-virtual {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->getVideoPacket()[B

    move-result-object v11

    invoke-static {v11}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    goto :goto_1

    :cond_6
    const-string v14, "dc"

    invoke-virtual {v12, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_8

    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-direct {v12, v0, v14}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;-><init>(ZLorg/jcodec/common/io/DataReader;)V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    move-object v14, v12

    check-cast v14, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;

    invoke-virtual {v12, v10}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->setFrameNo(I)V

    add-int/lit8 v10, v10, 0x1

    invoke-static {v11}, Lorg/jcodec/containers/avi/AVIReader;->toFourCC(I)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x2

    invoke-virtual {v11, v6, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    iget-boolean v11, v1, Lorg/jcodec/containers/avi/AVIReader;->skipFrames:Z

    if-eqz v11, :cond_7

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto :goto_1

    :cond_7
    move-object v11, v12

    check-cast v11, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;

    invoke-virtual {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_VideoChunk;->getVideoPacket()[B

    move-result-object v11

    invoke-static {v11}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    goto :goto_1

    :cond_8
    const-string/jumbo v14, "wb"

    invoke-virtual {v12, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_9

    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AudioChunk;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto/16 :goto_1

    :cond_9
    const-string/jumbo v14, "tx"

    invoke-virtual {v12, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_a

    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto/16 :goto_1

    :cond_a
    const-string v14, "ix"

    invoke-virtual {v12, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_b

    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVITag_AviDmlStandardIndex;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    goto/16 :goto_1

    :cond_b
    new-instance v12, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;

    invoke-direct {v12}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;-><init>()V

    iget-object v14, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11, v14}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->read(ILorg/jcodec/common/io/DataReader;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v12, v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->skip(Lorg/jcodec/common/io/DataReader;)V

    goto/16 :goto_1

    :goto_3
    invoke-virtual {v11}, Lorg/jcodec/containers/avi/AVIReader$AVIChunk;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    iget-object v11, v1, Lorg/jcodec/containers/avi/AVIReader;->raf:Lorg/jcodec/common/io/DataReader;

    invoke-virtual {v11}, Lorg/jcodec/common/io/DataReader;->position()J

    move-result-wide v11

    sub-long v11, v4, v11

    iput-wide v11, v1, Lorg/jcodec/containers/avi/AVIReader;->fileLeft:J

    const-wide/16 v14, 0x0

    cmp-long v16, v11, v14

    if-gtz v16, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\tFile Left ["

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v1, Lorg/jcodec/containers/avi/AVIReader;->fileLeft:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\tParse time : "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr v4, v2

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jcodec/common/logging/Logger;->debug(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v1, Lorg/jcodec/containers/avi/AVIReader;->ps:Ljava/io/PrintStream;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/io/PrintStream;->close()V

    :cond_c
    return-void

    :cond_d
    :try_start_2
    new-instance v0, Lorg/jcodec/api/FormatException;

    const-string v2, "No RIFF header found"

    invoke-direct {v0, v2}, Lorg/jcodec/api/FormatException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    iget-object v2, v1, Lorg/jcodec/containers/avi/AVIReader;->ps:Ljava/io/PrintStream;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ljava/io/PrintStream;->close()V

    :cond_e
    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4

    :sswitch_data_0
    .sparse-switch
        0x31786469 -> :sswitch_8
        0x46464952 -> :sswitch_7
        0x5453494c -> :sswitch_6
        0x66727473 -> :sswitch_5
        0x68697661 -> :sswitch_4
        0x68727473 -> :sswitch_3
        0x6c727473 -> :sswitch_2
        0x6d676573 -> :sswitch_1
        0x78646e69 -> :sswitch_0
    .end sparse-switch
.end method
