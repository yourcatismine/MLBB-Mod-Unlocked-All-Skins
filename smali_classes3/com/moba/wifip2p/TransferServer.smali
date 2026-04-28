.class public Lcom/moba/wifip2p/TransferServer;
.super Landroid/app/Service;
.source "TransferServer.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "P2PTransferServer"

.field public static persistentDataPath:Ljava/lang/String;


# instance fields
.field private final binder:Lcom/moba/wifip2p/IP2PAidlInterface$Stub;

.field private bufferSize:I

.field private cacheSize:I

.field private deltaBytes:J

.field private executorService:Ljava/util/concurrent/ExecutorService;

.field private freedisk:J

.field private isFinished:Z

.field private final kMBUnit:I

.field private lastTime:J

.field private localIP:Ljava/lang/String;

.field private onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

.field private port:I

.field private remoteIP:Ljava/lang/String;

.field private savePath:Ljava/lang/String;

.field private serverService:Ljava/util/concurrent/ExecutorService;

.field private serverSockets:[Ljava/net/ServerSocket;

.field private startTime:J

.field private threadCount:I

.field private totalBytes:J

.field private totalZipCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

.field private transBytes:J

.field private transferThread:Ljava/lang/Thread;

.field private tryBindTimes:I

.field private unzipingMutex:Ljava/util/concurrent/atomic/AtomicInteger;

.field private useNewOpt:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetbufferSize(Lcom/moba/wifip2p/TransferServer;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferServer;->bufferSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisFinished(Lcom/moba/wifip2p/TransferServer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetremoteIP(Lcom/moba/wifip2p/TransferServer;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferServer;->remoteIP:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsavePath(Lcom/moba/wifip2p/TransferServer;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetthreadCount(Lcom/moba/wifip2p/TransferServer;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferServer;->threadCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettransBytes(Lcom/moba/wifip2p/TransferServer;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/wifip2p/TransferServer;->transBytes:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetunzipingMutex(Lcom/moba/wifip2p/TransferServer;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferServer;->unzipingMutex:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuseNewOpt(Lcom/moba/wifip2p/TransferServer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/wifip2p/TransferServer;->useNewOpt:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputexecutorService(Lcom/moba/wifip2p/TransferServer;Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer;->executorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputonStateChangeListener(Lcom/moba/wifip2p/TransferServer;Lcom/moba/wifip2p/OnStateChangeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputremoteIP(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer;->remoteIP:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputserverService(Lcom/moba/wifip2p/TransferServer;Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer;->serverService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static bridge synthetic -$$Nest$mbindToServerPort(Lcom/moba/wifip2p/TransferServer;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferServer;->bindToServerPort()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDivideFileAsync(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/moba/wifip2p/TransferServer;->onDivideFileAsync(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monLogReport(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/wifip2p/TransferServer;->onLogReport(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monStateChange(Lcom/moba/wifip2p/TransferServer;Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/16 v0, 0x41ec

    iput v0, p0, Lcom/moba/wifip2p/TransferServer;->port:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/wifip2p/TransferServer;->tryBindTimes:I

    const/high16 v1, 0x100000

    iput v1, p0, Lcom/moba/wifip2p/TransferServer;->kMBUnit:I

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->lastTime:J

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->deltaBytes:J

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->transBytes:J

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->totalBytes:J

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferServer;->useNewOpt:Z

    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v4, p0, Lcom/moba/wifip2p/TransferServer;->unzipingMutex:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v4, p0, Lcom/moba/wifip2p/TransferServer;->totalZipCount:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v4, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v4, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v4, p0, Lcom/moba/wifip2p/TransferServer;->totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->startTime:J

    const/4 v4, 0x0

    iput-object v4, p0, Lcom/moba/wifip2p/TransferServer;->transferThread:Ljava/lang/Thread;

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    const/high16 v0, 0x80000

    iput v0, p0, Lcom/moba/wifip2p/TransferServer;->cacheSize:I

    const/high16 v0, 0x200000

    iput v0, p0, Lcom/moba/wifip2p/TransferServer;->bufferSize:I

    iput-object v1, p0, Lcom/moba/wifip2p/TransferServer;->remoteIP:Ljava/lang/String;

    iput-object v1, p0, Lcom/moba/wifip2p/TransferServer;->localIP:Ljava/lang/String;

    iput-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->freedisk:J

    new-instance v0, Lcom/moba/wifip2p/TransferServer$2;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferServer$2;-><init>(Lcom/moba/wifip2p/TransferServer;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferServer;->binder:Lcom/moba/wifip2p/IP2PAidlInterface$Stub;

    return-void
.end method

.method private bindToServerPort()V
    .locals 7

    iget v0, p0, Lcom/moba/wifip2p/TransferServer;->threadCount:I

    new-array v0, v0, [Ljava/net/ServerSocket;

    iput-object v0, p0, Lcom/moba/wifip2p/TransferServer;->serverSockets:[Ljava/net/ServerSocket;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lcom/moba/wifip2p/TransferServer;->threadCount:I

    if-ge v1, v3, :cond_0

    :try_start_0
    new-instance v3, Ljava/net/ServerSocket;

    iget v4, p0, Lcom/moba/wifip2p/TransferServer;->port:I

    sub-int/2addr v4, v1

    invoke-direct {v3, v4}, Ljava/net/ServerSocket;-><init>(I)V

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-virtual {v3, v0, v5, v4}, Ljava/net/ServerSocket;->setPerformancePreferences(III)V

    const/16 v4, 0x6d60

    invoke-virtual {v3, v4}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    iget-object v4, p0, Lcom/moba/wifip2p/TransferServer;->serverSockets:[Ljava/net/ServerSocket;

    aput-object v3, v4, v1

    iget-object v4, p0, Lcom/moba/wifip2p/TransferServer;->serverService:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcom/moba/wifip2p/TransferServer$1;

    invoke-direct {v6, p0, v3}, Lcom/moba/wifip2p/TransferServer$1;-><init>(Lcom/moba/wifip2p/TransferServer;Ljava/net/ServerSocket;)V

    invoke-interface {v4, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    goto :goto_1

    :catchall_0
    move-exception v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "bindToServerPort err : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/moba/wifip2p/TransferServer;->onLogReport(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StartServerSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    goto :goto_2

    :cond_1
    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->StartServerFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    :goto_2
    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method

.method private onDivideFileAsync(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/moba/wifip2p/OnStateChangeListener;->onDivideFileAsync(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "P2PTransferServeronDivideFileAsync :"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private onLogReport(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/moba/wifip2p/OnStateChangeListener;->onLogReport(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2PTransferServeronLogReport :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private onProgress()V
    .locals 15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->lastTime:J

    sub-long v4, v0, v2

    const-wide/16 v6, 0x5dc

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    return-void

    :cond_0
    iget-wide v4, p0, Lcom/moba/wifip2p/TransferServer;->deltaBytes:J

    const-wide/32 v6, 0x100000

    div-long/2addr v4, v6

    long-to-double v4, v4

    sub-long v2, v0, v2

    long-to-double v2, v2

    const-wide v8, 0x408f400000000000L    # 1000.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v8

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double v13, v4, v2

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferServer;->lastTime:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferServer;->deltaBytes:J

    iget-wide v0, p0, Lcom/moba/wifip2p/TransferServer;->freedisk:J

    iget-wide v2, p0, Lcom/moba/wifip2p/TransferServer;->transBytes:J

    div-long/2addr v2, v6

    const-wide/16 v4, 0x15e

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->NoSpace:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :cond_1
    iget-object v8, p0, Lcom/moba/wifip2p/TransferServer;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    if-eqz v8, :cond_2

    :try_start_0
    iget-wide v9, p0, Lcom/moba/wifip2p/TransferServer;->transBytes:J

    iget-wide v11, p0, Lcom/moba/wifip2p/TransferServer;->totalBytes:J

    invoke-interface/range {v8 .. v14}, Lcom/moba/wifip2p/OnStateChangeListener;->onProgress(JJD)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2PTransferServeronProgress :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p1}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result p1

    invoke-interface {v0, p1, p2}, Lcom/moba/wifip2p/OnStateChangeListener;->onStateChange(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "P2PTransferServeronStateChange :"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private splitFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;
    .locals 1

    new-instance v0, Lcom/moba/wifip2p/TransferServer$4;

    invoke-direct {v0, p0, p1, p3, p2}, Lcom/moba/wifip2p/TransferServer$4;-><init>(Lcom/moba/wifip2p/TransferServer;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private startListener()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/wifip2p/TransferServer$3;

    invoke-direct {v1, p0}, Lcom/moba/wifip2p/TransferServer$3;-><init>(Lcom/moba/wifip2p/TransferServer;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferServer;->transferThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->transferThread:Ljava/lang/Thread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    return-void
.end method


# virtual methods
.method getFile(Ljava/net/Socket;)V
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "p2pfinish"

    const-string v2, ""

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_0
    iget-wide v6, v1, Lcom/moba/wifip2p/TransferServer;->startTime:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-nez v10, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/moba/wifip2p/TransferServer;->startTime:J

    iput-wide v6, v1, Lcom/moba/wifip2p/TransferServer;->lastTime:J

    :cond_0
    new-instance v6, Ljava/io/DataInputStream;

    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v7, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v6, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    :try_start_1
    invoke-virtual {v6}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    :try_start_2
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    iput-boolean v3, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    :goto_0
    iget-object v10, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v10

    iget-object v11, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v11

    if-lt v10, v11, :cond_1

    iget-object v10, v1, Lcom/moba/wifip2p/TransferServer;->unzipingMutex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v10}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v10

    if-lez v10, :cond_2

    :cond_1
    const-wide/16 v10, 0x1770

    cmp-long v12, v8, v10

    if-ltz v12, :cond_4

    :cond_2
    sget-object v8, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v7, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v8, v0}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :try_start_3
    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    invoke-virtual {v6}, Ljava/io/DataInputStream;->close()V

    if-eqz p1, :cond_3

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->DownloadError:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iput-boolean v3, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    :cond_3
    :goto_1
    return-void

    :cond_4
    const-wide/16 v10, 0x258

    :try_start_4
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    add-long/2addr v8, v10

    goto :goto_0

    :cond_5
    const-string v0, ":"

    invoke-virtual {v7, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    if-eqz v0, :cond_7

    :try_start_5
    const-string v0, "###:###"

    invoke-virtual {v7, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v8, 0x2

    if-ne v2, v8, :cond_6

    aget-object v2, v0, v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    aget-object v0, v0, v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object v7, v2

    const/4 v8, 0x1

    move-object v2, v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v9, v4

    move-object v10, v9

    const/4 v5, 0x1

    move-object/from16 v16, v7

    move-object v7, v2

    move-object/from16 v2, v16

    goto/16 :goto_a

    :cond_6
    move-object v2, v7

    const/4 v8, 0x1

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v9, v4

    move-object v10, v9

    move-object v2, v7

    const/4 v5, 0x1

    goto/16 :goto_8

    :cond_7
    move-object v2, v7

    const/4 v8, 0x0

    :goto_2
    move-object v7, v4

    :goto_3
    if-eqz v8, :cond_8

    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "P2PTransferMerge"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :goto_5
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :try_start_8
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    :cond_9
    invoke-virtual {v9}, Ljava/io/File;->createNewFile()Z

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v5}, Lcom/moba/wifip2p/TransferServer;->onDivideFileAsync(Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v10, Ljava/io/DataOutputStream;

    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v11}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v10, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :try_start_9
    iget v0, v1, Lcom/moba/wifip2p/TransferServer;->cacheSize:I

    new-array v0, v0, [B

    :goto_6
    invoke-virtual {v6, v0}, Ljava/io/DataInputStream;->read([B)I

    move-result v11

    const/4 v12, -0x1

    if-eq v11, v12, :cond_a

    invoke-virtual {v10, v0, v5, v11}, Ljava/io/DataOutputStream;->write([BII)V

    iget-wide v12, v1, Lcom/moba/wifip2p/TransferServer;->deltaBytes:J

    int-to-long v14, v11

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcom/moba/wifip2p/TransferServer;->deltaBytes:J

    iget-wide v11, v1, Lcom/moba/wifip2p/TransferServer;->transBytes:J

    add-long/2addr v11, v14

    iput-wide v11, v1, Lcom/moba/wifip2p/TransferServer;->transBytes:J

    invoke-direct/range {p0 .. p0}, Lcom/moba/wifip2p/TransferServer;->onProgress()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_6

    :cond_a
    :try_start_a
    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    invoke-virtual {v6}, Ljava/io/DataInputStream;->close()V

    invoke-virtual {v10}, Ljava/io/DataOutputStream;->close()V

    if-eqz p1, :cond_b

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V

    :cond_b
    if-eqz v8, :cond_10

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    if-nez v0, :cond_10

    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-direct {v1, v9, v2, v7}, Lcom/moba/wifip2p/TransferServer;->splitFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto/16 :goto_c

    :catchall_3
    move-exception v0

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object v10, v4

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object v9, v4

    move-object v10, v9

    :goto_7
    move v5, v8

    goto :goto_a

    :catchall_6
    move-exception v0

    move-object v9, v4

    move-object v10, v9

    move-object v2, v7

    :goto_8
    move-object v7, v10

    goto :goto_a

    :catchall_7
    move-exception v0

    move-object v7, v4

    goto :goto_9

    :catchall_8
    move-exception v0

    move-object v6, v4

    move-object v7, v6

    :goto_9
    move-object v9, v7

    move-object v10, v9

    :goto_a
    if-eqz v9, :cond_c

    :try_start_b
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-virtual {v9}, Ljava/io/File;->delete()Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    goto :goto_b

    :catchall_9
    move-exception v0

    goto :goto_d

    :cond_c
    move-object v4, v9

    :goto_b
    :try_start_c
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getfile err "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/moba/wifip2p/TransferServer;->onLogReport(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    :try_start_d
    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    if-eqz v6, :cond_d

    invoke-virtual {v6}, Ljava/io/DataInputStream;->close()V

    :cond_d
    if-eqz v10, :cond_e

    invoke-virtual {v10}, Ljava/io/DataOutputStream;->close()V

    :cond_e
    if-eqz p1, :cond_f

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V

    :cond_f
    if-eqz v5, :cond_10

    if-eqz v4, :cond_10

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    if-nez v0, :cond_10

    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-direct {v1, v4, v2, v7}, Lcom/moba/wifip2p/TransferServer;->splitFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_c

    :catchall_a
    move-exception v0

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->DownloadError:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iput-boolean v3, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    :cond_10
    :goto_c
    return-void

    :catchall_b
    move-exception v0

    move-object v9, v4

    :goto_d
    move-object v4, v0

    :try_start_e
    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->totalZipCountRecv:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    if-eqz v6, :cond_11

    invoke-virtual {v6}, Ljava/io/DataInputStream;->close()V

    :cond_11
    if-eqz v10, :cond_12

    invoke-virtual {v10}, Ljava/io/DataOutputStream;->close()V

    :cond_12
    if-eqz p1, :cond_13

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V

    :cond_13
    if-eqz v5, :cond_14

    if-eqz v9, :cond_14

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-boolean v0, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    if-nez v0, :cond_14

    iget-object v0, v1, Lcom/moba/wifip2p/TransferServer;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-direct {v1, v9, v2, v7}, Lcom/moba/wifip2p/TransferServer;->splitFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_e

    :catchall_c
    move-exception v0

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->DownloadError:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/moba/wifip2p/TransferServer;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iput-boolean v3, v1, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    :cond_14
    :goto_e
    goto :goto_10

    :goto_f
    throw v4

    :goto_10
    goto :goto_f
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 6

    const-string v0, "onBind:  \u670d\u52a1\u7aef\u5f00\u59cb\u4e86"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferServer;->getApplication()Landroid/app/Application;

    move-result-object v2

    const-class v3, Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lcom/moba/unityplugin/AndroidUtile;->initGPM(Landroid/app/Application;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    if-eqz p1, :cond_1

    :try_start_1
    const-string/jumbo v2, "threadCount"

    const/4 v3, 0x2

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/wifip2p/TransferServer;->threadCount:I

    const-string/jumbo v2, "savePath"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    const-string v2, "persistentDataPath"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/moba/wifip2p/TransferServer;->persistentDataPath:Ljava/lang/String;

    const-string v2, "port"

    const/16 v4, 0x41ec

    invoke-virtual {p1, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/wifip2p/TransferServer;->port:I

    const-string/jumbo v2, "totalBytes"

    const-wide/16 v4, 0x0

    invoke-virtual {p1, v2, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/moba/wifip2p/TransferServer;->totalBytes:J

    const-string v2, "cacheSize"

    const/high16 v4, 0x80000

    invoke-virtual {p1, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/wifip2p/TransferServer;->cacheSize:I

    const-string v2, "bufferSize"

    const/high16 v4, 0x1000000

    invoke-virtual {p1, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/moba/wifip2p/TransferServer;->bufferSize:I

    const-string/jumbo v2, "useNewOpt"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/moba/wifip2p/TransferServer;->useNewOpt:Z

    iget v2, p0, Lcom/moba/wifip2p/TransferServer;->bufferSize:I

    const/high16 v4, 0x800000

    if-gt v2, v4, :cond_0

    iput v4, p0, Lcom/moba/wifip2p/TransferServer;->bufferSize:I

    :cond_0
    const-string v2, "receiverIP"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer;->localIP:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->GetFreeDiskSpace()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/moba/wifip2p/TransferServer;->freedisk:J

    new-instance p1, Ljava/io/File;

    const-string v2, "%s%s"

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    aput-object v4, v3, v1

    const-string v1, "P2PSavefileList.txt"

    const/4 v4, 0x1

    aput-object v1, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->savePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "cacheSize :"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/moba/wifip2p/TransferServer;->cacheSize:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "threadCount :"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/moba/wifip2p/TransferServer;->threadCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/moba/wifip2p/TransferServer;->onLogReport(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferServer;->startListener()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    iget-object p1, p0, Lcom/moba/wifip2p/TransferServer;->binder:Lcom/moba/wifip2p/IP2PAidlInterface$Stub;

    return-object p1
.end method

.method public onCreate()V
    .locals 0

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 5

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferServer;->isFinished:Z

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->transferThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->transferThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferServer;->transferThread:Ljava/lang/Thread;

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->executorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer;->serverSockets:[Ljava/net/ServerSocket;

    if-eqz v0, :cond_3

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    return-void
.end method
