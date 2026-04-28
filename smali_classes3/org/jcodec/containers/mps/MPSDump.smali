.class public Lorg/jcodec/containers/mps/MPSDump;
.super Ljava/lang/Object;
.source "MPSDump.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;
    }
.end annotation


# static fields
.field private static final ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final DUMP_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final STOP_AT:Lorg/jcodec/common/tools/MainUtils$Flag;


# instance fields
.field protected ch:Ljava/nio/channels/ReadableByteChannel;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "dump-from"

    const-string v2, "Stop reading at timestamp"

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/mps/MPSDump;->DUMP_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v1, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v2, "stop-at"

    const-string v3, "Start dumping from timestamp"

    invoke-direct {v1, v2, v3}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lorg/jcodec/containers/mps/MPSDump;->STOP_AT:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    sput-object v2, Lorg/jcodec/containers/mps/MPSDump;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>(Ljava/nio/channels/ReadableByteChannel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/mps/MPSDump;->ch:Ljava/nio/channels/ReadableByteChannel;

    return-void
.end method

.method private static getPesPayload(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 4

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    :goto_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const/16 v3, 0x1b9

    if-lt v2, v3, :cond_0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v1

    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-static {v0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->gotoNextMarker(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static main1([Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/jcodec/containers/mps/MPSDump;->ALL_FLAGS:[Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-static {p0, v1}, Lorg/jcodec/common/tools/MainUtils;->parseArguments([Ljava/lang/String;[Lorg/jcodec/common/tools/MainUtils$Flag;)Lorg/jcodec/common/tools/MainUtils$Cmd;

    move-result-object p0

    iget-object v2, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    const-string p0, "file name"

    filled-new-array {p0}, [Ljava/lang/String;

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
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/jcodec/common/tools/MainUtils$Cmd;->args:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/jcodec/common/io/NIOUtils;->readableChannel(Ljava/io/File;)Lorg/jcodec/common/io/FileChannelWrapper;

    move-result-object v0

    sget-object v1, Lorg/jcodec/containers/mps/MPSDump;->DUMP_FROM:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v1}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Long;

    move-result-object v1

    sget-object v2, Lorg/jcodec/containers/mps/MPSDump;->STOP_AT:Lorg/jcodec/common/tools/MainUtils$Flag;

    invoke-virtual {p0, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getLongFlag(Lorg/jcodec/common/tools/MainUtils$Flag;)Ljava/lang/Long;

    move-result-object p0

    new-instance v2, Lorg/jcodec/containers/mps/MPSDump;

    invoke-direct {v2, v0}, Lorg/jcodec/containers/mps/MPSDump;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    invoke-virtual {v2, v1, p0}, Lorg/jcodec/containers/mps/MPSDump;->dump(Ljava/lang/Long;Ljava/lang/Long;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {v0}, Lorg/jcodec/common/io/NIOUtils;->closeQuietly(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static skipToNextPES(Ljava/nio/ByteBuffer;)V
    .locals 2

    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/16 v1, 0x1bd

    if-lt v0, v1, :cond_0

    const/16 v1, 0x1ff

    if-gt v0, v1, :cond_0

    const/16 v1, 0x1be

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    invoke-static {p0}, Lorg/jcodec/codecs/mpeg12/MPEGUtil;->gotoNextMarker(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private transferRemainder(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public dump(Ljava/lang/Long;Ljava/lang/Long;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x100000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move-object v5, v1

    move-object v6, v5

    :goto_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    int-to-long v7, v7

    sub-long/2addr v3, v7

    invoke-virtual {p0, v0}, Lorg/jcodec/containers/mps/MPSDump;->fillBuffer(Ljava/nio/ByteBuffer;)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    const/4 v8, 0x4

    if-ge v7, v8, :cond_1

    :goto_1
    return-void

    :cond_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v3, v7

    :cond_2
    if-eqz v6, :cond_4

    iget v7, v6, Lorg/jcodec/containers/mps/PESPacket;->length:I

    if-lez v7, :cond_4

    iget v7, v6, Lorg/jcodec/containers/mps/PESPacket;->length:I

    sub-int/2addr v7, v2

    add-int/lit8 v7, v7, 0x6

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    if-gt v7, v8, :cond_3

    invoke-static {v0, v7}, Lorg/jcodec/common/io/NIOUtils;->read(Ljava/nio/ByteBuffer;I)Ljava/nio/ByteBuffer;

    move-result-object v7

    goto :goto_2

    :cond_3
    move-object v7, v1

    goto :goto_2

    :cond_4
    invoke-static {v0}, Lorg/jcodec/containers/mps/MPSDump;->getPesPayload(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v7

    :goto_2
    if-nez v7, :cond_5

    goto :goto_4

    :cond_5
    if-eqz v6, :cond_6

    invoke-virtual {p0, v6, v2, v7}, Lorg/jcodec/containers/mps/MPSDump;->logPes(Lorg/jcodec/containers/mps/PESPacket;ILjava/nio/ByteBuffer;)V

    :cond_6
    if-eqz v5, :cond_7

    if-eqz v6, :cond_7

    iget v8, v6, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    const/16 v9, 0xe0

    if-lt v8, v9, :cond_7

    iget v6, v6, Lorg/jcodec/containers/mps/PESPacket;->streamId:I

    const/16 v8, 0xef

    if-gt v6, v8, :cond_7

    invoke-static {v5, v7}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;->access$000(Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;Ljava/nio/ByteBuffer;)V

    :cond_7
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    const/16 v7, 0x20

    if-ge v6, v7, :cond_8

    :goto_3
    move-object v6, v1

    goto :goto_4

    :cond_8
    invoke-static {v0}, Lorg/jcodec/containers/mps/MPSDump;->skipToNextPES(Ljava/nio/ByteBuffer;)V

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    if-ge v6, v7, :cond_9

    goto :goto_3

    :goto_4
    invoke-direct {p0, v0}, Lorg/jcodec/containers/mps/MPSDump;->transferRemainder(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    goto :goto_0

    :cond_9
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    int-to-long v6, v6

    sub-long v6, v3, v6

    invoke-static {v0, v6, v7}, Lorg/jcodec/containers/mps/MPSUtils;->readPESHeader(Ljava/nio/ByteBuffer;J)Lorg/jcodec/containers/mps/PESPacket;

    move-result-object v6

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    sub-int v2, v7, v2

    if-eqz p1, :cond_a

    iget-wide v7, v6, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v11, v7, v9

    if-ltz v11, :cond_a

    new-instance v5, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;

    invoke-direct {v5}, Lorg/jcodec/containers/mps/MPSDump$MPEGVideoAnalyzer;-><init>()V

    :cond_a
    if-eqz p2, :cond_2

    iget-wide v7, v6, Lorg/jcodec/containers/mps/PESPacket;->pts:J

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v11, v7, v9

    if-ltz v11, :cond_2

    return-void
.end method

.method protected fillBuffer(Ljava/nio/ByteBuffer;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lorg/jcodec/containers/mps/MPSDump;->ch:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v0, p1}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    return p1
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

    const-string v2, ") ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lorg/jcodec/containers/mps/PESPacket;->pos:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    add-int/2addr p3, p2

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "], pts: "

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
