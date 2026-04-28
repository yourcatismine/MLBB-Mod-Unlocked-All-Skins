.class public Lorg/jcodec/containers/dpx/DPXReader;
.super Ljava/lang/Object;
.source "DPXReader.java"


# static fields
.field static final FILM_OFFSET:I = 0x680

.field static final IMAGEINFO_OFFSET:I = 0x300

.field static final IMAGESOURCE_OFFSET:I = 0x580

.field private static final READ_BUFFER_SIZE:I = 0xc00

.field public static final SDPX:I = 0x53445058

.field static final TVINFO_OFFSET:I = 0x780


# instance fields
.field private eof:Z

.field private final magic:I

.field private final readBuf:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc00

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/dpx/DPXReader;->initialRead(Ljava/nio/channels/ReadableByteChannel;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, p0, Lorg/jcodec/containers/dpx/DPXReader;->magic:I

    const v1, 0x53445058

    if-ne p1, v1, :cond_0

    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :goto_0
    return-void
.end method

.method static bcd2uint(I)I
    .locals 2

    and-int/lit8 v0, p0, 0xf

    shr-int/lit8 p0, p0, 0x4

    const/16 v1, 0x9

    if-gt v0, v1, :cond_1

    if-le p0, v1, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 p0, p0, 0xa

    add-int/2addr v0, p0

    return v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static date(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Date;
    .locals 2

    new-instance v0, Ljava/text/SimpleDateFormat;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, p1, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    :try_start_0
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private initialRead(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/jcodec/containers/dpx/DPXReader;->eof:Z

    :cond_0
    iget-object p1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method

.method public static readFile(Ljava/io/File;)Lorg/jcodec/containers/dpx/DPXReader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    :try_start_0
    new-instance v0, Lorg/jcodec/containers/dpx/DPXReader;

    invoke-direct {v0, p0}, Lorg/jcodec/containers/dpx/DPXReader;-><init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {p0}, Lorg/jcodec/common/io/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw v0
.end method

.method private static readFileInfo(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/FileHeader;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/dpx/FileHeader;

    invoke-direct {v0}, Lorg/jcodec/containers/dpx/FileHeader;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->imageOffset:I

    const/16 v1, 0x8

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->version:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->filesize:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->ditto:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->genericHeaderLength:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->industryHeaderLength:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->userHeaderLength:I

    const/16 v1, 0x64

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lorg/jcodec/containers/dpx/FileHeader;->filename:Ljava/lang/String;

    const/16 v2, 0x18

    invoke-static {p0, v2}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/jcodec/containers/dpx/DPXReader;->tryParseISO8601Date(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    iput-object v2, v0, Lorg/jcodec/containers/dpx/FileHeader;->created:Ljava/util/Date;

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->creator:Ljava/lang/String;

    const/16 v1, 0xc8

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lorg/jcodec/containers/dpx/FileHeader;->projectName:Ljava/lang/String;

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/FileHeader;->copyright:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    iput p0, v0, Lorg/jcodec/containers/dpx/FileHeader;->encKey:I

    return-object v0
.end method

.method private static readFilmInformationHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/FilmHeader;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/dpx/FilmHeader;

    invoke-direct {v0}, Lorg/jcodec/containers/dpx/FilmHeader;-><init>()V

    const/4 v1, 0x2

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lorg/jcodec/containers/dpx/FilmHeader;->idCode:Ljava/lang/String;

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lorg/jcodec/containers/dpx/FilmHeader;->type:Ljava/lang/String;

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/FilmHeader;->offset:Ljava/lang/String;

    const/4 v1, 0x6

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/FilmHeader;->prefix:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/FilmHeader;->count:Ljava/lang/String;

    const/16 v1, 0x20

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lorg/jcodec/containers/dpx/FilmHeader;->format:Ljava/lang/String;

    return-object v0
.end method

.method private static readImageInfoHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/ImageHeader;
    .locals 2

    new-instance v0, Lorg/jcodec/containers/dpx/ImageHeader;

    invoke-direct {v0}, Lorg/jcodec/containers/dpx/ImageHeader;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v0, Lorg/jcodec/containers/dpx/ImageHeader;->orientation:S

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v0, Lorg/jcodec/containers/dpx/ImageHeader;->numberOfImageElements:S

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageHeader;->pixelsPerLine:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageHeader;->linesPerImageElement:I

    new-instance v1, Lorg/jcodec/containers/dpx/ImageElement;

    invoke-direct {v1}, Lorg/jcodec/containers/dpx/ImageElement;-><init>()V

    iput-object v1, v0, Lorg/jcodec/containers/dpx/ImageHeader;->imageElement1:Lorg/jcodec/containers/dpx/ImageElement;

    iget-object v1, v0, Lorg/jcodec/containers/dpx/ImageHeader;->imageElement1:Lorg/jcodec/containers/dpx/ImageElement;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    iput p0, v1, Lorg/jcodec/containers/dpx/ImageElement;->dataSign:I

    return-object v0
.end method

.method private static readImageSourceHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/ImageSourceHeader;
    .locals 7

    new-instance v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;

    invoke-direct {v0}, Lorg/jcodec/containers/dpx/ImageSourceHeader;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->xOffset:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->yOffset:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->xCenter:F

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->yCenter:F

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->xOriginal:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->yOriginal:I

    const/16 v1, 0x64

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->sourceImageFilename:Ljava/lang/String;

    const/16 v1, 0x18

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->tryParseISO8601Date(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->sourceImageDate:Ljava/util/Date;

    const/16 v1, 0x20

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->deviceName:Ljava/lang/String;

    invoke-static {p0, v1}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->deviceSerial:Ljava/lang/String;

    const/4 v1, 0x4

    new-array v1, v1, [S

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/4 v3, 0x0

    aput-short v2, v1, v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/4 v4, 0x1

    aput-short v2, v1, v4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const/4 v5, 0x2

    aput-short v2, v1, v5

    const/4 v2, 0x3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v6

    aput-short v6, v1, v2

    iput-object v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->borderValidity:[S

    new-array v1, v5, [I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    aput v2, v1, v3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    aput p0, v1, v4

    iput-object v1, v0, Lorg/jcodec/containers/dpx/ImageSourceHeader;->aspectRatio:[I

    return-object v0
.end method

.method private static readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;
    .locals 3

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, p1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->readNullTermString(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readTelevisionInfoHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/TelevisionHeader;
    .locals 2

    new-instance v0, Lorg/jcodec/containers/dpx/TelevisionHeader;

    invoke-direct {v0}, Lorg/jcodec/containers/dpx/TelevisionHeader;-><init>()V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->timecode:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->userBits:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->interlace:B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->filedNumber:B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->videoSignalStarted:B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->zero:B

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->horSamplingRateHz:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->vertSampleRateHz:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->frameRate:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->timeOffset:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->gamma:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->blackLevel:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->blackGain:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->breakpoint:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->referenceWhiteLevel:I

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    iput p0, v0, Lorg/jcodec/containers/dpx/TelevisionHeader;->integrationTime:I

    return-object v0
.end method

.method static tryParseISO8601Date(Ljava/lang/String;)Ljava/util/Date;
    .locals 2

    invoke-static {p0}, Lorg/jcodec/common/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x13

    if-ne v0, v1, :cond_1

    const-string/jumbo v0, "yyyy:MM:dd:HH:mm:ss"

    invoke-static {p0, v0}, Lorg/jcodec/containers/dpx/DPXReader;->date(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x17

    if-ne v0, v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "00"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    const-string/jumbo v0, "yyyy:MM:dd:HH:mm:ss:Z"

    invoke-static {p0, v0}, Lorg/jcodec/containers/dpx/DPXReader;->date(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public parseMetadata()Lorg/jcodec/containers/dpx/DPXMetadata;
    .locals 3

    new-instance v0, Lorg/jcodec/containers/dpx/DPXMetadata;

    invoke-direct {v0}, Lorg/jcodec/containers/dpx/DPXMetadata;-><init>()V

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->readFileInfo(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/FileHeader;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->file:Lorg/jcodec/containers/dpx/FileHeader;

    iget-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->file:Lorg/jcodec/containers/dpx/FileHeader;

    iget v2, p0, Lorg/jcodec/containers/dpx/DPXReader;->magic:I

    iput v2, v1, Lorg/jcodec/containers/dpx/FileHeader;->magic:I

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    const/16 v2, 0x300

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->readImageInfoHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/ImageHeader;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->image:Lorg/jcodec/containers/dpx/ImageHeader;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    const/16 v2, 0x580

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->readImageSourceHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/ImageSourceHeader;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->imageSource:Lorg/jcodec/containers/dpx/ImageSourceHeader;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    const/16 v2, 0x680

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->readFilmInformationHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/FilmHeader;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->film:Lorg/jcodec/containers/dpx/FilmHeader;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    const/16 v2, 0x780

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Lorg/jcodec/containers/dpx/DPXReader;->readTelevisionInfoHeader(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/dpx/TelevisionHeader;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->television:Lorg/jcodec/containers/dpx/TelevisionHeader;

    iget-object v1, p0, Lorg/jcodec/containers/dpx/DPXReader;->readBuf:Ljava/nio/ByteBuffer;

    const/16 v2, 0x20

    invoke-static {v1, v2}, Lorg/jcodec/containers/dpx/DPXReader;->readNullTermString(Ljava/nio/ByteBuffer;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/jcodec/containers/dpx/DPXMetadata;->userId:Ljava/lang/String;

    return-object v0
.end method
