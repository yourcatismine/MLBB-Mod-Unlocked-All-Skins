.class public Lcom/bytedance/apm6/consumer/slardar/d;
.super Ljava/lang/Object;
.source "LogReporter.java"

# interfaces
.implements Lcom/bytedance/apm6/consumer/slardar/weedout/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/consumer/slardar/d$a;
    }
.end annotation


# static fields
.field private static final a:J = 0x100000L

.field private static final b:J = 0xea60L

.field private static final c:Ljava/lang/String; = "first_log_dir"


# instance fields
.field private volatile d:J

.field private volatile e:J

.field private f:Lcom/bytedance/apm6/util/cache/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm6/util/cache/a<",
            "Lcom/bytedance/apm6/consumer/slardar/persistent/a;",
            ">;"
        }
    .end annotation
.end field

.field private volatile g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

.field private volatile h:Lcom/bytedance/apm6/util/timetask/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0xea60

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    const-wide/32 v0, 0x100000

    iput-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->e:J

    new-instance v0, Lcom/bytedance/apm6/util/cache/a;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/util/cache/a;-><init>(I)V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->f:Lcom/bytedance/apm6/util/cache/a;

    return-void
.end method

.method private a(Ljava/io/File;)J
    .locals 4

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    const-wide/16 v2, -0x1

    if-ne v0, v1, :cond_0

    return-wide v2

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    return-wide v2
.end method

.method private a()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/d;->b()V

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/d;->d()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/d;->e()V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LogReporter One Loop Cost:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/consumer/slardar/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/d;->a()V

    return-void
.end method

.method private b()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v2, "flushBuffer"

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/consumer/slardar/d;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/d;->c()V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm6/consumer/slardar/d;)Lcom/bytedance/apm6/consumer/slardar/persistent/c;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    return-object p0
.end method

.method private c()V
    .locals 14

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getSubProcessPersistentDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_7

    aget-object v4, v0, v3

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_6

    :try_start_0
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v2

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getInitTimeStamp()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-ltz v9, :cond_2

    goto/16 :goto_2

    :cond_2
    const/4 v5, 0x0

    :try_start_1
    new-instance v6, Ljava/io/RandomAccessFile;

    const-string v7, "rw"

    invoke-direct {v6, v4, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    const-wide/16 v9, 0x0

    const-wide v11, 0x7fffffffffffffffL

    const/4 v13, 0x0

    move-object v8, v5

    invoke-virtual/range {v8 .. v13}, Ljava/nio/channels/FileChannel;->tryLock(JJZ)Ljava/nio/channels/FileLock;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->isValid()Z

    move-result v7

    if-eqz v7, :cond_4

    new-instance v7, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getFlushDirectory()Ljava/io/File;

    move-result-object v8

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->generateFlushFileName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/bytedance/common/utility/io/b;->renameFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v9

    if-eqz v9, :cond_3

    sget-object v9, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "moveInactiveSubProcessData: src:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " dst:"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " isSuccess:"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->release()V

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_5

    sget-object v4, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v6, "moveInactiveSubProcessData isValid is not true "

    invoke-static {v4, v6}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    :try_start_2
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_5

    sget-object v6, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v7, "moveInactiveSubProcessData failed."

    invoke-static {v6, v7, v4}, Lcom/bytedance/apm6/util/log/b;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_5
    :goto_1
    invoke-static {v5}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {v5}, Lcom/bytedance/apm6/util/e;->closeQuietly(Ljava/io/Closeable;)V

    throw v0

    :catchall_2
    :cond_6
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method private d()V
    .locals 10

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->f:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/util/cache/a;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/bytedance/apm6/consumer/slardar/d;->f:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/util/cache/a;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, p0, Lcom/bytedance/apm6/consumer/slardar/d;->f:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/util/cache/a;->pop()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Lcom/bytedance/apm6/consumer/slardar/d;->f:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v3}, Lcom/bytedance/apm6/util/cache/a;->pop()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm6/consumer/slardar/persistent/a;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getTotalBytes()I

    move-result v4

    if-eqz v2, :cond_3

    add-int v5, v2, v4

    int-to-long v5, v5

    iget-wide v7, p0, Lcom/bytedance/apm6/consumer/slardar/d;->e:J

    cmp-long v9, v5, v7

    if-gez v9, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/send/d;->sendLog(Ljava/util/List;I)V

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v2, v4

    goto :goto_0

    :cond_3
    :goto_1
    add-int/2addr v2, v4

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/send/d;->sendLog(Ljava/util/List;I)V

    return-void
.end method

