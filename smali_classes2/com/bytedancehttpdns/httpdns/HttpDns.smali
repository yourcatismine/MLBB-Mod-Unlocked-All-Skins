.class public Lcom/bytedancehttpdns/httpdns/HttpDns;
.super Ljava/lang/Object;
.source "HttpDns.java"

# interfaces
.implements Lcom/bytedancehttpdns/httpdns/util/WeakHandler$IHandler;


# static fields
.field private static final CORE_POOL_SIZE:I = 0x6

.field public static final HTTPDNS_HARDCODEIP_SP_KEY:Ljava/lang/String; = "httpdns_hardcodeips"

.field public static final HTTPDNS_HARDCODEIP_SP_NAME:Ljava/lang/String; = "dispatchersdk_httpdns_hardcodeips"

.field private static final MSG_CALLBACK_DNSRESULT_JOB_KEY:Ljava/lang/String; = "callback_dnsresult_job_key"

.field public static final MSG_CALLBACK_DNSRESULT_KEY:Ljava/lang/String; = "callback_dnsresult_key"

.field private static final MSG_CALLBACK_DNS_RESULT:I = 0x1

.field private static final MSG_DNS_TIMEOUT_JOB_KEY:Ljava/lang/String; = "dns_timeout_job_key"

.field private static final MSG_HTTPDNS_PREFER_TIMEOUT:I = 0x2

.field private static final MSG_HTTPDNS_PREFER_TIMEOUT_JOB_KEY:Ljava/lang/String; = "httpdns_timeout_job_key"

.field private static final MSG_HTTPDNS_REQUEST_TIMEOUT:I = 0x4

.field private static final MSG_LOAD_LOCAL_HARDCODEIPS:I = 0x5

.field private static final MSG_LOCALDNS_REQUEST_TIMEOUT:I = 0x3

.field private static final MSG_ON_NETWORK_CHANGED:I = 0x6

.field private static final MSG_ON_RESUME:I = 0x7

.field private static TAG:Ljava/lang/String; = "veHttpDns"

.field private static mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

.field private static mHttpDnsHandlerThread:Landroid/os/HandlerThread;

.field private static volatile mInstance:Lcom/bytedancehttpdns/httpdns/HttpDns;

.field private static mSdkVersion:Ljava/lang/String;

.field private static final mThreadPool:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private mAppId:Ljava/lang/String;

.field private final mEnableBatchRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mEnableCacheStaleRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mEnableCompareLocalDnsHttpDns:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mEnableDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mEnableHttpDns:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mEnableHttpDnsWithIpv6Only:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mEnableNetworkChangedRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mEnableUseStaleCache:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mHasSetHttpDnsDepend:Z

.field private final mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

.field private final mHttpDnsAppMonitor:Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;

.field private volatile mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

.field private mHttpDnsDomain:Ljava/lang/String;

.field private final mHttpDnsPreferInterval:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mHttpDnsRefreshStaleCacheInterval:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mHttpDnsRequestTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mHttpDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mIsHttpDnsPrefer:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mLocalDnsCacheTTL:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mLocalDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mMainThreadHandler:Landroid/os/Handler;

