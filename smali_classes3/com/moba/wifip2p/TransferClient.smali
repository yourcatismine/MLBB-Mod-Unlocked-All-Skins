.class public Lcom/moba/wifip2p/TransferClient;
.super Landroid/app/Service;
.source "TransferClient.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "P2PTransferClient"

.field private static file_idx:I

.field public static persistentDataPath:Ljava/lang/String;


# instance fields
.field private final binder:Lcom/moba/wifip2p/IP2PAidlInterface$Stub;

.field private bufferSize:I

.field private cacheSize:I

.field private volatile checkComplete:Z

.field private deltaBytes:J

.field private deltaCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private diffPort:Ljava/util/concurrent/atomic/AtomicInteger;

.field private errorCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field public fileList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field filesInfo:Ljava/lang/StringBuilder;

.field private final kMBUnit:I

.field private lastModuleId:Ljava/lang/String;

.field private lastTime:J

.field private localIP:Ljava/lang/String;

.field private mAddress:Ljava/net/InetSocketAddress;

.field private match:Ljava/lang/String;

.field private moduleIDs:Ljava/lang/StringBuilder;

.field private now:J

.field private onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

.field pattern:Ljava/util/regex/Pattern;

.field private port:I

.field regex:Ljava/lang/String;

.field remoteIP:Ljava/lang/String;

.field public sendFileThread:Ljava/util/concurrent/ExecutorService;

.field private sendTimeout:I

.field private startTime:J

.field private threadCount:I

.field private totalBytes:J

.field private totalCount:I

.field totalLength:I

.field private transBytes:J

.field private transferFileSuffix:Ljava/lang/String;

.field private zipPath:Ljava/lang/String;

.field private zip_cnt:I