.method private e()V
    .locals 13

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->list()[Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v1, "persistentBuffer is null"

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_b

    array-length v1, v0

    if-nez v1, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/d$5;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/d$5;-><init>(Lcom/bytedance/apm6/consumer/slardar/d;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reportFile: parsing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " files. fileNameList"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const-string v6, "sendList:"

    if-ge v3, v5, :cond_9

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v7, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getFlushDirectory()Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {v7}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->fromFile(Ljava/io/File;)Lcom/bytedance/apm6/consumer/slardar/persistent/a;

    move-result-object v5

    if-nez v5, :cond_5

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v5

    if-eqz v5, :cond_4

    sget-object v5, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v6, "logFile invalid. delete now."

    invoke-static {v5, v6}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    goto :goto_3

    :cond_5
    invoke-virtual {v5}, Lcom/bytedance/apm6/consumer/slardar/persistent/a;->getTotalBytes()I

    move-result v7

    if-eqz v4, :cond_8

    add-int v8, v4, v7

    int-to-long v8, v8

    iget-wide v10, p0, Lcom/bytedance/apm6/consumer/slardar/d;->e:J

    cmp-long v12, v8, v10

    if-gez v12, :cond_6

    goto :goto_2

    :cond_6
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v2

    sget-object v3, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lcom/bytedance/apm/logging/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->sendLog(Ljava/util/List;I)V

    return-void

    :cond_8
    :goto_2
    add-int/2addr v4, v7

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_9
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v3

    if-eqz v3, :cond_a

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v3

    sget-object v4, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v4, v0}, Lcom/bytedance/apm/logging/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm6/consumer/slardar/send/d;->sendLog(Ljava/util/List;I)V

    :cond_b
    :goto_4
    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/d;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d$a;->a()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public doWeedOut(J)V
    .locals 9

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    array-length v1, v0

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    new-instance v4, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getFlushDirectory()Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/bytedance/apm6/consumer/slardar/d;->a(Ljava/io/File;)J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_2

    invoke-static {v4}, Lcom/bytedance/apm6/util/d;->deleteFile(Ljava/io/File;)V

    goto :goto_1

    :cond_2
    cmp-long v3, v5, p1

    if-gtz v3, :cond_3

    invoke-static {v4}, Lcom/bytedance/apm6/util/d;->deleteFile(Ljava/io/File;)V

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "first_log_dir"

    return-object v0
.end method

.method public getSize()J
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->list()[Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1

    array-length v3, v0

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v0, v4

    new-instance v6, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getFlushDirectory()Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-wide v1
.end method

.method public declared-synchronized init()V
    .locals 7

    monitor-enter p0

    :try_start_0
    new-instance v6, Lcom/bytedance/apm6/consumer/slardar/d$2;

    const-wide/16 v2, 0x0

    iget-wide v4, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/consumer/slardar/d$2;-><init>(Lcom/bytedance/apm6/consumer/slardar/d;JJ)V

    iput-object v6, p0, Lcom/bytedance/apm6/consumer/slardar/d;->h:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/d;->h:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/d$3;

    const-wide/16 v2, 0x2710

    invoke-direct {v1, p0, v2, v3}, Lcom/bytedance/apm6/consumer/slardar/d$3;-><init>(Lcom/bytedance/apm6/consumer/slardar/d;J)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public saveLogFileInMemory(Lcom/bytedance/apm6/consumer/slardar/persistent/a;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->f:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/util/cache/a;->push(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized setLoopInterval(J)V
    .locals 6

    const-string v0, "setLoopInterval:"

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_3

    iget-wide v0, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    iget-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/d;->h:Lcom/bytedance/apm6/util/timetask/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_2

    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/consumer/slardar/d;->h:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/util/timetask/b;->removeTask(Lcom/bytedance/apm6/util/timetask/a;)V

    new-instance p1, Lcom/bytedance/apm6/consumer/slardar/d$1;

    iget-wide v2, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    iget-wide v4, p0, Lcom/bytedance/apm6/consumer/slardar/d;->d:J

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm6/consumer/slardar/d$1;-><init>(Lcom/bytedance/apm6/consumer/slardar/d;JJ)V

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/d;->h:Lcom/bytedance/apm6/util/timetask/a;

    sget-object p1, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {p1}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/apm6/consumer/slardar/d;->h:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setOnceReportMaxSizeBytes(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    return-void

    :cond_0
    iput-wide p1, p0, Lcom/bytedance/apm6/consumer/slardar/d;->e:J

    return-void
.end method

.method public setPersistentBuffer(Lcom/bytedance/apm6/consumer/slardar/persistent/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/d;->g:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    return-void
.end method

.method public uploadRemainLogs()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->IO:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/consumer/slardar/d$4;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/consumer/slardar/d$4;-><init>(Lcom/bytedance/apm6/consumer/slardar/d;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method
