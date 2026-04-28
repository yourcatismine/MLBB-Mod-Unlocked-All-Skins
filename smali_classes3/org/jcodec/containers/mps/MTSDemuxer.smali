.class public Lorg/jcodec/containers/mps/MTSDemuxer;
.super Ljava/lang/Object;
.source "MTSDemuxer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;,
        Lorg/jcodec/containers/mps/MTSDemuxer$ProgramChannel;
    }
.end annotation


# instance fields
.field private channel:Lorg/jcodec/common/io/SeekableByteChannel;

.field private programs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/jcodec/containers/mps/MTSDemuxer$ProgramChannel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/jcodec/common/io/SeekableByteChannel;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->programs:Ljava/util/Map;

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-virtual {p0, p1}, Lorg/jcodec/containers/mps/MTSDemuxer;->findPrograms(Lorg/jcodec/common/io/SeekableByteChannel;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->programs:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lorg/jcodec/containers/mps/MTSDemuxer$ProgramChannel;

    invoke-direct {v3, p0}, Lorg/jcodec/containers/mps/MTSDemuxer$ProgramChannel;-><init>(Lorg/jcodec/containers/mps/MTSDemuxer;)V

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    return-void
.end method

.method static synthetic access$000(Lorg/jcodec/containers/mps/MTSDemuxer;)Lorg/jcodec/common/io/SeekableByteChannel;
    .locals 0

    iget-object p0, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    return-object p0
.end method

.method static synthetic access$100(Lorg/jcodec/containers/mps/MTSDemuxer;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lorg/jcodec/containers/mps/MTSDemuxer;->readAndDispatchNextTSPacket()Z

    move-result p0

    return p0
.end method

.method public static parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;
    .locals 5

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x47

    invoke-static {v1, v0}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    and-int/lit16 v1, v0, 0x1fff

    shr-int/lit8 v0, v0, 0xe

    const/4 v2, 0x1

    and-int/2addr v0, v2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v4, v3, 0x20

    if-eqz v4, :cond_0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v4, v2

    sub-int/2addr v4, v2

    invoke-static {p0, v4}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_0
    new-instance v4, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    and-int/lit8 v0, v3, 0x10

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    invoke-direct {v4, v1, v2, p0}, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;-><init>(IZLjava/nio/ByteBuffer;)V

    return-object v4
.end method

.method public static probe(Ljava/nio/ByteBuffer;)I
    .locals 7

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    new-instance v0, Lorg/jcodec/common/IntObjectMap;

    invoke-direct {v0}, Lorg/jcodec/common/IntObjectMap;-><init>()V

    :cond_0
    :goto_0
    const/16 v1, 0xbc

    :try_start_0
    invoke-static {p0, v1}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-ge v3, v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v2}, Lorg/jcodec/containers/mps/MTSDemuxer;->parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    iget v2, v1, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->pid:I

    invoke-virtual {v0, v2}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_3

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget v3, v1, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->pid:I

    invoke-virtual {v0, v3, v2}, Lorg/jcodec/common/IntObjectMap;->put(ILjava/lang/Object;)V

    :cond_3
    iget-object v3, v1, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->payload:Ljava/nio/ByteBuffer;

    if-eqz v3, :cond_0

    iget-object v1, v1, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->payload:Ljava/nio/ByteBuffer;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :goto_1
    invoke-virtual {v0}, Lorg/jcodec/common/IntObjectMap;->keys()[I

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v3, v1, :cond_6

    aget v5, p0, v3

    invoke-virtual {v0, v5}, Lorg/jcodec/common/IntObjectMap;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lorg/jcodec/common/io/NIOUtils;->combineBuffers(Ljava/lang/Iterable;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-static {v6}, Lorg/jcodec/containers/mps/MPSDemuxer;->probe(Ljava/nio/ByteBuffer;)I

    move-result v6

    if-le v6, v4, :cond_5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x14

    if-le v4, v5, :cond_4

    const/16 v4, 0x32

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    :goto_3
    add-int/2addr v4, v6

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    return v4
.end method

.method private readAndDispatchNextTSPacket()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->channel:Lorg/jcodec/common/io/SeekableByteChannel;

    invoke-static {v0}, Lorg/jcodec/containers/mps/MTSDemuxer;->readPacket(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v1, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->programs:Ljava/util/Map;

    iget v2, v0, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->pid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jcodec/containers/mps/MTSDemuxer$ProgramChannel;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lorg/jcodec/containers/mps/MTSDemuxer$ProgramChannel;->storePacket(Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;)V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public static readPacket(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xbc

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {p0, v1}, Lorg/jcodec/common/io/NIOUtils;->readFromChannel(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/ByteBuffer;)I

    move-result p0

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-static {v1}, Lorg/jcodec/containers/mps/MTSDemuxer;->parsePacket(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public findPrograms(Lorg/jcodec/common/io/SeekableByteChannel;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jcodec/common/io/SeekableByteChannel;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Lorg/jcodec/common/io/SeekableByteChannel;->position()J

    move-result-wide v0

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v4

    mul-int/lit16 v4, v4, 0x1f4

    if-ge v3, v4, :cond_1

    :cond_0
    invoke-static {p1}, Lorg/jcodec/containers/mps/MTSDemuxer;->readPacket(Ljava/nio/channels/ReadableByteChannel;)Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;

    move-result-object v4

    if-nez v4, :cond_2

    :cond_1
    invoke-interface {p1, v0, v1}, Lorg/jcodec/common/io/SeekableByteChannel;->setPosition(J)Lorg/jcodec/common/io/SeekableByteChannel;

    return-object v2

    :cond_2
    iget-object v5, v4, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->payload:Ljava/nio/ByteBuffer;

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    iget-object v5, v4, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->payload:Ljava/nio/ByteBuffer;

    iget v6, v4, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->pid:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    and-int/lit16 v5, v5, -0x100

    const/16 v6, 0x100

    if-ne v5, v6, :cond_4

    iget v4, v4, Lorg/jcodec/containers/mps/MTSDemuxer$MTSPacket;->pid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public getProgram(I)Ljava/nio/channels/ReadableByteChannel;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->programs:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/nio/channels/ReadableByteChannel;

    return-object p1
.end method

.method public getPrograms()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MTSDemuxer;->programs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