# direct methods
.method static bridge synthetic -$$Nest$fgetbufferSize(Lcom/moba/wifip2p/TransferClient;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferClient;->bufferSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcacheSize(Lcom/moba/wifip2p/TransferClient;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferClient;->cacheSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcheckComplete(Lcom/moba/wifip2p/TransferClient;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/wifip2p/TransferClient;->checkComplete:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdeltaBytes(Lcom/moba/wifip2p/TransferClient;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->deltaBytes:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetdeltaCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferClient;->deltaCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdiffPort(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferClient;->diffPort:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeterrorCount(Lcom/moba/wifip2p/TransferClient;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferClient;->errorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastModuleId(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferClient;->lastModuleId:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmoduleIDs(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetport(Lcom/moba/wifip2p/TransferClient;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferClient;->port:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstartTime(Lcom/moba/wifip2p/TransferClient;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->startTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetthreadCount(Lcom/moba/wifip2p/TransferClient;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferClient;->threadCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettotalBytes(Lcom/moba/wifip2p/TransferClient;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->totalBytes:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgettotalCount(Lcom/moba/wifip2p/TransferClient;)I
    .locals 0

    iget p0, p0, Lcom/moba/wifip2p/TransferClient;->totalCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettransBytes(Lcom/moba/wifip2p/TransferClient;)J
    .locals 2

    iget-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->transBytes:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetzipPath(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/wifip2p/TransferClient;->zipPath:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcheckComplete(Lcom/moba/wifip2p/TransferClient;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/wifip2p/TransferClient;->checkComplete:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdeltaBytes(Lcom/moba/wifip2p/TransferClient;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/wifip2p/TransferClient;->deltaBytes:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastTime(Lcom/moba/wifip2p/TransferClient;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/wifip2p/TransferClient;->lastTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputonStateChangeListener(Lcom/moba/wifip2p/TransferClient;Lcom/moba/wifip2p/OnStateChangeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputstartTime(Lcom/moba/wifip2p/TransferClient;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/wifip2p/TransferClient;->startTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtotalCount(Lcom/moba/wifip2p/TransferClient;I)V
    .locals 0

    iput p1, p0, Lcom/moba/wifip2p/TransferClient;->totalCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtransBytes(Lcom/moba/wifip2p/TransferClient;J)V
    .locals 0

    iput-wide p1, p0, Lcom/moba/wifip2p/TransferClient;->transBytes:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetFilePath(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/wifip2p/TransferClient;->getFilePath(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monLogReport(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/wifip2p/TransferClient;->onLogReport(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProgress(Lcom/moba/wifip2p/TransferClient;)V
    .locals 0

    invoke-direct {p0}, Lcom/moba/wifip2p/TransferClient;->onProgress()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monStateChange(Lcom/moba/wifip2p/TransferClient;Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/moba/wifip2p/TransferClient;->onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendFile(Lcom/moba/wifip2p/TransferClient;Ljava/io/File;)Ljava/lang/Runnable;
    .locals 0

    invoke-direct {p0, p1}, Lcom/moba/wifip2p/TransferClient;->sendFile(Ljava/io/File;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msendMergeFile(Lcom/moba/wifip2p/TransferClient;IILjava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/moba/wifip2p/TransferClient;->sendMergeFile(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetfile_idx()I
    .locals 1

    sget v0, Lcom/moba/wifip2p/TransferClient;->file_idx:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputfile_idx(I)V
    .locals 0

    sput p0, Lcom/moba/wifip2p/TransferClient;->file_idx:I

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    const/16 v0, 0x41ec

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->port:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/wifip2p/TransferClient;->checkComplete:Z

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->zip_cnt:I

    const/high16 v1, 0x100000

    iput v1, p0, Lcom/moba/wifip2p/TransferClient;->kMBUnit:I

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->deltaCount:Ljava/util/concurrent/atomic/AtomicInteger;

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->totalCount:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/moba/wifip2p/TransferClient;->lastTime:J

    iput-wide v1, p0, Lcom/moba/wifip2p/TransferClient;->now:J

    iput-wide v1, p0, Lcom/moba/wifip2p/TransferClient;->deltaBytes:J

    iput-wide v1, p0, Lcom/moba/wifip2p/TransferClient;->totalBytes:J

    iput-wide v1, p0, Lcom/moba/wifip2p/TransferClient;->transBytes:J

    iput-wide v1, p0, Lcom/moba/wifip2p/TransferClient;->startTime:J

    const-string v1, "\\.[^.]+$"

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->regex:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->pattern:Ljava/util/regex/Pattern;

    const-string v1, ".pdl"

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->transferFileSuffix:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->mAddress:Ljava/net/InetSocketAddress;

    const/16 v1, 0x2710

    iput v1, p0, Lcom/moba/wifip2p/TransferClient;->sendTimeout:I

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->totalLength:I

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->bufferSize:I

    const-string v1, "\\d+"

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->match:Ljava/lang/String;

    const-string v1, ""

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->lastModuleId:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x3e8

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->diffPort:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->errorCount:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Lcom/moba/wifip2p/TransferClient$1;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferClient$1;-><init>(Lcom/moba/wifip2p/TransferClient;)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferClient;->binder:Lcom/moba/wifip2p/IP2PAidlInterface$Stub;

    return-void
.end method

.method private getFilePath(Ljava/lang/String;)V
    .locals 7

    const-string v0, ":"

    const-string v1, " file cant read name :"

    :try_start_0
    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient;->match:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->lastModuleId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient;->lastModuleId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient;->lastModuleId:Ljava/lang/String;

    return-void

    :cond_1
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/moba/wifip2p/TransferClient;->persistentDataPath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget v5, p0, Lcom/moba/wifip2p/TransferClient;->totalLength:I

    int-to-long v5, v5

    add-long/2addr v5, v3

    long-to-int v3, v5

    iput v3, p0, Lcom/moba/wifip2p/TransferClient;->totalLength:I

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/moba/wifip2p/TransferClient;->persistentDataPath:Ljava/lang/String;

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/moba/wifip2p/TransferClient;->totalLength:I

    const/high16 v2, 0x2800000

    if-gt v0, v2, :cond_3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    add-int/2addr v0, v2

    const v2, 0xee48

    if-le v0, v2, :cond_5

    :cond_3
    iget v0, p0, Lcom/moba/wifip2p/TransferClient;->totalCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->totalCount:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->totalLength:I

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient;->sendFileThread:Ljava/util/concurrent/ExecutorService;

    sget v3, Lcom/moba/wifip2p/TransferClient;->file_idx:I

    iget-object v4, p0, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v3, v1, v4, v5}, Lcom/moba/wifip2p/TransferClient;->sendMergeFile(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    sput v1, Lcom/moba/wifip2p/TransferClient;->file_idx:I

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    new-instance v0, Ljava/lang/StringBuilder;

    const v1, 0xeac4

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/moba/wifip2p/TransferClient;->moduleIDs:Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moba/wifip2p/TransferClient;->onLogReport(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getFilePath error ,fileName:  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private onLogReport(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0, p1}, Lcom/moba/wifip2p/OnStateChangeListener;->onLogReport(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "P2PTransferClientonLogReport :"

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
    .locals 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->now:J

    iget-wide v2, p0, Lcom/moba/wifip2p/TransferClient;->lastTime:J

    sub-long v4, v0, v2

    const-wide/16 v6, 0x5dc

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    return-void

    :cond_0
    iget-wide v4, p0, Lcom/moba/wifip2p/TransferClient;->deltaBytes:J

    const-wide/32 v6, 0x100000

    div-long/2addr v4, v6

    long-to-double v4, v4

    sub-long v2, v0, v2

    long-to-double v2, v2

    const-wide v6, 0x408f400000000000L    # 1000.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double v11, v4, v2

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->lastTime:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->deltaBytes:J

    iget-object v6, p0, Lcom/moba/wifip2p/TransferClient;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

    if-eqz v6, :cond_1

    :try_start_0
    iget-wide v7, p0, Lcom/moba/wifip2p/TransferClient;->transBytes:J

    iget-wide v9, p0, Lcom/moba/wifip2p/TransferClient;->totalBytes:J

    invoke-interface/range {v6 .. v12}, Lcom/moba/wifip2p/OnStateChangeListener;->onProgress(JJD)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "P2PTransferClientonProcess :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private onStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->onStateChangeListener:Lcom/moba/wifip2p/OnStateChangeListener;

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

    const-string v0, "P2PTransferClientonStateChange :"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private sendFile(Ljava/io/File;)Ljava/lang/Runnable;
    .locals 1

    new-instance v0, Lcom/moba/wifip2p/TransferClient$3;

    invoke-direct {v0, p0, p1}, Lcom/moba/wifip2p/TransferClient$3;-><init>(Lcom/moba/wifip2p/TransferClient;Ljava/io/File;)V

    return-object v0
.end method

.method private sendMergeFile(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;
    .locals 7

    new-instance v6, Lcom/moba/wifip2p/TransferClient$4;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p4

    move-object v3, p3

    move v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/moba/wifip2p/TransferClient$4;-><init>(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;Ljava/lang/String;II)V

    return-object v6
.end method


# virtual methods
.method public GetPortAndFree()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    new-instance v0, Ljava/net/ServerSocket;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v1

    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    const v0, 0xa900

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 4

    const-string v0, "onBind:  "

    :try_start_0
    invoke-virtual {p0}, Lcom/moba/wifip2p/TransferClient;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-class v2, Lcom/moba/unityplugin/MobaGameUnityActivity;

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/moba/unityplugin/AndroidUtile;->initGPM(Landroid/app/Application;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    if-eqz p1, :cond_0

    :try_start_1
    const-string v1, "receiverIP"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->remoteIP:Ljava/lang/String;

    const-string v1, "receiverPort"

    const v2, 0x900c

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/moba/wifip2p/TransferClient;->port:I

    const-string/jumbo v1, "senderIP"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/moba/wifip2p/TransferClient;->localIP:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->remoteIP:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moba/wifip2p/TransferClient;->onLogReport(Ljava/lang/String;)V

    const-string v0, "persistentDataPath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/wifip2p/TransferClient;->persistentDataPath:Ljava/lang/String;

    const-string/jumbo v0, "threadCount"

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->threadCount:I

    const-string/jumbo v0, "zipPath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferClient;->zipPath:Ljava/lang/String;

    const-string/jumbo v0, "totalBytes"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/moba/wifip2p/TransferClient;->totalBytes:J

    const-string/jumbo v0, "transferFileSuffix"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/wifip2p/TransferClient;->transferFileSuffix:Ljava/lang/String;

    const-string v0, "cacheSize"

    const/high16 v1, 0x400000

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->cacheSize:I

    const-string v0, "bufferSize"

    const/high16 v1, 0x1000000

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/moba/wifip2p/TransferClient;->bufferSize:I

    const/high16 v0, 0x800000

    if-gt p1, v0, :cond_0

    iput v0, p0, Lcom/moba/wifip2p/TransferClient;->bufferSize:I

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const v0, 0xeac4

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/moba/wifip2p/TransferClient;->threadCount:I

    new-instance v0, Lcom/moba/wifip2p/HighPriorityThreadFactory;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lcom/moba/wifip2p/HighPriorityThreadFactory;-><init>(I)V

    invoke-static {p1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient;->sendFileThread:Ljava/util/concurrent/ExecutorService;

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/moba/wifip2p/TransferClient$2;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferClient$2;-><init>(Lcom/moba/wifip2p/TransferClient;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setPriority(I)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onBind ,error"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "P2PTransferClient"

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/moba/wifip2p/TransferClient;->binder:Lcom/moba/wifip2p/IP2PAidlInterface$Stub;

    return-object p1
.end method

.method public onCreate()V
    .locals 0

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