.field private final mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mTimeStampsDiff:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mThreadPool:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableHttpDns:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mIsHttpDnsPrefer:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;

    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v2, 0x1e

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mLocalDnsCacheTTL:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v2, 0x1388

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsPreferInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v2, 0x3c

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsRefreshStaleCacheInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableCompareLocalDnsHttpDns:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x5

    invoke-direct {v0, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mLocalDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v3, 0x0

    invoke-direct {v0, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mTimeStampsDiff:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;

    invoke-direct {v0}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsAppMonitor:Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;

    iput-boolean v2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHasSetHttpDnsDepend:Z

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableNetworkChangedRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableCacheStaleRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v3, 0xf

    invoke-direct {v0, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsRequestTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableUseStaleCache:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableBatchRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableHttpDnsWithIpv6Only:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lcom/bytedancehttpdns/httpdns/HttpDns$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns$1;-><init>(Lcom/bytedancehttpdns/httpdns/HttpDns;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mMainThreadHandler:Landroid/os/Handler;

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "HTTPDNS-Handler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    sget-object v1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;-><init>(Landroid/os/Looper;Lcom/bytedancehttpdns/httpdns/util/WeakHandler$IHandler;)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-direct {v1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private addSuccessTaskToDnsResult(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;",
            "Ljava/util/List<",
            "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;",
            ">;J)V"
        }
    .end annotation

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p3

    sget-object p3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget p4, p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v0, v1, v2, p3, p4}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object p2, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    return-void
.end method

.method private callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V
    .locals 3

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "callback_dnsresult_job_key"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    const-string p1, "callback_dnsresult_key"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mMainThreadHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private getDnsResultInHttpDnsPreferTime(Ljava/util/concurrent/Future;Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;"
        }
    .end annotation

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_2

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v8

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_FUTURE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v3, v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {v10, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p2, p3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    new-instance p2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v8

    sget-object p3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez p1, :cond_0

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    :goto_0
    iget v2, v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {p2, v0, v1, p3, v2}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {v10, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p1, :cond_1

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    :cond_1
    iput-object v10, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    return-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object p1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v6, p1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p2

    move-object v2, v10

    move-wide v3, v8

    move v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCacheAfterHttpDnsSubmit(Ljava/lang/String;Ljava/util/List;JZIZ)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1

    :cond_3
    :try_start_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsPreferInterval()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    int-to-long v0, v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v0, v1, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    sget-object p1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v6, p1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p2

    move-object v2, v10

    move-wide v3, v8

    move v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCacheAfterHttpDnsSubmit(Ljava/lang/String;Ljava/util/List;JZIZ)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    sget-object p1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->PREFER_TIMEOUT:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v6, p1, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p2

    move-object v2, v10

    move-wide v3, v8

    move v5, p3

    invoke-direct/range {v0 .. v7}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCacheAfterHttpDnsSubmit(Ljava/lang/String;Ljava/util/List;JZIZ)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1
.end method

.method private getHttpDnsResultForHostAsyncInternal(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 6

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->inValidConfigure(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->isHttpDnsPrefer()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-eqz p3, :cond_1

    invoke-direct {p0, p1, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p3

    if-eqz p3, :cond_1

    return-object p3

    :cond_1
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p3, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    invoke-direct {p0, p1, p3, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsAndLocalDnsResolve(Ljava/lang/String;Ljava/util/List;Z)Ljava/util/concurrent/Future;

    new-instance v0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-direct {v0, p1, p2, p3}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;-><init>(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;Z)V

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsJob(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 p2, 0x2

    iput p2, p1, Landroid/os/Message;->what:I

    iput-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string p3, "httpdns_timeout_job_key"

    invoke-virtual {p2, p3, v0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    sget-object p2, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    iget-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsPreferInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    int-to-long v2, p3

    invoke-virtual {p2, p1, v2, v3}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    invoke-direct {p0, p1, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p3

    if-eqz p3, :cond_3

    return-object p3

    :cond_3
    iget-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p3, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isLocalDnsResolving(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_4

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitLocalDnsResolve(Ljava/lang/String;)Ljava/util/concurrent/Future;

    :cond_4
    new-instance p3, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    const/4 v0, 0x1

    invoke-direct {p3, p1, p2, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;-><init>(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;Z)V

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1, p3}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addLocalDnsJob(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 p2, 0x3

    iput p2, p1, Landroid/os/Message;->what:I

    iput-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string v0, "dns_timeout_job_key"

    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {p1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    sget-object p2, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    iget-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mLocalDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p3

    int-to-long v2, p3

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    invoke-virtual {p2, p1, v2, v3}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :goto_0
    return-object v1
.end method

.method private getHttpDnsResultForHostSyncBlockInternal(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 8

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getHttpDnsResultForHostSyncBlock for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->inValidConfigure(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    iget-object p2, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_HOST:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v2, v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    const-wide/16 v3, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_HOST:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v2, v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1

    :cond_0
    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->isHttpDnsPrefer()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    invoke-direct {p0, p1, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p2

    if-eqz p2, :cond_1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "return httpdns cache for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p2, v2, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    invoke-direct {p0, p1, p2, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsAndLocalDnsResolve(Ljava/lang/String;Ljava/util/List;Z)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, v0, p1, p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getDnsResultInHttpDnsPreferTime(Ljava/util/concurrent/Future;Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1

    :cond_2
    if-eqz p2, :cond_3

    invoke-direct {p0, p1, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p2

    if-eqz p2, :cond_3

    return-object p2

    :cond_3
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isLocalDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    goto :goto_0

    :cond_4
    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitLocalDnsResolve(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_5

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_FUTURE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v2, v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v0, v4, v5, v1, v2}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1, p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForLocalDnsPreferRequest(Ljava/lang/String;Ljava/util/List;)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1

    :cond_5
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-direct {p0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez v0, :cond_6

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    goto :goto_1

    :cond_6
    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    :goto_1
    iget v3, v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_7

    invoke-direct {p0, p1, p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForLocalDnsPreferRequest(Ljava/lang/String;Ljava/util/List;)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    goto :goto_4

    :cond_7
    iput-object p2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    goto :goto_4

    :cond_8
    :try_start_0
    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mLocalDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    int-to-long v4, v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v4, v5, v6}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    invoke-direct {p0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    sget-object v6, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez v0, :cond_9

    sget-object v7, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->LOCALDNS_RESOLVE_FAIL:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    :goto_2
    iget v7, v7, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    goto :goto_3

    :cond_9
    sget-object v7, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    goto :goto_2

    :goto_3
    invoke-direct {v1, v4, v5, v6, v7}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_a

    invoke-direct {p0, p1, p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForLocalDnsPreferRequest(Ljava/lang/String;Ljava/util/List;)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    move-object v0, p1

    goto :goto_4

    :cond_a
    iput-object p2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->PREFER_TIMEOUT:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v2, v2, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v0, v4, v5, v1, v2}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1, p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForLocalDnsPreferRequest(Ljava/lang/String;Ljava/util/List;)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    :goto_4
    return-object v0
.end method

.method private getHttpDnsResultForLocalDnsPreferRequest(Ljava/lang/String;Ljava/util/List;)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;",
            ">;)",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;"
        }
    .end annotation

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v7

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v4, v4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object p2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_UNSET:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-virtual {p0, v0, v1, v9}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v7

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_FUTURE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v3, v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    iput-object p2, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    return-object p1

    :cond_2
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-direct {p0, p1, v9}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v1

    const/4 v6, 0x1

    move-object v0, p0

    move-object v2, p2

    move-wide v3, v7

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/bytedancehttpdns/httpdns/HttpDns;->localDnsPerferAddTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;JLjava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    goto :goto_1

    :cond_3
    :try_start_0
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    invoke-direct {p0, p1, v9}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v1

    const/4 v6, 0x1

    move-object v0, p0

    move-object v2, p2

    move-wide v3, v7

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/bytedancehttpdns/httpdns/HttpDns;->localDnsPerferAddTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;JLjava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    invoke-direct {p0, p1, v9}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v1

    const/4 v6, 0x0

    move-object v0, p0

    move-object v2, p2

    move-wide v3, v7

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/bytedancehttpdns/httpdns/HttpDns;->localDnsPerferAddTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;JLjava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public static getService()Lcom/bytedancehttpdns/httpdns/HttpDns;
    .locals 2

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mInstance:Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mInstance:Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedancehttpdns/httpdns/HttpDns;

    invoke-direct {v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;-><init>()V

    sput-object v1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mInstance:Lcom/bytedancehttpdns/httpdns/HttpDns;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mInstance:Lcom/bytedancehttpdns/httpdns/HttpDns;

    return-object v0
.end method

.method private inValidConfigure(Ljava/lang/String;)Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHasSetHttpDnsDepend:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    const-string v0, "you have not set httpdns depend"

    invoke-static {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableHttpDns:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    const-string v0, "httpdns was unabled by tnc"

    invoke-static {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1
    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->isValidHost(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    const-string v0, "illegal host"

    invoke-static {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2
    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/IPAddressUtils;->isValidIpv4(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/IPAddressUtils;->isValidIpv6(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return p1

    :cond_4
    :goto_0
    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    const-string v0, "host is ipaddress"

    invoke-static {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method private localDnsPerferAddTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;JLjava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;",
            "Ljava/util/List<",
            "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;",
            ">;J",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;"
        }
    .end annotation

    if-nez p1, :cond_2

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    if-eqz p6, :cond_1

    iget-object p6, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p6, p5}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolveResult(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    move-result-object p5

    new-instance p6, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p3

    sget-object p3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez p5, :cond_0

    sget-object p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->UNKNOWN:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget p4, p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    goto :goto_0

    :cond_0
    invoke-virtual {p5}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->getResult()I

    move-result p4

    :goto_0
    invoke-direct {p6, v0, v1, p3, p4}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    new-instance p5, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p3

    sget-object p3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->PREFER_TIMEOUT:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget p4, p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {p5, v0, v1, p3, p4}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    iput-object p2, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    goto :goto_2

    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->addSuccessTaskToDnsResult(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;J)V

    :goto_2
    return-object p1
.end method

.method private lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 9

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object p2, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "httpdns cache for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->useStaleCacheEnabled()Z

    move-result v2

    const-wide/16 v3, 0x3e8

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getTTL()J

    move-result-wide v5

    mul-long v5, v5, v3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getFetchTime()J

    move-result-wide v7

    add-long/2addr v5, v7

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v7

    cmp-long v2, v5, v7

    if-gez v2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "can\'t use stale cache and cache for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is staled"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;)V

    return-object v1

    :cond_1
    new-instance v2, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {v2}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getIpv4List()Ljava/util/List;

    move-result-object v5

    iput-object v5, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->ipv4List:Ljava/util/List;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getIpv6List()Ljava/util/List;

    move-result-object v5

    iput-object v5, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->ipv6List:Ljava/util/List;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getTTL()J

    move-result-wide v5

    iput-wide v5, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->ttl:J

    iput-object p1, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->host:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getRtt()J

    move-result-wide v5

    iput-wide v5, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->rtt:J

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getCip()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->cip:Ljava/lang/String;

    if-eqz p2, :cond_3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getTTL()J

    move-result-wide p1

    mul-long p1, p1, v3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getFetchTime()J

    move-result-wide v3

    add-long/2addr p1, v3

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v3

    cmp-long v0, p1, v3

    if-lez v0, :cond_2

    sget-object p1, Lcom/bytedancehttpdns/httpdns/Source;->HTTPDNS_REQUEST:Lcom/bytedancehttpdns/httpdns/Source;

    iput-object p1, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->source:Lcom/bytedancehttpdns/httpdns/Source;

    return-object v2

    :cond_2
    return-object v1

    :cond_3
    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getTTL()J

    move-result-wide p1

    mul-long p1, p1, v3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getFetchTime()J

    move-result-wide v0

    add-long/2addr p1, v0

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v0

    cmp-long v3, p1, v0

    if-lez v3, :cond_4

    sget-object p1, Lcom/bytedancehttpdns/httpdns/Source;->HTTPDNS_CACHE:Lcom/bytedancehttpdns/httpdns/Source;

    iput-object p1, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->source:Lcom/bytedancehttpdns/httpdns/Source;

    goto :goto_0

    :cond_4
    sget-object p1, Lcom/bytedancehttpdns/httpdns/Source;->HTTPDNS_STALE_CACHE:Lcom/bytedancehttpdns/httpdns/Source;

    iput-object p1, v2, Lcom/bytedancehttpdns/httpdns/DnsResult;->source:Lcom/bytedancehttpdns/httpdns/Source;

    :goto_0
    return-object v2
.end method

.method private lookupHttpDnsCacheAfterHttpDnsSubmit(Ljava/lang/String;Ljava/util/List;JZIZ)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;",
            ">;JZIZ)",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    if-nez v0, :cond_4

    if-eqz p7, :cond_1

    iget-object p7, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p7, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolveResult(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    move-result-object p7

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p3

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez p7, :cond_0

    sget-object p7, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget p7, p7, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    goto :goto_0

    :cond_0
    invoke-virtual {p7}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->getResult()I

    move-result p7

    :goto_0
    invoke-direct {v0, v1, v2, v3, p7}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    new-instance p7, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p3

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->PREFER_TIMEOUT:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v3, v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {p7, v0, v1, v2, v3}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, p7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    invoke-direct {p0, p1, p5}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    new-instance p5, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p3

    sget-object p3, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    sget-object p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget p6, p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    :goto_2
    invoke-direct {p5, v0, v1, p3, p6}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p2, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p1, :cond_3

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    :cond_3
    move-object v0, p1

    iput-object p2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    goto :goto_3

    :cond_4
    invoke-direct {p0, v0, p2, p3, p4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->addSuccessTaskToDnsResult(Lcom/bytedancehttpdns/httpdns/DnsResult;Ljava/util/List;J)V

    :goto_3
    return-object v0
.end method

.method private lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 4

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {v0}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getIpv4List()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->ipv4List:Ljava/util/List;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getIpv6List()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->ipv6List:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mLocalDnsCacheTTL:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->ttl:J

    iput-object p1, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->host:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getRtt()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->rtt:J

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getCip()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->cip:Ljava/lang/String;

    if-eqz p2, :cond_1

    sget-object p1, Lcom/bytedancehttpdns/httpdns/Source;->LOCALDNS_REQUEST:Lcom/bytedancehttpdns/httpdns/Source;

    iput-object p1, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->source:Lcom/bytedancehttpdns/httpdns/Source;

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/bytedancehttpdns/httpdns/Source;->LOCALDNS_CACHE:Lcom/bytedancehttpdns/httpdns/Source;

    iput-object p1, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->source:Lcom/bytedancehttpdns/httpdns/Source;

    :goto_0
    return-object v0
.end method

.method private setLogLevel()V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->setLogLevel(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    invoke-static {v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->setLogLevel(I)V

    :goto_0
    return-void
.end method

.method private submitHttpDnsAndLocalDnsResolve(Ljava/lang/String;Ljava/util/List;Z)Ljava/util/concurrent/Future;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;Z)",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getFetchTime()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->getTTL()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    add-long/2addr v1, v3

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v3

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsPreferInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    int-to-long v5, v0

    add-long/2addr v3, v5

    cmp-long v0, v1, v3

    if-gtz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p2, v1, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isLocalDnsResolving(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitLocalDnsResolve(Ljava/lang/String;)Ljava/util/concurrent/Future;

    :cond_1
    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object p1

    goto :goto_1

    :cond_2
    monitor-enter p0

    :try_start_0
    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object p1

    goto :goto_0

    :cond_3
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_UNSET:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-virtual {p0, p2, p1, p3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;

    move-result-object p1

    :goto_0
    monitor-exit p0

    :goto_1
    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private submitHttpDnsTaskForLocalDnsPreferReq(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_UNSET:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x4

    iput v1, v0, Landroid/os/Message;->what:I

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "dns_timeout_job_key"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private declared-synchronized submitLocalDnsResolve(Ljava/lang/String;)Ljava/util/concurrent/Future;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isLocalDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_0
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    sget-object v4, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-direct {v2, p1, v3, v4}, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;-><init>(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveManager;Lcom/bytedancehttpdns/httpdns/util/WeakHandler;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1, p1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addLocalDnsResolvingFuture(Ljava/lang/String;Ljava/util/concurrent/Future;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/util/concurrent/RejectedExecutionException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private syncNonBlockSetTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;Ljava/util/List;J)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;",
            "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;",
            "Ljava/util/List<",
            "Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;",
            ">;J)",
            "Lcom/bytedancehttpdns/httpdns/DnsResult;"
        }
    .end annotation

    new-instance v0, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p4

    if-nez p1, :cond_0

    sget-object p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    goto :goto_0

    :cond_0
    sget-object p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    :goto_0
    iget p4, p4, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v0, v1, v2, p2, p4}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p1, :cond_1

    iput-object p3, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    goto :goto_1

    :cond_1
    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    iput-object p3, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    :goto_1
    return-object p1
.end method


# virtual methods
.method addHttpDnsStaleCacheHost(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->batchRefreshEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsStaleCacheHost(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method batchRefreshEnabled()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableBatchRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method batchRefreshHttpDnsStaleCache(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "batch refresh httpdns result for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->REFRESH_BATCH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;

    return-void
.end method

.method declared-synchronized doHttpDnsPreload(Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->size()I

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->size()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v3, v2}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_3

    monitor-exit p0

    return-void

    :cond_3
    :try_start_1
    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "httpdns preload for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v1, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_4
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public enableBatchRefresh(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableBatchRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public enableHttpdnsWithIpv6Only(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableHttpDnsWithIpv6Only:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public enableNetworkChangedRefresh(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableNetworkChangedRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public enableRefreshStaleCache(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableCacheStaleRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public getAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mAppId:Ljava/lang/String;

    return-object v0
.end method

.method getCurrentTimeStamps()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mTimeStampsDiff:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method getHardCodeIps()Ljava/util/concurrent/ConcurrentSkipListSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;

    return-object v0
.end method

.method public getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    return-object v0
.end method

.method getHttpDnsDomain()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDomain:Ljava/lang/String;

    return-object v0
.end method

.method getHttpDnsHandler()Lcom/bytedancehttpdns/httpdns/util/WeakHandler;
    .locals 1

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    return-object v0
.end method

.method getHttpDnsPreferInterval()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsPreferInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method getHttpDnsRefreshStaleCacheInterval()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsRefreshStaleCacheInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method public getHttpDnsRequestTimeout()I
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsRequestTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public getHttpDnsResultForHostAsync(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForHostAsyncInternal(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1
.end method

.method public getHttpDnsResultForHostSyncBlock(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForHostSyncBlockInternal(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1
.end method

.method public getHttpDnsResultForHostSyncNonBlock(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 12

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->inValidConfigure(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    invoke-direct {p1}, Lcom/bytedancehttpdns/httpdns/DnsResult;-><init>()V

    iget-object v0, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_HOST:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v3, v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    const-wide/16 v4, 0x0

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p1, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    sget-object v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->INVALID_HOST:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    iget v3, v3, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->isHttpDnsPrefer()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-direct {p0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    new-instance v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v10

    sget-object v5, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez v0, :cond_1

    sget-object v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    goto :goto_0

    :cond_1
    sget-object v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    :goto_0
    iget v6, v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_2

    iput-object v9, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    return-object v0

    :cond_2
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_UNSET:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-virtual {p0, v0, v2, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;

    :cond_3
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    :goto_1
    invoke-direct {p0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v7

    sget-object v8, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/bytedancehttpdns/httpdns/HttpDns;->syncNonBlockSetTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;Ljava/util/List;J)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1

    :cond_5
    invoke-direct {p0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    new-instance v2, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v10

    sget-object v5, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->LOCALDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    if-nez v0, :cond_6

    sget-object v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->EMPTY_CACHE:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    goto :goto_2

    :cond_6
    sget-object v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->OK:Lcom/bytedancehttpdns/httpdns/DnsErrorCode;

    :goto_2
    iget v6, v6, Lcom/bytedancehttpdns/httpdns/DnsErrorCode;->mValue:I

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo;-><init>(JLcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;I)V

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_7

    iput-object v9, v0, Lcom/bytedancehttpdns/httpdns/DnsResult;->taskInfoList:Ljava/util/List;

    return-object v0

    :cond_7
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isLocalDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isLocalDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitLocalDnsResolve(Ljava/lang/String;)Ljava/util/concurrent/Future;

    :cond_8
    monitor-exit p0

    goto :goto_3

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :cond_9
    :goto_3
    invoke-direct {p0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v7

    sget-object v8, Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;->HTTPDNS:Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/bytedancehttpdns/httpdns/HttpDns;->syncNonBlockSetTaskInfo(Lcom/bytedancehttpdns/httpdns/DnsResult;Lcom/bytedancehttpdns/httpdns/DnsTaskInfo$TaskInfoSource;Ljava/util/List;J)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1
.end method

.method public getHttpDnsResultForHostWithoutCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForHostSyncBlockInternal(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1
.end method

.method public getHttpDnsResultForHostWithoutCacheAsync(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;)Lcom/bytedancehttpdns/httpdns/DnsResult;
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsResultForHostAsyncInternal(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object p1

    return-object p1
.end method

.method getLocalDnsCacheTTL()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mLocalDnsCacheTTL:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method getNetworkChangedRefresh()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableNetworkChangedRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public handleMsg(Landroid/os/Message;)V
    .locals 6

    if-eqz p1, :cond_1a

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-nez v0, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;

    if-nez v0, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;

    if-nez v0, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    if-nez v0, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    if-nez v0, :cond_0

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    :try_start_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-eqz v0, :cond_2

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "httpdns_timeout_job_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->shouldHttpDnsTimeoutCallback(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->isLocalDnsExpired()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    goto/16 :goto_6

    :cond_2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v1, :cond_7

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "httpdns_completed_hosts"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->shouldHttpDnsCallback(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsJobs(Ljava/lang/String;)Ljava/util/concurrent/ConcurrentSkipListSet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    invoke-direct {p0, v0, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v4

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedancehttpdns/httpdns/HttpDns;->isHttpDnsPrefer()Z

    move-result v5

    if-eqz v5, :cond_6

    if-nez v4, :cond_6

    invoke-virtual {v3}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->isLocalDnsExpired()Z

    move-result v4

    invoke-direct {p0, v0, v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v4

    :cond_6
    invoke-direct {p0, v3, v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v4, v3}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    goto :goto_1

    :cond_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;

    const/4 v3, 0x0

    if-eqz v0, :cond_b

    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v2, :cond_b

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "localdns_completed_host"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->shouldLocalDnsCallback(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsJobs(Ljava/lang/String;)Ljava/util/concurrent/ConcurrentSkipListSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    invoke-direct {p0, p1, v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupLocalDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v4

    if-nez v4, :cond_a

    invoke-direct {p0, p1, v3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v4

    if-nez v4, :cond_9

    invoke-direct {p0, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsTaskForLocalDnsPreferReq(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsJob(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    goto :goto_3

    :cond_9
    invoke-direct {p0, v1, v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    goto :goto_3

    :cond_a
    invoke-direct {p0, v1, v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    :goto_3
    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v4, v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeLocalDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    goto :goto_2

    :cond_b
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "dns_timeout_job_key"

    if-eqz v0, :cond_f

    :try_start_1
    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v1, :cond_f

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    if-nez p1, :cond_c

    return-void

    :cond_c
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->shouldLocalDnsTimeoutCallback(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->lookupHttpDnsCache(Ljava/lang/String;Z)Lcom/bytedancehttpdns/httpdns/DnsResult;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    goto :goto_4

    :cond_d
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsTaskForLocalDnsPreferReq(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    :cond_e
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsJob(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    :goto_4
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeLocalDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    goto/16 :goto_6

    :cond_f
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-eqz v0, :cond_11

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_11

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    if-nez p1, :cond_10

    return-void

    :cond_10
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->shouldHttpDnsTimeoutCallback(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->callbackDnsResultInMainthread(Lcom/bytedancehttpdns/httpdns/HostResolveJob;Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V

    goto/16 :goto_6

    :cond_11
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-eqz v0, :cond_13

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_13

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "dispatchersdk_httpdns_hardcodeips"

    invoke-virtual {p1, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "httpdns_hardcodeips"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1a

    :try_start_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    :goto_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v3, p1, :cond_1a

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_13
    :try_start_3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-eqz v0, :cond_14

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_14

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->onNetworkChanged(Landroid/content/Context;)V

    goto/16 :goto_6

    :cond_14
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-eqz v0, :cond_15

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_15

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitIpv6Detect()V

    goto/16 :goto_6

    :cond_15
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    if-eqz v0, :cond_17

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "dnsrecord_host"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    return-void

    :cond_16
    iget p1, p1, Landroid/os/Message;->what:I

    packed-switch p1, :pswitch_data_0

    goto :goto_6

    :pswitch_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->removeHttpDnsCache(Ljava/lang/String;)V

    goto :goto_6

    :pswitch_1
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->addHttpDnsStaleCacheHost(Ljava/lang/String;)V

    goto :goto_6

    :pswitch_2
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->removeLocalDnsStaleCache(Ljava/lang/String;)V

    goto :goto_6

    :pswitch_3
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->refreshHttpDnsCache(Ljava/lang/String;)V

    goto :goto_6

    :cond_17
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    if-eqz v0, :cond_18

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_18

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->resetHttpDnsDomainFailedCnt()V

    goto :goto_6

    :cond_18
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    if-eqz v0, :cond_1a

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1a

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "httpdns_resolve_result"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    return-void

    :cond_19
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsResolveResult(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :catch_0
    :cond_1a
    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method isHttpDnsPrefer()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mIsHttpDnsPrefer:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableHttpDnsWithIpv6Only:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->ipv6Only()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public onNetworkChanged()V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v1, 0x6

    iput v1, v0, Landroid/os/Message;->what:I

    sget-object v1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-virtual {v1, v0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onResume()V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v1, 0x7

    iput v1, v0, Landroid/os/Message;->what:I

    sget-object v1, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-virtual {v1, v0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method refreshHttpDnsCache(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "refresh httpdns stale cache for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->isValidHost(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mIsHttpDnsPrefer:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_STALE_EXPIRED:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;

    :cond_0
    return-void
.end method

.method refreshStaleCacheEnabled()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableCacheStaleRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method removeHttpDnsCache(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->isValidHost(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsCache(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method removeLocalDnsStaleCache(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->isValidHost(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeLocalDnsCache(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setAppId(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mAppId:Ljava/lang/String;

    return-void
.end method

.method public setBatchRefreshCount(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->setBatchRefreshCount(I)V

    return-void
.end method

.method public setCurrentTimeStamps(J)V
    .locals 3

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mTimeStampsDiff:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr p1, v1

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method public setEnableDebug(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableDebug:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-direct {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->setLogLevel()V

    return-void
.end method

.method public setHttpDnsBackupDomainList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setHttpDnsCacheStaleTime(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsRefreshStaleCacheInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setHttpDnsDepend(Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;)V
    .locals 5

    iget-boolean v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHasSetHttpDnsDepend:Z

    if-eqz v0, :cond_0

    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    const-string v0, "you have set httpdns depend before."

    invoke-static {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_5

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsAccountID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsSecretKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->isTemporaryAuthentication()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsTemporaryKeyTimeStamp()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_5

    :cond_1
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDomain:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHasSetHttpDnsDepend:Z

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getAppId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getAppId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mAppId:Ljava/lang/String;

    :cond_2
    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitIpv6Detect()V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsAppMonitor:Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->registerAppMonitorListener(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->setLogLevel()V

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getPreloadDomains()[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getPreloadDomains()[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getPreloadDomains()[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    const/16 v0, 0xa

    if-gt p1, v0, :cond_3

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    invoke-interface {v0}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getPreloadDomains()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->addAll(Ljava/util/Collection;)Z

    sget-object p1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->PRELOAD_BATCH:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->doHttpDnsPreload(Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;)V

    goto :goto_0

    :cond_3
    sget-object p1, Lcom/bytedancehttpdns/httpdns/HttpDns;->TAG:Ljava/lang/String;

    const-string v0, "httpdns preload domains\'s number must less than 10, httpdns preload is skipped."

    invoke-static {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/4 v0, 0x5

    iput v0, p1, Landroid/os/Message;->what:I

    iput-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "you must set httpdns domain and backup domains"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "you must set correct httpdns depend"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setHttpDnsDomain(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDomain:Ljava/lang/String;

    return-void
.end method

.method setHttpDnsHardCodeIps(Lorg/json/JSONArray;)V
    .locals 4

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->clear()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHardCodeIps:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsDepend:Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    invoke-interface {v1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "dispatchersdk_httpdns_hardcodeips"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "httpdns_hardcodeips"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    return-void
.end method

.method public setHttpDnsPrefer(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mIsHttpDnsPrefer:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setHttpDnsPreferTime(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsPreferInterval:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public setHttpDnsRequestTimeout(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsRequestTimeout:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public declared-synchronized setPreloadHosts(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->clear()V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mPreResolveHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setUseStaleCache(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableUseStaleCache:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method declared-synchronized submitHttpDnsResolve(Ljava/util/List;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Z)Ljava/util/concurrent/Future;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;",
            "Z)",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->isHttpDnsResolving(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    if-nez v1, :cond_1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    :cond_1
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p3, :cond_4

    monitor-exit p0

    return-object v0

    :cond_4
    :try_start_1
    sget-object p3, Lcom/bytedancehttpdns/httpdns/HttpDns;->mThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->transHostList2String(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedancehttpdns/httpdns/HttpDns;->mSdkVersion:Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    sget-object v6, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    move-object v1, v7

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveManager;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Lcom/bytedancehttpdns/httpdns/util/WeakHandler;)V

    invoke-interface {p3, v7}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p3, p2, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsResolvingFuture(Ljava/lang/String;Ljava/util/concurrent/Future;)V

    iget-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mIsHttpDnsPrefer:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-eqz p3, :cond_5

    iget-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p3, p2}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsStaleCacheHost(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception p1

    :try_start_2
    invoke-virtual {p1}, Ljava/util/concurrent/RejectedExecutionException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_6
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_7
    :goto_2
    monitor-exit p0

    return-object v0
.end method

.method submitIpv6Detect()V
    .locals 2

    :try_start_0
    sget-object v0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/bytedancehttpdns/httpdns/Ipv6DetectCall;

    invoke-direct {v1}, Lcom/bytedancehttpdns/httpdns/Ipv6DetectCall;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/util/concurrent/RejectedExecutionException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method useStaleCacheEnabled()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDns;->mEnableUseStaleCache:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method
