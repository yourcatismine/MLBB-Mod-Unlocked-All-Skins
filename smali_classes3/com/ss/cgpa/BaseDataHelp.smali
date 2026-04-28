.class public abstract Lcom/ss/cgpa/BaseDataHelp;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lcom/ss/cgpa/SocketChannelStream;


# instance fields
.field private debugTag:Ljava/lang/String;

.field private lock:Ljava/util/concurrent/locks/ReentrantLock;

.field private final maxBuferSizes:I

.field private final maxCacheWriteMsgCount:I

.field private msgSn:I

.field protected nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

.field private readByteBuffer:Ljava/nio/ByteBuffer;

.field private readCgpMsgs:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private writeByteBuffer:Ljava/nio/ByteBuffer;

.field private writeMsgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    const/16 v0, 0x2000

    iput v0, p0, Lcom/ss/cgpa/BaseDataHelp;->maxBuferSizes:I

    const/16 v1, 0x400

    iput v1, p0, Lcom/ss/cgpa/BaseDataHelp;->maxCacheWriteMsgCount:I

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->readCgpMsgs:Ljava/util/Queue;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeByteBuffer:Ljava/nio/ByteBuffer;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Lcom/ss/cgpa/NativeDataHelp;

    invoke-direct {v0}, Lcom/ss/cgpa/NativeDataHelp;-><init>()V

    iput-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->debugTag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 4

    :goto_0
    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {v0, v2, v3}, Lcom/ss/cgpa/NativeDataHelp;->freeMsgInfo(J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public abstract decryptMsg([B)[B
.end method

.method public abstract encryptMsg([B)[B
.end method

.method public fastWriteMsg(J)Z
    .locals 5

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x400

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return v2

    :cond_0
    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    if-lez p1, :cond_2

    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    iget v3, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    invoke-virtual {p1, v0, v1, v3}, Lcom/ss/cgpa/NativeDataHelp;->packCgpMsgInfo(JI)[B

    move-result-object p1

    array-length v3, p1

    iget-object v4, p0, Lcom/ss/cgpa/BaseDataHelp;->writeByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    if-le v3, v4, :cond_1

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/ss/cgpa/BaseDataHelp;->writeByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget p1, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {p1, v0, v1}, Lcom/ss/cgpa/NativeDataHelp;->freeMsgInfo(J)V

    goto :goto_0

    :cond_2
    :goto_1
    return p2
.end method

.method public getReadByteBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getWriteByteBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeByteBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public procByteBuffer()Z
    .locals 9

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v1, v0, [B

    iget-object v2, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    :goto_0
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v3

    if-lez v3, :cond_1

    iget-object v4, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {v4, v1}, Lcom/ss/cgpa/NativeDataHelp;->unpackCgpMsgInfo([B)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-nez v8, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {v3, v4, v5}, Lcom/ss/cgpa/NativeDataHelp;->getCgpMsgInfoSizes(J)I

    move-result v3

    int-to-long v6, v3

    invoke-virtual {v2, v6, v7}, Ljava/io/ByteArrayInputStream;->skip(J)J

    iget-object v3, p0, Lcom/ss/cgpa/BaseDataHelp;->readCgpMsgs:Ljava/util/Queue;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    :goto_1
    const/4 v4, 0x0

    if-lez v3, :cond_2

    :try_start_0
    iget-object v5, p0, Lcom/ss/cgpa/BaseDataHelp;->readByteBuffer:Ljava/nio/ByteBuffer;

    sub-int/2addr v0, v3

    invoke-virtual {v5, v1, v0, v3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->debugTag:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    :cond_2
    :goto_2
    :try_start_1
    invoke-virtual {v2}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    invoke-virtual {p0}, Lcom/ss/cgpa/BaseDataHelp;->procReadCgpMsg()Z

    move-result v0

    invoke-virtual {p0}, Lcom/ss/cgpa/BaseDataHelp;->procWriteCgpMsg()I

    return v0
.end method

.method public procReadCgpMsg()Z
    .locals 4

    :cond_0
    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->readCgpMsgs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/ss/cgpa/NativeDataHelp;->procReadCgpMsg(J)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->readCgpMsgs:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public procWriteCgpMsg()I
    .locals 7

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {v0}, Lcom/ss/cgpa/NativeDataHelp;->flushCacheMsg()V

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :goto_0
    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    iget v5, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    invoke-virtual {v1, v3, v4, v5}, Lcom/ss/cgpa/NativeDataHelp;->packCgpMsgInfo(JI)[B

    move-result-object v1

    array-length v5, v1

    iget-object v6, p0, Lcom/ss/cgpa/BaseDataHelp;->writeByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    if-le v5, v6, :cond_0

    goto :goto_1

    :cond_0
    iget-object v5, p0, Lcom/ss/cgpa/BaseDataHelp;->writeByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ss/cgpa/BaseDataHelp;->msgSn:I

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->nativeDataHelp:Lcom/ss/cgpa/NativeDataHelp;

    invoke-virtual {v1, v3, v4}, Lcom/ss/cgpa/NativeDataHelp;->freeMsgInfo(J)V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/ss/cgpa/BaseDataHelp;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_2
    return v0
.end method

.method protected setDebugTag(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->debugTag:Ljava/lang/String;

    return-void
.end method

.method public writeMsg(J)Z
    .locals 2

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x400

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v0, p0, Lcom/ss/cgpa/BaseDataHelp;->writeMsgList:Ljava/util/List;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/ss/cgpa/BaseDataHelp;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
