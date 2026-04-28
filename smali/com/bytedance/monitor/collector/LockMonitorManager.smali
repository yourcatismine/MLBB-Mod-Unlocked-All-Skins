.class public Lcom/bytedance/monitor/collector/LockMonitorManager;
.super Ljava/lang/Object;
.source "LockMonitorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/LockMonitorManager$a;
    }
.end annotation


# static fields
.field private static final DEFAULT_SIZE:I = 0x64

.field private static final DELIMITER:Ljava/lang/String; = "&#&"

.field private static final LOCK_THREAD_NAME:Ljava/lang/String; = "lock_handler_time"

.field private static final STACK_THREAD_NAME:Ljava/lang/String; = "lock_stack_fetch"

.field private static buffer:[Lcom/bytedance/monitor/collector/LockMonitorManager$a; = null

.field private static bufferSize:I = 0x64

.field private static volatile lastJavaStack:Ljava/lang/String;

.field private static volatile openFetchStack:Z

.field private static position:I

.field private static sLockHandler:Ljava/util/concurrent/ExecutorService;

.field private static sStackBlockingQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sStackFetcher:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x64

    new-array v0, v0, [Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    sput-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->buffer:[Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    new-instance v0, Lcom/bytedance/monitor/collector/LockMonitorManager$1;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/LockMonitorManager$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->sLockHandler:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/bytedance/monitor/collector/LockMonitorManager$2;

    invoke-direct {v0}, Lcom/bytedance/monitor/collector/LockMonitorManager$2;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->sStackFetcher:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->sStackBlockingQueue:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->openFetchStack:Z

    return v0
.end method

.method static synthetic access$100()Ljava/util/concurrent/BlockingQueue;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->sStackBlockingQueue:Ljava/util/concurrent/BlockingQueue;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->lastJavaStack:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/bytedance/monitor/collector/LockMonitorManager;->lastJavaStack:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/monitor/collector/LockMonitorManager;->put(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V

    return-void
.end method

.method public static dumpLockInfo()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    sget v2, Lcom/bytedance/monitor/collector/LockMonitorManager;->bufferSize:I

    if-ge v1, v2, :cond_1

    sget-object v3, Lcom/bytedance/monitor/collector/LockMonitorManager;->buffer:[Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    sget v4, Lcom/bytedance/monitor/collector/LockMonitorManager;->position:I

    add-int/2addr v4, v2

    sub-int/2addr v4, v1

    add-int/lit8 v4, v4, -0x1

    rem-int/2addr v4, v2

    aget-object v2, v3, v4

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->d(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "&#&"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->c(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->b(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->a(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method

.method private static nativeGetJavaStack()V
    .locals 2

    sget-boolean v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->openFetchStack:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->sStackFetcher:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/bytedance/monitor/collector/LockMonitorManager$4;

    invoke-direct {v1}, Lcom/bytedance/monitor/collector/LockMonitorManager$4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private static nativePut(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->sLockHandler:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/bytedance/monitor/collector/LockMonitorManager$3;

    invoke-direct {v1, p0}, Lcom/bytedance/monitor/collector/LockMonitorManager$3;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static put(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/monitor/collector/LockMonitorManager;->buffer:[Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    sget v1, Lcom/bytedance/monitor/collector/LockMonitorManager;->position:I

    aput-object p0, v0, v1

    add-int/lit8 v1, v1, 0x1

    sget p0, Lcom/bytedance/monitor/collector/LockMonitorManager;->bufferSize:I

    rem-int/2addr v1, p0

    sput v1, Lcom/bytedance/monitor/collector/LockMonitorManager;->position:I

    return-void
.end method

.method public static setOpenFetchStack(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/monitor/collector/LockMonitorManager;->openFetchStack:Z

    if-nez p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/bytedance/monitor/collector/LockMonitorManager;->lastJavaStack:Ljava/lang/String;

    :cond_0
    return-void
.end method
