.class Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;
.super Ljava/lang/Thread;
.source "SDKCommonReport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/unityplugin/SDKCommonReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SendReportThread"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/moba/unityplugin/SDKCommonReport$SendReportThread-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;-><init>()V

    return-void
.end method

.method private WrapBuffer(Ljava/lang/String;)[B
    .locals 7

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    array-length v0, p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    array-length v2, v1

    add-int v3, v0, v2

    const/4 v4, 0x1

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0xa

    new-array v3, v3, [B

    const/4 v5, 0x2

    const/4 v6, 0x0

    aput-byte v5, v3, v6

    invoke-static {v1, v6, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v4

    invoke-static {p1, v6, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v3
.end method


# virtual methods
.method protected WrapLog(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public run()V
    .locals 24

    const-string v1, "SDKVerify"

    const-string v2, "SDKOverride"

    const/4 v4, 0x0

    :goto_0
    const/16 v0, 0x1e

    if-gt v4, v0, :cond_b

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmWaitSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmWaitSendList()Ljava/util/List;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmWaitSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmWaitSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v5, 0x0

    :goto_1
    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_a

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmSendCount()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    const-wide/16 v8, 0x1

    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v8

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmAddCount()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    const/4 v0, 0x3

    :goto_2
    const/4 v13, 0x0

    :goto_3
    add-int/lit8 v14, v0, -0x1

    const-string v15, "/"

    const-string v12, "SDKCommonReport"

    if-lez v0, :cond_2

    :try_start_1
    new-instance v3, Ljava/net/Socket;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportIP()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getReportPort()I

    move-result v6

    invoke-direct {v3, v0, v6}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {v3, v0}, Ljava/net/Socket;->setReuseAddress(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :try_start_3
    invoke-virtual {v3, v0}, Ljava/net/Socket;->setKeepAlive(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :try_start_4
    invoke-virtual {v3, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const/16 v0, 0x3e8

    :try_start_5
    invoke-virtual {v3, v0}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    const/4 v0, 0x0

    :goto_4
    :try_start_6
    invoke-virtual {v3}, Ljava/net/Socket;->isConnected()Z

    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-nez v6, :cond_0

    const/16 v6, 0xa

    if-gt v0, v6, :cond_0

    const-wide/16 v6, 0x32

    :try_start_7
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_0
    :try_start_8
    invoke-virtual {v3}, Ljava/net/Socket;->isConnected()Z

    move-result v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    if-eqz v0, :cond_1

    move-object v13, v3

    goto :goto_7

    :cond_1
    :try_start_9
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_5

    :catchall_5
    nop

    :goto_5
    move v0, v14

    goto :goto_2

    :catchall_6
    move-exception v0

    move-object v13, v3

    goto :goto_6

    :catchall_7
    move-exception v0

    :goto_6
    :try_start_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", create report socket Throwable: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v14

    goto :goto_3

    :cond_2
    :goto_7
    if-nez v13, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", create report socket failed"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_f

    move/from16 v23, v4

    move-object/from16 v4, p0

    goto/16 :goto_f

    :cond_3
    :try_start_b
    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;

    iget-object v3, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mBasicInfo:Ljava/lang/String;

    iget-wide v6, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mCurrentTime:J

    iget-object v14, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mReportName:Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_c

    move/from16 v23, v4

    :try_start_c
    iget-object v4, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mContent:Ljava/lang/String;

    move-object/from16 v17, p0

    move-object/from16 v18, v3

    move-wide/from16 v19, v6

    move-object/from16 v21, v14

    move-object/from16 v22, v4

    invoke-virtual/range {v17 .. v22}, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;->WrapLog(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->isDebugMode()Z

    move-result v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    if-eqz v4, :cond_7

    :try_start_d
    iget-object v4, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mBasicInfo:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    iget-object v4, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mContent:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_8

    :cond_4
    iget-object v4, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mBasicInfo:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v0, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mContent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_5
    const-string v0, "DynamicSOLoader"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    :cond_6
    :goto_8
    const-string v0, "PreDownloadLogic"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :catchall_8
    :cond_7
    :goto_9
    move-object/from16 v4, p0

    :try_start_e
    invoke-direct {v4, v3}, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;->WrapBuffer(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v13}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    :try_start_f
    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    move-object/from16 v16, v3

    goto :goto_c

    :catchall_a
    move-exception v0

    goto :goto_b

    :catchall_b
    move-exception v0

    goto :goto_a

    :catchall_c
    move-exception v0

    move/from16 v23, v4

    :goto_a
    move-object/from16 v4, p0

    :goto_b
    const/16 v16, 0x0

    :goto_c
    :try_start_10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ", report socket write Throwable: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_10

    move-object/from16 v3, v16

    :goto_d
    if-eqz v3, :cond_8

    :try_start_11
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_d

    goto :goto_e

    :catchall_d
    nop

    :cond_8
    :goto_e
    if-eqz v13, :cond_9

    :try_start_12
    invoke-virtual {v13}, Ljava/net/Socket;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_e

    :catchall_e
    :cond_9
    :goto_f
    add-int/lit8 v5, v5, 0x1

    move/from16 v4, v23

    goto/16 :goto_1

    :cond_a
    move/from16 v23, v4

    move-object/from16 v4, p0

    :try_start_13
    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_10

    const-wide/16 v5, 0x32

    :try_start_14
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_14
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_14} :catch_0
    .catchall {:try_start_14 .. :try_end_14} :catchall_10

    :catch_0
    add-int/lit8 v0, v23, 0x1

    move v4, v0

    goto/16 :goto_0

    :catchall_f
    move-object/from16 v4, p0

    :catchall_10
    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmThreadIsRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    goto :goto_10

    :cond_b
    move-object/from16 v4, p0

    const/4 v1, 0x0

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->-$$Nest$sfgetmThreadIsRunning()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    :goto_10
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
