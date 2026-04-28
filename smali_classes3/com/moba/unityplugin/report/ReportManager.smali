.class public Lcom/moba/unityplugin/report/ReportManager;
.super Ljava/lang/Object;
.source "ReportManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/report/ReportManager$ReportItem;,
        Lcom/moba/unityplugin/report/ReportManager$SendReportThread;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ReportManager"

.field private static mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

.field private static mIndexLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private static mLoggable:Z

.field private static mNewSendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/report/ReportManager$ReportItem;",
            ">;"
        }
    .end annotation
.end field

.field private static mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private static mPrefixIndexMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mReportAvailable:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static mSendCount:Ljava/util/concurrent/atomic/AtomicLong;

.field private static mSendReportThread:Lcom/moba/unityplugin/report/ReportManager$SendReportThread;

.field private static mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static mWaitSendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/report/ReportManager$ReportItem;",
            ">;"
        }
    .end annotation
.end field

.field private static mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method static bridge synthetic -$$Nest$sfgetmAddCount()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmLoggable()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/report/ReportManager;->mLoggable:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmNewSendList()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mNewSendList:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmReportAvailable()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mReportAvailable:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmSendCount()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mSendCount:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmThreadIsRunning()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmWaitSendList()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendList:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmWaitSendLock()Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mReportAvailable:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mSendReportThread:Lcom/moba/unityplugin/report/ReportManager$SendReportThread;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendList:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mNewSendList:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mSendCount:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mPrefixIndexMap:Ljava/util/Map;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mIndexLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static CheckSendReportThread()V
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/report/ReportManager$SendReportThread;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/report/ReportManager$SendReportThread;-><init>(Lcom/moba/unityplugin/report/ReportManager$SendReportThread-IA;)V

    sput-object v0, Lcom/moba/unityplugin/report/ReportManager;->mSendReportThread:Lcom/moba/unityplugin/report/ReportManager$SendReportThread;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/report/ReportManager$SendReportThread;->setPriority(I)V

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mSendReportThread:Lcom/moba/unityplugin/report/ReportManager$SendReportThread;

    invoke-virtual {v0}, Lcom/moba/unityplugin/report/ReportManager$SendReportThread;->start()V

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CheckSendReportThread, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ReportManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static IsRunning()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/report/ReportManager;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    :cond_0
    sget-object v1, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v1, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    sget-object v3, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/report/ReportManager;->CheckSendReportThread()V

    return v2

    :cond_2
    sget-object v1, Lcom/moba/unityplugin/report/ReportManager;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v1, Lcom/moba/unityplugin/report/ReportManager;->mNewSendList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    sget-object v3, Lcom/moba/unityplugin/report/ReportManager;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    if-eqz v1, :cond_4

    invoke-static {}, Lcom/moba/unityplugin/report/ReportManager;->CheckSendReportThread()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :cond_4
    return v1

    :catchall_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "IsRunning, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ReportManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private static QueryIndex(Ljava/lang/String;)J
    .locals 8

    const-string v0, ""

    const-string v1, "QueryIndex, Throwable: "

    const-wide/16 v2, 0x0

    :try_start_0
    sget-object v4, Lcom/moba/unityplugin/report/ReportManager;->mIndexLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    if-nez p0, :cond_0

    const-string p0, "null"

    :cond_0
    sget-object v4, Lcom/moba/unityplugin/report/ReportManager;->mPrefixIndexMap:Ljava/util/Map;

    invoke-interface {v4, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-wide/16 v5, 0x1

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    add-long/2addr v2, v5

    sget-object v4, Lcom/moba/unityplugin/report/ReportManager;->mPrefixIndexMap:Ljava/util/Map;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-wide v5, v2

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "1"

    sget-object v4, Lcom/moba/unityplugin/report/ReportManager;->mPrefixIndexMap:Ljava/util/Map;

    invoke-interface {v4, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    sget-object p0, Lcom/moba/unityplugin/report/ReportManager;->mIndexLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_1
    const-string v0, "ReportManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    sget-object p0, Lcom/moba/unityplugin/report/ReportManager;->mIndexLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    move-wide v5, v2

    :goto_2
    return-wide v5

    :catchall_1
    move-exception p0

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mIndexLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method public static Send(JJJJLjava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "Send, Throwable: "

    sget-object v1, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    new-instance v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;

    invoke-direct {v1}, Lcom/moba/unityplugin/report/ReportManager$ReportItem;-><init>()V

    const-wide/16 v2, 0x0

    cmp-long v4, p0, v2

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getCSharpZoneId()J

    move-result-wide p0

    :goto_0
    iput-wide p0, v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mZoneId:J

    cmp-long p0, p2, v2

    if-lez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getCSharpAccountId()J

    move-result-wide p2

    :goto_1
    iput-wide p2, v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mAccountId:J

    cmp-long p0, p4, v2

    if-lez p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p8}, Lcom/moba/unityplugin/report/ReportManager;->QueryIndex(Ljava/lang/String;)J

    move-result-wide p4

    :goto_2
    iput-wide p4, v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mIndex:J

    cmp-long p0, p6, v2

    if-lez p0, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppBeginTime()J

    move-result-wide p2

    sub-long p6, p0, p2

    :goto_3
    iput-wide p6, v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mStartupTime:J

    iput-object p8, v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mPrefix:Ljava/lang/String;

    iput-object p9, v1, Lcom/moba/unityplugin/report/ReportManager$ReportItem;->mContent:Ljava/lang/String;

    sget-object p0, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendList:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p0, Lcom/moba/unityplugin/report/ReportManager;->mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 p1, 0x1

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception p0

    :try_start_1
    const-string p1, "ReportManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_4
    sget-object p0, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moba/unityplugin/report/ReportManager;->CheckSendReportThread()V

    return-void

    :catchall_1
    move-exception p0

    sget-object p1, Lcom/moba/unityplugin/report/ReportManager;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moba/unityplugin/report/ReportManager;->CheckSendReportThread()V

    throw p0
.end method

.method public static SetLoggable(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/report/ReportManager;->mLoggable:Z

    return-void
.end method

.method public static SetReportAvailable(Z)V
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/report/ReportManager;->mReportAvailable:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
