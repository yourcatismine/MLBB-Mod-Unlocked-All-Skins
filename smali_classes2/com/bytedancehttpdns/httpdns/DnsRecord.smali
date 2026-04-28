.class public Lcom/bytedancehttpdns/httpdns/DnsRecord;
.super Ljava/lang/Object;
.source "DnsRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;
    }
.end annotation


# static fields
.field public static final MSG_DNSRECORD_HOST:Ljava/lang/String; = "dnsrecord_host"

.field public static final MSG_HTTPDNS_CACHE_EXPIRED:I = 0xc

.field public static final MSG_REFRESH_HTTPDNS_STALE_CACHE:I = 0xa

.field public static final MSG_REMOVE_HTTPDNS_STALE_CACHE:I = 0xd

.field public static final MSG_REMOVE_LOCALDNS_STALE_CACHE:I = 0xb

.field private static final TAG:Ljava/lang/String; = "veHttpDns"


# instance fields
.field private final mCip:Ljava/lang/String;

.field private final mFetchTime:J

.field private final mHandler:Landroid/os/Handler;

.field private final mHost:Ljava/lang/String;

.field private final mIpv4List:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mIpv6List:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mRtt:J

.field private final mTTL:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JLjava/util/List;Ljava/util/List;IJLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHost:Ljava/lang/String;

    iput-wide p2, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mFetchTime:J

    iput-object p4, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mIpv4List:Ljava/util/List;

    iput-object p5, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mIpv6List:Ljava/util/List;

    int-to-long p1, p6

    iput-wide p1, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mTTL:J

    iput-wide p7, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mRtt:J

    iput-object p9, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mCip:Ljava/lang/String;

    new-instance p1, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsHandler()Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;-><init>(Landroid/os/Looper;Lcom/bytedancehttpdns/httpdns/util/WeakHandler$IHandler;)V

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private setHostToMessage(Landroid/os/Message;)V
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "dnsrecord_host"

    iget-object v2, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHost:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public addHttpDnsRefreshTask()V
    .locals 8

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->batchRefreshEnabled()Z

    move-result v0

    const-wide/16 v1, 0x3e8

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v3, 0xc

    iput v3, v0, Landroid/os/Message;->what:I

    invoke-direct {p0, v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->setHostToMessage(Landroid/os/Message;)V

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    iget-wide v4, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mTTL:J

    mul-long v4, v4, v1

    invoke-virtual {v3, v0, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v3, 0xa

    iput v3, v0, Landroid/os/Message;->what:I

    invoke-direct {p0, v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->setHostToMessage(Landroid/os/Message;)V

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    iget-wide v4, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mTTL:J

    mul-long v4, v4, v1

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsRefreshStaleCacheInterval()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v1

    add-long/2addr v4, v6

    invoke-virtual {v3, v0, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public addHttpDnsRemoveTask()V
    .locals 6

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v1, 0xd

    iput v1, v0, Landroid/os/Message;->what:I

    invoke-direct {p0, v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->setHostToMessage(Landroid/os/Message;)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    iget-wide v2, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mTTL:J

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public addLocalDnsRemoveTask()V
    .locals 6

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v1, 0xb

    iput v1, v0, Landroid/os/Message;->what:I

    invoke-direct {p0, v0}, Lcom/bytedancehttpdns/httpdns/DnsRecord;->setHostToMessage(Landroid/os/Message;)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getLocalDnsCacheTTL()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public getCip()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mCip:Ljava/lang/String;

    return-object v0
.end method

.method public getFetchTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mFetchTime:J

    return-wide v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHost:Ljava/lang/String;

    return-object v0
.end method

.method public getIpv4List()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mIpv4List:Ljava/util/List;

    return-object v0
.end method

.method public getIpv6List()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mIpv6List:Ljava/util/List;

    return-object v0
.end method

.method public getRtt()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mRtt:J

    return-wide v0
.end method

.method public getTTL()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mTTL:J

    return-wide v0
.end method

.method public removeHttpDnsTask()V
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xd

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public removeLocalDnsRemoveTask()V
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/DnsRecord;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    return-void
.end method
