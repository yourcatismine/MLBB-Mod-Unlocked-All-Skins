.class public Lcom/bytedancehttpdns/httpdns/HostResolveManager;
.super Ljava/lang/Object;
.source "HostResolveManager.java"


# static fields
.field public static final MSG_REMOVE_HTTPDNSDOMAIN_DARKROME:I = 0x14

.field private static final TAG:Ljava/lang/String; = "veHttpDns"


# instance fields
.field private final TIME_IN_DARKROOM:J

.field private final mBatchRefreshCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mDetectedHardCodeipsCnt:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mHandler:Landroid/os/Handler;

.field private final mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedancehttpdns/httpdns/util/LRUCache<",
            "Ljava/lang/String;",
            "Lcom/bytedancehttpdns/httpdns/DnsRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mHttpDnsDomainFailedCnt:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Lcom/bytedancehttpdns/httpdns/HostResolveJob;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mHttpDnsResolveResultMap:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;",
            ">;"
        }
    .end annotation
.end field

.field private final mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mLastNetType:I

.field private final mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/bytedancehttpdns/httpdns/DnsRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Lcom/bytedancehttpdns/httpdns/HostResolveJob;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveResultMap:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mDetectedHardCodeipsCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsDomainFailedCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLastNetType:I

    const-wide/32 v0, 0x2bf20

    iput-wide v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->TIME_IN_DARKROOM:J

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mBatchRefreshCount:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public addHttpDnsCache(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/DnsRecord;)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->removeHttpDnsTask()V

    :cond_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->isHttpDnsPrefer()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->refreshStaleCacheEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->addHttpDnsRefreshTask()V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->addHttpDnsRemoveTask()V

    :goto_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->map()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v1, p1, p2}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method addHttpDnsDomainFailedCnt()V
    .locals 4

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsDomainFailedCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsDomainFailedCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x14

    iput v1, v0, Landroid/os/Message;->what:I

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHandler:Landroid/os/Handler;

    const-wide/32 v2, 0x2bf20

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_0
    return-void
.end method

.method public declared-synchronized addHttpDnsJob(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p2, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public addHttpDnsResolvingFuture(Ljava/lang/String;Ljava/util/concurrent/Future;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addHttpDnsStaleCacheHost(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->size()I

    move-result p1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mBatchRefreshCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ge p1, v0, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->batchRefreshHttpDnsStaleCache(Ljava/util/List;)V

    return-void
.end method

.method public addLocalDnsCache(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/DnsRecord;)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->removeLocalDnsRemoveTask()V

    :cond_0
    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->addLocalDnsRemoveTask()V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public declared-synchronized addLocalDnsJob(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    invoke-virtual {v0, p2}, Ljava/util/concurrent/ConcurrentSkipListSet;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p2, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public addLocalDnsResolvingFuture(Ljava/lang/String;Ljava/util/concurrent/Future;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method getDetectedHardCodeipsCnt()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mDetectedHardCodeipsCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method public getHttpDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->map()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v1, p1}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method getHttpDnsDomainFailedCnt()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsDomainFailedCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method public getHttpDnsJobs(Ljava/lang/String;)Ljava/util/concurrent/ConcurrentSkipListSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Lcom/bytedancehttpdns/httpdns/HostResolveJob;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    return-object p1
.end method

.method getHttpDnsResolveResult(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveResultMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveResultMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getHttpDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;
    .locals 1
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

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Future;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLocalDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLocalDnsJobs(Ljava/lang/String;)Ljava/util/concurrent/ConcurrentSkipListSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Lcom/bytedancehttpdns/httpdns/HostResolveJob;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    return-object p1
.end method

.method public getLocalDnsResolvingFuture(Ljava/lang/String;)Ljava/util/concurrent/Future;
    .locals 1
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

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Future;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isHttpDnsResolving(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isLocalDnsResolving(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public onNetworkChanged(Landroid/content/Context;)V
    .locals 3

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->getNetType(Landroid/content/Context;)I

    move-result p1

    iget v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLastNetType:I

    if-eq p1, v0, :cond_5

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->map()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->map()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    invoke-virtual {v2}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->removeHttpDnsTask()V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->evictAll()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->removeLocalDnsRemoveTask()V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    const/4 v0, -0x1

    if-eq p1, v0, :cond_5

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getNetworkChangedRefresh()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    sget-object v1, Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;->CACHE_STALE_NETCHANGED:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    invoke-virtual {v0, v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->doHttpDnsPreload(Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;)V

    :cond_4
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->submitIpv6Detect()V

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_5
    :goto_2
    iput p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLastNetType:I

    return-void
.end method

.method public removeHttpDnsCache(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->removeHttpDnsTask()V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->map()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsCacheMap:Lcom/bytedancehttpdns/httpdns/util/LRUCache;

    invoke-virtual {v1, p1}, Lcom/bytedancehttpdns/httpdns/util/LRUCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method public removeHttpDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V
    .locals 2

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public removeHttpDnsResolveResult(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolveResult(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->removeHttpDnsResultRemoveTask()V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveResultMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public removeHttpDnsResolvingFuture(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeHttpDnsStaleCacheHost(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsStaleCacheHosts:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public removeLocalDnsCache(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getLocalDnsCache(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/DnsRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->removeLocalDnsRemoveTask()V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsCacheMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public removeLocalDnsJob(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)V
    .locals 2

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public removeLocalDnsResolvingFuture(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolvingFutureMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method resetHttpDnsDomainFailedCnt()V
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsDomainFailedCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method setBatchRefreshCount(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mBatchRefreshCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method setDetectedHardCodeipsCnt()V
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mDetectedHardCodeipsCnt:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    return-void
.end method

.method setHttpDnsResolveResult(Ljava/lang/String;I)V
    .locals 1

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsResolveResult(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->removeHttpDnsResultRemoveTask()V

    :cond_0
    new-instance v0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;

    invoke-direct {v0, p1, p2}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;-><init>(Ljava/lang/String;I)V

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveResultMap:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p2, p1, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public shouldHttpDnsCallback(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public shouldHttpDnsTimeoutCallback(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mHttpDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public shouldLocalDnsCallback(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public shouldLocalDnsTimeoutCallback(Lcom/bytedancehttpdns/httpdns/HostResolveJob;)Z
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->mLocalDnsResolveJobs:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
