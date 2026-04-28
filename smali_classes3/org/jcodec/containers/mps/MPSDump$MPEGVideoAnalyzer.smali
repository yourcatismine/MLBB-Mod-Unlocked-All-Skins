.class Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;
.super Ljava/lang/Object;
.source "MPSDump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/mps/MPSDump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MPEGVideoAnalyzer"
.end annotation


# instance fields
.field private bselBufInd:I

.field private bselOffset:I

.field private bselPayload:Ljava/nio/ByteBuffer;

.field private bselStartCode:I

.field private curBufInd:I

.field private nextStartCode:I

.field private picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

.field private pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

.field private prevBufSize:I

.field private sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

.field private sequenceHeader:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->nextStartCode:I

    const/high16 v0, 0x100000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselPayload:Ljava/nio/ByteBuffer;

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;Ljava/nio/ByteBuffer;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->analyzeMpegVideoPacket(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method private analyzeMpegVideoPacket(Ljava/nio/ByteBuffer;)V
    .locals 5

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselPayload:Ljava/nio/ByteBuffer;

    iget v3, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->nextStartCode:I

    shr-int/lit8 v3, v3, 0x18

    int-to-byte v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->nextStartCode:I

    shl-int/lit8 v2, v2, 0x8

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    iput v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->nextStartCode:I

    const/16 v3, 0x100

    if-lt v2, v3, :cond_0

    const/16 v3, 0x1b8

    if-gt v2, v3, :cond_0

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselPayload:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselPayload:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselStartCode:I

    if-eqz v2, :cond_2

    iget v3, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselBufInd:I

    iget v4, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->curBufInd:I

    if-eq v3, v4, :cond_1

    iget v3, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselOffset:I

    iget v4, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->prevBufSize:I

    sub-int/2addr v3, v4

    iput v3, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselOffset:I

    :cond_1
    iget v3, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselOffset:I

    iget-object v4, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselPayload:Ljava/nio/ByteBuffer;

    invoke-direct {p0, v2, v3, v4}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBSEl(IILjava/nio/ByteBuffer;)V

    :cond_2
    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselPayload:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->nextStartCode:I

    iput v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselStartCode:I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselOffset:I

    iget v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->curBufInd:I

    iput v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->bselBufInd:I

    goto :goto_0

    :cond_3
    iget p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->curBufInd:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->curBufInd:I

    iput v1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->prevBufSize:I

    return-void
.end method

.method private convertName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "([A-Z])"

    const-string v1, " $1"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "^ "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dumpBSEl(IILjava/nio/ByteBuffer;)V
    .locals 4

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x1

    aput-object p2, v1, v2

    const-string p2, "marker: 0x%02x [@%d] ( "

    invoke-static {p2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    const/16 p2, 0x100

    if-ne p1, p2, :cond_0

    invoke-direct {p0, p3}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpPictureHeader(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x1af

    if-gt p1, p2, :cond_1

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-array p3, v2, [Ljava/lang/Object;

    add-int/lit16 p1, p1, -0x101

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, v3

    const-string/jumbo p1, "slice @0x%02x"

    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object p3, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->BLACK:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    invoke-static {p1, p3, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/16 p2, 0x1b3

    if-ne p1, p2, :cond_2

    invoke-direct {p0, p3}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpSequenceHeader(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_2
    const/16 p2, 0x1b5

    if-ne p1, p2, :cond_3

    invoke-direct {p0, p3}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpExtension(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_3
    const/16 p2, 0x1b8

    if-ne p1, p2, :cond_4

    invoke-direct {p0, p3}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpGroupHeader(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    :cond_4
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "--"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    :goto_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, " )"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private dumpBin(Ljava/lang/Object;)Ljava/lang/String;
    .locals 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lorg/jcodec/platform/Platform;->getFields(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_4

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v3

    if-eqz v3, :cond_3

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v1, v2

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->convertName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-eqz v3, :cond_1

    :try_start_0
    aget-object v3, v1, v2

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    :catch_0
    nop

    goto :goto_1

    :cond_1
    aget-object v3, v1, v2

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-direct {p0, v3}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string v3, "N/A"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_3

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const-string p1, ">"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private dumpCopyrightExtension(Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "copyright extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpExtension(Ljava/nio/ByteBuffer;)V
    .locals 5

    invoke-static {p1}, Lorg/jcodec/common/io/BitReader;->createBitReader(Ljava/nio/ByteBuffer;)Lorg/jcodec/common/io/BitReader;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lorg/jcodec/common/io/BitReader;->readNBit(I)I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    const-string v3, "extension "

    const/4 v4, 0x1

    if-nez v2, :cond_4

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->sequenceHeader:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    if-eqz v0, :cond_3

    if-eq v1, v4, :cond_2

    const/4 v0, 0x2

    if-eq v1, v0, :cond_1

    const/4 v0, 0x5

    if-eq v1, v0, :cond_0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    invoke-static {v0, v1, v4}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_0
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpSequenceScalableExtension(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;)V

    goto/16 :goto_0

    :cond_1
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpSequenceDisplayExtension(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;)V

    goto/16 :goto_0

    :cond_2
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpSequenceExtension(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;)V

    goto/16 :goto_0

    :cond_3
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "dangling extension "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    invoke-static {v0, v1, v4}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 v2, 0x3

    if-eq v1, v2, :cond_a

    if-eq v1, v0, :cond_9

    const/4 v0, 0x7

    if-eq v1, v0, :cond_8

    const/16 v0, 0x8

    if-eq v1, v0, :cond_7

    const/16 v0, 0x9

    if-eq v1, v0, :cond_6

    const/16 v0, 0x10

    if-eq v1, v0, :cond_5

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    invoke-static {v0, v1, v4}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpPictureTemporalScalableExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;)V

    goto :goto_0

    :cond_6
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpPictureSpatialScalableExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;)V

    goto :goto_0

    :cond_7
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpPictureCodingExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;)V

    goto :goto_0

    :cond_8
    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->sequenceHeader:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    invoke-static {p1, v1, v0}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;->read(Lorg/jcodec/common/io/BitReader;Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpPictureDisplayExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;)V

    goto :goto_0

    :cond_9
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpCopyrightExtension(Lorg/jcodec/codecs/mpeg12/bitstream/CopyrightExtension;)V

    goto :goto_0

    :cond_a
    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;->read(Lorg/jcodec/common/io/BitReader;)Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpQuantMatrixExtension(Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;)V

    :cond_b
    :goto_0
    return-void
.end method

.method private dumpGroupHeader(Ljava/nio/ByteBuffer;)V
    .locals 4

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;

    move-result-object p1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "group header <closed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->isClosedGop()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ",broken link:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->isBrokenLink()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->getTimeCode()Lorg/jcodec/common/model/TapeTimecode;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ",timecode:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/GOPHeader;->getTimeCode()Lorg/jcodec/common/model/TapeTimecode;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jcodec/common/model/TapeTimecode;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ">"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->MAGENTA:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpPictureCodingExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "picture coding extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpPictureDisplayExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureDisplayExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "picture display extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpPictureHeader(Ljava/nio/ByteBuffer;)V
    .locals 4

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "picture header <type:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v1, "I"

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->picture_coding_type:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    const-string v1, "P"

    goto :goto_0

    :cond_1
    const-string v1, "B"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", temp_ref:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    iget v1, v1, Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;->temporal_reference:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->BROWN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    invoke-static {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpPictureSpatialScalableExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureSpatialScalableExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "picture spatial scalable extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpPictureTemporalScalableExtension(Lorg/jcodec/codecs/mpeg12/bitstream/PictureTemporalScalableExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "picture temporal scalable extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpQuantMatrixExtension(Lorg/jcodec/codecs/mpeg12/bitstream/QuantMatrixExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "quant matrix extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpSequenceDisplayExtension(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceDisplayExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sequence display extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpSequenceExtension(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sequence extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpSequenceHeader(Ljava/nio/ByteBuffer;)V
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->picHeader:Lorg/jcodec/codecs/mpeg12/bitstream/PictureHeader;

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->pictureCodingExtension:Lorg/jcodec/codecs/mpeg12/bitstream/PictureCodingExtension;

    iput-object v0, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->sequenceExtension:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceExtension;

    invoke-static {p1}, Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;->read(Ljava/nio/ByteBuffer;)Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->sequenceHeader:Lorg/jcodec/codecs/mpeg12/bitstream/SequenceHeader;

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v0, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->BLUE:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v1, 0x1

    const-string/jumbo v2, "sequence header"

    invoke-static {v2, v0, v1}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method

.method private dumpSequenceScalableExtension(Lorg/jcodec/codecs/mpeg12/bitstream/SequenceScalableExtension;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sequence scalable extension "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->dumpBin(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lorg/jcodec/common/tools/MainUtils$ANSIColor;->GREEN:Lorg/jcodec/common/tools/MainUtils$ANSIColor;

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils;->colorBright(Ljava/lang/String;Lorg/jcodec/common/tools/MainUtils$ANSIColor;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    return-void
.end method
