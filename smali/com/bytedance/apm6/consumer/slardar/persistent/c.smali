.class public Lcom/bytedance/apm6/consumer/slardar/persistent/c;
.super Ljava/lang/Object;
.source "PersistentBuffer.java"


# static fields
.field public static final MAGIC_NUMBER:S = 0x822s

.field private static final a:I = 0x40000

.field private static final b:I = 0x3fff6

.field private static final c:I = 0x100

.field private static final d:I = 0x12

.field private static final e:I = 0x40012

.field private static final f:Ljava/lang/String; = ".log"

.field private static final g:Ljava/lang/String; = ".txt"


# instance fields
.field private final h:Ljava/io/File;

.field private final i:J

.field private j:Ljava/nio/ByteBuffer;

.field private k:Ljava/nio/channels/FileLock;


# direct methods
.method public constructor <init>(JLjava/io/File;Ljava/io/File;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->i:J

    :try_start_0
    new-instance p1, Ljava/io/RandomAccessFile;

    const-string p2, "rw"

    invoke-direct {p1, p3, p2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->k:Ljava/nio/channels/FileLock;

    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v2, 0x0

    const-wide/32 v4, 0x40012

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string p3, "create MappedByteBuffer failed. will fallback into HeapByteBuffer"

    invoke-static {p2, p3, p1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    if-nez p1, :cond_0

    const p1, 0x40012

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->a()V

    return-void
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/16 v1, 0x822

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->i:J

    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private a(I)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private b()S
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    return v0
.end method

.method private b(I)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/16 v1, 0xe

    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private c()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private d()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    return v0
.end method

.method private e()I
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    return v0
.end method

.method private f()V
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->e()I

    move-result v0

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x12

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->fromMemory(Ljava/nio/ByteBuffer;)Lcom/bytedance/apm6/consumer/slardar/persistent/a;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "flush to memory success. logFile="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/apm6/consumer/slardar/d;->saveLogFileInMemory(Lcom/bytedance/apm6/consumer/slardar/persistent/a;)V

    return-void
.end method

.method private g()Lcom/bytedance/apm6/monitor/c;
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/persistent/c$2;

    invoke-direct {v0, p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c$2;-><init>(Lcom/bytedance/apm6/consumer/slardar/persistent/c;)V

    return-object v0
.end method


# virtual methods
.method public declared-synchronized flush()V
    .locals 14

    const-string v0, "flush to file success. flushFile="

    const-string v1, "rename error"

    const-string v2, "file is exist:"

    const-string v3, "flush cost="

    const-string v4, "flushing: headerId="

    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->b()S

    move-result v5

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->c()J

    move-result-wide v6

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->d()I

    move-result v8

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->e()I

    move-result v9

    const/16 v10, 0x822

    if-ne v5, v10, :cond_9

    if-lez v9, :cond_9

    if-gtz v8, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_1

    sget-object v5, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " totalCount="

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " totalBytes="

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v6, 0x0

    const/4 v7, 0x0

    :try_start_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "_"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object v10, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_3

    iget-object v10, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_2

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    :cond_2
    iget-object v10, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v10

    :try_start_3
    sget-object v11, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v12, "flushDir create error."

    invoke-static {v11, v12, v10}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    new-instance v10, Ljava/io/File;

    iget-object v11, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".txt"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_4

    sget-object v11, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v10, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v7

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    add-int/lit8 v9, v9, 0x12

    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    new-instance v2, Ljava/io/File;

    iget-object v9, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".log"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v2, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v6, 0x1

    goto :goto_1

    :cond_5
    sget-object v2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_1
    :cond_6
    :goto_2
    :try_start_4
    invoke-static {v7}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_3

    :catchall_2
    move-exception v0

    :try_start_5
    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->h:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " flush to file failed."

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :goto_3
    if-nez v6, :cond_7

    :try_start_6
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->f()V

    :cond_7
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->a()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_8
    monitor-exit p0

    return-void

    :cond_9
    :goto_4
    :try_start_7
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v1, "flushing: Skipped. no data to flush. reset buffer now."

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->a()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    monitor-exit p0

    return-void

    :catchall_3
    move-exception v0

    monitor-exit p0

    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method

.method public declared-synchronized list()[Ljava/lang/String;
    .locals 5

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getFlushDirectory()Ljava/io/File;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/persistent/c$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c$1;-><init>(Lcom/bytedance/apm6/consumer/slardar/persistent/c;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public declared-synchronized push(Lorg/json/JSONObject;)V
    .locals 5

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcom/bytedance/apm/doctor/b;->saveToFileEvent(Lorg/json/JSONObject;)V

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    array-length v1, p1

    add-int/lit8 v1, v1, 0x4

    const/high16 v2, 0x40000

    if-le v1, v2, :cond_2

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->g()Lcom/bytedance/apm6/monitor/c;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-le v1, v2, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->flush()V

    :cond_3
    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->d()I

    move-result p1

    const/4 v2, 0x1

    add-int/2addr p1, v2

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->a(I)V

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->e()I

    move-result p1

    add-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->b(I)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "push success: totalCount=%s, totalBytes=%s, logItem=%s"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->d()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->e()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object v0, v1, v2

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->j:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    const v0, 0x3fff6

    if-ge p1, v0, :cond_5

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->d()I

    move-result p1

    const/16 v0, 0x100

    if-lt p1, v0, :cond_6

    :cond_5
    invoke-virtual {p0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_6
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
