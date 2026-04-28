.class public Lorg/jcodec/containers/mps/MTSDump;
.super Lorg/jcodec/containers/mps/MPSDump;
.source "MTSDump.java"


# static fields
.field private static final ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final DUMP_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final STOP_AT:Lorg/jcodec/common/tools/MainUtils$Flag;


# instance fields
.field private buf:Ljava/nio/ByteBuffer;

.field private globalPayload:I

.field private guid:I

.field private nums:[I

.field private payloads:[I

.field private prevNums:[I

.field private prevPayloads:[I

.field private tsBuf:Ljava/nio/ByteBuffer;

.field private tsNo:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "dump-from"

    const-string v2, "Stop reading at timestamp"

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mps/MTSDump;->DUMP_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v1, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v2, "stop-at"

    const-string v3, "Start dumping from timestamp"

    invoke-direct {v1, v2, v3}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lorg/jcodec/containers/mps/MTSDump;->STOP_AT:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    sput-object v2, Lorg/jcodec/containers/mps/MTSDump;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>(Ljava/nio/channels/ReadableByteChannel;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/jcodec/containers/mps/MPSDump;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    const p1, 0x2f000

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->buf:Ljava/nio/ByteBuffer;

    const/16 p1, 0xbc

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    iput p2, p0, Lorg/jcodec/containers/mps/MTSDump;->guid:I

    iget-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method private static dumpProgramPids(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const v1, 0x1d6000

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    const/16 v3, 0xbc

    rem-int/2addr v2, v3

    sub-int/2addr p0, v2

    invoke-virtual {v1, p0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const/4 p0, -0x1

    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v1, v3}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x47

    invoke-static {v5, v4}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    and-int/lit16 v5, v4, 0x1fff

    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->println(I)V

    if-eqz v5, :cond_1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz v5, :cond_2

    if-ne v5, p0, :cond_0

    :cond_2
    shr-int/lit8 v4, v4, 0xe

    const/4 v6, 0x1

    and-int/2addr v4, v6

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    and-int/lit8 v7, v7, 0x20

    if-eqz v7, :cond_3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    invoke-static {v2, v7}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_3
    if-ne v4, v6, :cond_4

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    invoke-static {v2, v4}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_4
    if-nez v5, :cond_5

    invoke-static {v2}, Lorg/jcodec/containers/mps/psi/PATSection;->parsePAT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PATSection;

    move-result-object p0

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/psi/PATSection;->getPrograms()Lorg/jcodec/common/IntIntMap;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jcodec/common/IntIntMap;->values()[I

    move-result-object v2

    const/4 v4, 0x0

    aget v2, v2, v4

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSDump;->printPat(Lorg/jcodec/containers/mps/psi/PATSection;)V

    move p0, v2

    goto :goto_0

    :cond_5
    if-ne v5, p0, :cond_0

    invoke-static {v2}, Lorg/jcodec/containers/mps/psi/PMTSection;->parsePMT(Ljava/nio/ByteBuffer;)Lorg/jcodec/containers/mps/psi/PMTSection;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSDump;->printPmt(Lorg/jcodec/containers/mps/psi/PMTSection;)V

    return-void

    :cond_6
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto :goto_1

    :cond_7
    return-void
.end method

.method public static main2([Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/jcodec/containers/mps/MTSDump;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v1}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    iget-object v2, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    const-string p0, "file name"

    const-string v2, "guid"

    filled-new-array {p0, v2}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {v1, p0}, Lorg/jcodec/common/tools/MainUtils;->printHelp([Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    if-ne v1, v3, :cond_1

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "MTS programs:"

    invoke-virtual {v1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    aget-object p0, p0, v2

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object p0

    invoke-static {p0}, Lorg/jcodec/containers/mps/MTSDump;->dumpProgramPids(Ljava/nio/channels/ReadableByteChannel;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :cond_1
    :try_start_2
    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    aget-object v2, v4, v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/mps/MTSDump;->DUMP_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Long;

    move-result-object v1

    sget-object v2, Lorg/jcodec/containers/mps/MTSDump;->STOP_AT:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Long;

    move-result-object v2

    new-instance v4, Lorg/jcodec/containers/mps/MTSDump;

    iget-object p0, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-direct {v4, v0, p0}, Lorg/jcodec/containers/mps/MTSDump;-><init>(Ljava/nio/channels/ReadableByteChannel;I)V

    invoke-virtual {v4, v1, v2}, Lorg/jcodec/containers/mps/MTSDump;->dump(Ljava/lang/Long;Ljava/lang/Long;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p0
.end method

.method private mapPos(J)I
    .locals 5

    iget v0, p0, Lorg/jcodec/containers/mps/MTSDump;->globalPayload:I

    iget-object v1, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    iget-object v2, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    aget v2, v2, v1

    sub-int/2addr v0, v2

    int-to-long v2, v0

    cmp-long v4, v2, p1

    if-gtz v4, :cond_0

    iget-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    aget p1, p1, v1

    return p1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lorg/jcodec/containers/mps/MTSDump;->prevPayloads:[I

    if-eqz v1, :cond_3

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    :goto_1
    if-ltz v1, :cond_3

    iget-object v2, p0, Lorg/jcodec/containers/mps/MTSDump;->prevPayloads:[I

    aget v2, v2, v1

    sub-int/2addr v0, v2

    int-to-long v2, v0

    cmp-long v4, v2, p1

    if-gtz v4, :cond_2

    iget-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->prevNums:[I

    aget p1, p1, v1

    return p1

    :cond_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method private static printPat(Lorg/jcodec/containers/mps/psi/PATSection;)V
    .locals 7

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/psi/PATSection;->getPrograms()Lorg/jcodec/common/IntIntMap;

    move-result-object p0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "PAT: "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jcodec/common/IntIntMap;->keys()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, v0, v2

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Lorg/jcodec/common/IntIntMap;->get(I)I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->println()V

    return-void
.end method

.method private static printPmt(Lorg/jcodec/containers/mps/psi/PMTSection;)V
    .locals 6

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "PMT: "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/jcodec/containers/mps/psi/PMTSection;->getStreams()[Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getPid()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getStreamTypeTag()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/jcodec/containers/mps/psi/PMTSection$PMTStream;->getDesctiptors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jcodec/containers/mps/MPSUtils$MPEGMediaDescriptor;

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v3}, Lorg/jcodec/common/tools/ToJSON;->toJSON(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljava/io/PrintStream;->println()V

    return-void
.end method


# virtual methods
.method public fillBuffer(Ljava/nio/ByteBuffer;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v0

    invoke-static {}, Lorg/jcodec/common/IntArrayList;->createIntArrayList()Lorg/jcodec/common/IntArrayList;

    move-result-object v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    :try_start_0
    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    iget-object v5, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v3

    const/16 v4, 0xbc

    if-nez v3, :cond_2

    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->buf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v5, p0, Lorg/jcodec/containers/mps/MTSDump;->ch:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v5, v3}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    if-eq v3, v2, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-int v6, v2, p1

    :cond_0
    iget-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->prevPayloads:[I

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    iget-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->prevNums:[I

    invoke-virtual {v1}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object p1

    iput-object p1, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    return v6

    :cond_1
    :try_start_1
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v6

    rem-int/2addr v6, v4

    sub-int/2addr v5, v6

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iput-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->buf:Ljava/nio/ByteBuffer;

    :cond_2
    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->buf:Ljava/nio/ByteBuffer;

    invoke-static {v3, v4}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x47

    invoke-static {v4, v3}, Lorg/jcodec/common/Assert;->assertEquals(II)V

    iget v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsNo:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsNo:I

    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    iget-object v4, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    and-int/lit16 v3, v3, 0x1fff

    iget v4, p0, Lorg/jcodec/containers/mps/MTSDump;->guid:I

    if-eq v3, v4, :cond_3

    goto/16 :goto_0

    :cond_3
    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_4

    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    invoke-static {v3, v4}, Lorg/jcodec/common/io/NIOUtils;->skip(Ljava/nio/ByteBuffer;I)I

    :cond_4
    iget v3, p0, Lorg/jcodec/containers/mps/MTSDump;->globalPayload:I

    iget-object v4, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lorg/jcodec/containers/mps/MTSDump;->globalPayload:I

    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-virtual {v0, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsNo:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Lorg/jcodec/common/IntArrayList;->add(I)V

    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    iget-object v5, p0, Lorg/jcodec/containers/mps/MTSDump;->tsBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    :cond_5
    iget-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    iput-object v3, p0, Lorg/jcodec/containers/mps/MTSDump;->prevPayloads:[I

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    iget-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->prevNums:[I

    invoke-virtual {v1}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    sub-int/2addr v2, p1

    return v2

    :catchall_0
    move-exception p1

    iget-object v2, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    iput-object v2, p0, Lorg/jcodec/containers/mps/MTSDump;->prevPayloads:[I

    invoke-virtual {v0}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->payloads:[I

    iget-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->prevNums:[I

    invoke-virtual {v1}, Lorg/jcodec/common/IntArrayList;->toArray()[I

    move-result-object v0

    iput-object v0, p0, Lorg/jcodec/containers/mps/MTSDump;->nums:[I

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method protected logPes(Lorg/jcodec/containers/mps/PESPacket;ILjava/nio/ByteBuffer;)V
    .locals 4

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    const/16 v3, 0xe0

    if-lt v2, v3, :cond_0

    const-string/jumbo v2, "video"

    goto :goto_0

    :cond_0
    const-string v2, "audio"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") [ts#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lorg/jcodec/containers/mps/PESPacket;->pos:J

    invoke-direct {p0, v2, v3}, Lorg/jcodec/containers/mps/MTSDump;->mapPos(J)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "b], pts: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p2, p1, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", dts: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p1, p1, Lorg/jcodec/containers/mps/PESPacket;->dts:J

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
