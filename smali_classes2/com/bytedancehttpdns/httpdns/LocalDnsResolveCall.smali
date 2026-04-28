.class public Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;
.super Ljava/lang/Object;
.source "LocalDnsResolveCall.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field public static final MSG_LOCALDNS_COMPLETED:I = 0x1

.field public static final MSG_LOCALDNS_COMPLETED_HOST_KEY:Ljava/lang/String; = "localdns_completed_host"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final mHost:Ljava/lang/String;

.field private final mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

.field private final mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveManager;Lcom/bytedancehttpdns/httpdns/util/WeakHandler;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "veHttpDns"

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->TAG:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHost:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    iput-object p3, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 12

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHost:Ljava/lang/String;

    invoke-static {v2}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v2

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v6

    sub-long v8, v6, v0

    array-length v0, v2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v3, v2, v1

    instance-of v6, v3, Ljava/net/Inet4Address;

    if-eqz v6, :cond_0

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    instance-of v6, v3, Ljava/net/Inet6Address;

    if-eqz v6, :cond_1

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_3

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    :cond_3
    new-instance v10, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHost:Ljava/lang/String;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v2

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getLocalDnsCacheTTL()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v6

    const-string v11, ""

    move-object v0, v10

    move-wide v7, v8

    move-object v9, v11

    invoke-direct/range {v0 .. v9}, Lcom/bytedancehttpdns/httpdns/DnsRecord;-><init>(Ljava/lang/String;JLjava/util/List;Ljava/util/List;IJLjava/lang/String;)V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHost:Ljava/lang/String;

    invoke-virtual {v0, v1, v10}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addLocalDnsCache(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/DnsRecord;)V
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/net/UnknownHostException;->printStackTrace()V

    :cond_4
    :goto_2
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->isHttpDnsPrefer()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "localdns_completed_host"

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHost:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-virtual {v1, v0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_5
    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/LocalDnsResolveCall;->mHost:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeLocalDnsResolvingFuture(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method
