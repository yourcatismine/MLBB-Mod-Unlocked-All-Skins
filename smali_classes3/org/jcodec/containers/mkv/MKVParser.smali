.class public Lorg/jcodec/containers/mkv/MKVParser;
.super Ljava/lang/Object;
.source "MKVParser.java"


# instance fields
.field private channel:Lorg/jcodec/common/io/SeekableByteChannel;

.field private trace:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/jcodec/containers/mkv/boxes/EbmlMaster;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    return-void
.end method

.method private closeElem(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/containers/mkv/boxes/EbmlMaster;",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/boxes/EbmlMaster;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {p2, p1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    :goto_0
    return-void
.end method

.method private nextElement()Lorg/jcodec/containers/mkv/boxes/EbmlBase;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v2}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v2}, Lorg/jcodec/containers/mkv/MKVParser;->readEbmlId(Lorg/jcodec/common/io/SeekableByteChannel;)[B

    move-result-object v2

    :goto_0
    if-nez v2, :cond_1

    invoke-virtual {p0, v2}, Lorg/jcodec/containers/mkv/MKVParser;->isKnownType([B)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v3}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-gez v5, :cond_1

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v2, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v2}, Lorg/jcodec/containers/mkv/MKVParser;->readEbmlId(Lorg/jcodec/common/io/SeekableByteChannel;)[B

    move-result-object v2

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v3}, Lorg/jcodec/containers/mkv/MKVParser;->readEbmlInt(Lorg/jcodec/common/io/SeekableByteChannel;)J

    move-result-wide v3

    invoke-static {v2, v0, v1}, Lorg/jcodec/containers/mkv/MKVType;->createById([BJ)Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v2

    iput-wide v0, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->offset:J

    iget-object v5, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v5}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v5

    sub-long/2addr v5, v0

    long-to-int v0, v5

    iput v0, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->typeSizeLength:I

    iget-object v0, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-interface {v0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    iput-wide v0, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->dataOffset:J

    long-to-int v0, v3

    iput v0, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->dataLen:I

    return-object v2
.end method

.method private openElem(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V
    .locals 0

    return-void
.end method

.method private possibleChild(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/boxes/EbmlBase;)Z
    .locals 2

    if-eqz p1, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Cluster:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Cluster:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Info:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->SeekHead:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Tracks:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Cues:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Attachments:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Tags:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Chapters:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p2, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-static {p1, p2}, Lorg/jcodec/containers/mkv/MKVType;->possibleChild(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/boxes/EbmlBase;)Z

    move-result p1

    return p1
.end method

.method public static readEbmlId(Lorg/jcodec/common/io/SeekableByteChannel;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p0}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    invoke-interface {p0}, Lorg/jcodec/common/io/SeekableByteChannel;->size()J

    move-result-wide v2

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    return-object v4

    :cond_0
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-interface {p0, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    invoke-static {v2}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->computeLength(B)I

    move-result v2

    if-nez v2, :cond_1

    return-object v4

    :cond_1
    if-le v2, v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-interface {p0, v0}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public static readEbmlInt(Lorg/jcodec/common/io/SeekableByteChannel;)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-interface {p0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-static {v3}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->computeLength(B)I

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-interface {p0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 p0, 0xff

    ushr-int v2, p0, v4

    and-int/2addr v2, v3

    int-to-long v2, v2

    :goto_0
    add-int/lit8 v4, v4, -0x1

    if-lez v4, :cond_0

    shl-long/2addr v2, v0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/2addr v5, p0

    int-to-long v5, v5

    or-long/2addr v2, v5

    goto :goto_0

    :cond_0
    return-wide v2

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Invalid ebml integer size."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public isKnownType([B)Z
    .locals 2

    iget-object v0, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/jcodec/containers/mkv/MKVType;->Cluster:Lorg/jcodec/containers/mkv/MKVType;

    iget-object v1, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    iget-object v1, v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-static {p1}, Lorg/jcodec/containers/mkv/MKVType;->isSpecifiedHeader([B)Z

    move-result p1

    return p1
.end method

.method public parse()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/jcodec/containers/mkv/boxes/EbmlMaster;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-direct {p0}, Lorg/jcodec/containers/mkv/MKVParser;->nextElement()Lorg/jcodec/containers/mkv/boxes/EbmlBase;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->id:[B

    invoke-virtual {p0, v2}, Lorg/jcodec/containers/mkv/MKVParser;->isKnownType([B)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unspecified header: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->id:[B

    invoke-static {v4}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->offset:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    :goto_1
    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0, v2, v1}, Lorg/jcodec/containers/mkv/MKVParser;->possibleChild(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Lorg/jcodec/containers/mkv/boxes/EbmlBase;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0, v2, v0}, Lorg/jcodec/containers/mkv/MKVParser;->closeElem(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Ljava/util/List;)V

    goto :goto_1

    :cond_1
    invoke-direct {p0, v1}, Lorg/jcodec/containers/mkv/MKVParser;->openElem(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    instance-of v2, v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->push(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    instance-of v2, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBin;

    if-eqz v2, :cond_4

    move-object v2, v1

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlBin;

    iget-object v3, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    iget-wide v4, v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->dataOffset:J

    iget v6, v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->dataLen:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    iget-wide v6, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->dataOffset:J

    iget v8, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->dataLen:I

    int-to-long v8, v8

    add-long/2addr v6, v8

    cmp-long v8, v4, v6

    if-gez v8, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    iget-wide v4, v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->dataOffset:J

    iget v3, v3, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->dataLen:I

    int-to-long v6, v3

    add-long/2addr v4, v6

    invoke-interface {v2, v4, v5}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    goto :goto_2

    :cond_3
    :try_start_0
    iget-object v3, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v2, v3}, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->readChannel(Lorg/jcodec/common/io/SeekableByteChannel;)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-virtual {v2, v1}, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;->add(Lorg/jcodec/containers/mkv/boxes/EbmlBase;)V

    goto/16 :goto_0

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->type:Lorg/jcodec/containers/mkv/MKVType;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " 0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->id:[B

    invoke-static {v5}, Lorg/jcodec/containers/mkv/util/EbmlUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Lorg/jcodec/containers/mkv/boxes/EbmlBin;->dataLen:I

    int-to-long v5, v2

    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " offset: 0x"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v1, Lorg/jcodec/containers/mkv/boxes/EbmlBase;->offset:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :cond_4
    instance-of v2, v1, Lorg/jcodec/containers/mkv/boxes/EbmlVoid;

    if-eqz v2, :cond_5

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlVoid;

    iget-object v2, p0, Lorg/jcodec/containers/mkv/MKVParser;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {v1, v2}, Lorg/jcodec/containers/mkv/boxes/EbmlVoid;->skip(Lorg/jcodec/common/io/SeekableByteChannel;)V

    goto/16 :goto_0

    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Currently there are no elements that are neither Master nor Binary, should never actually get here"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_3
    iget-object v1, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->peekFirst()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lorg/jcodec/containers/mkv/MKVParser;->trace:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mkv/boxes/EbmlMaster;

    invoke-direct {p0, v1, v0}, Lorg/jcodec/containers/mkv/MKVParser;->closeElem(Lorg/jcodec/containers/mkv/boxes/EbmlMaster;Ljava/util/List;)V

    goto :goto_3

    :cond_7
    return-object v0
.end method
