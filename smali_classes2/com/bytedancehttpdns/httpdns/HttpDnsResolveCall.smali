.class public Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;
.super Ljava/lang/Object;
.source "HttpDnsResolveCall.java"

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
.field private static final DEVICE_PLATFORM:Ljava/lang/String; = "android"

.field private static final HTTPDNS_SOURCE:Ljava/lang/String; = "bd_dispatch_sdk"

.field public static final MSG_HTTPDDNS_COMPLETED_HOSTS_KEY:Ljava/lang/String; = "httpdns_completed_hosts"

.field public static final MSG_HTTPDNS_COMPLETED:I = 0x3

.field private static final TAG:Ljava/lang/String; = "veHttpDns"


# instance fields
.field private mCacheStaleReason:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

.field private final mCallbackHostList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mHostList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

.field private final mHosts:Ljava/lang/String;

.field private final mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

.field private final mSdkVersion:Ljava/lang/String;

.field private mType:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/HostResolveManager;Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;Lcom/bytedancehttpdns/httpdns/util/WeakHandler;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostList:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mCallbackHostList:Ljava/util/List;

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mType:I

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHosts:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mSdkVersion:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    iput-object p4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mCacheStaleReason:Lcom/bytedancehttpdns/httpdns/DnsRecord$CacheStaleReason;

    iput-object p5, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    return-void
.end method

.method private doHttpDnsRequest(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/util/Ipv6ConnectionManager;->getIpv6GloballyReachable()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mType:I

    :cond_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v1

    const-wide/32 v3, 0x36ee80

    add-long/2addr v1, v3

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    move-result-object v3

    invoke-interface {v3}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsAccountID()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    move-result-object v3

    invoke-interface {v3}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsSecretKey()Ljava/lang/String;

    move-result-object v6

    iget-object v9, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHosts:Ljava/lang/String;

    const-string v10, ""

    iget v3, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mType:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    move-wide v7, v1

    invoke-static/range {v5 .. v11}, Lcom/bytedancehttpdns/httpdns/util/DigestUtil;->calculateSign(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/resolve?domain="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHosts:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&type="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mType:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "&account_id="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    move-result-object v4

    invoke-interface {v4}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsAccountID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&sign="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&timestamp="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getDetectedHardCodeipsCnt()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    const-string v1, "&refresh_bkup_ip=1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->setDetectedHardCodeipsCnt()V

    :cond_1
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "&appid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;->executeGet(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;

    move-result-object p1

    return-object p1
.end method

.method private parseHttpDnsResponse(Ljava/lang/String;J)V
    .locals 4

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x1

    if-le p1, v1, :cond_2

    const-string p1, "dns"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const-string v1, "cip"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {p0, v3, p2, p3, v1}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->parseSingleHostHttpDnsResponse(Lorg/json/JSONObject;JLjava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const-string p1, ""

    invoke-direct {p0, v0, p2, p3, p1}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->parseSingleHostHttpDnsResponse(Lorg/json/JSONObject;JLjava/lang/String;)V

    :cond_3
    const-string p1, "httpdns_backup_ip"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->setHttpDnsHardCodeIps(Lorg/json/JSONArray;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    return-void
.end method

.method private parseSingleHostHttpDnsResponse(Lorg/json/JSONObject;JLjava/lang/String;)V
    .locals 11

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "host"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ttl"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v1, "ips"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_3

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedancehttpdns/httpdns/util/IPAddressUtils;->isValidIpv6(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lcom/bytedancehttpdns/httpdns/util/IPAddressUtils;->isValidIpv4(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p4, "cip"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    :cond_4
    move-object v10, p4

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p1

    if-gtz p1, :cond_5

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_6

    :cond_5
    new-instance p1, Lcom/bytedancehttpdns/httpdns/DnsRecord;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p4

    invoke-virtual {p4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v3

    move-object v1, p1

    move-object v2, v0

    move-wide v8, p2

    invoke-direct/range {v1 .. v10}, Lcom/bytedancehttpdns/httpdns/DnsRecord;-><init>(Ljava/lang/String;JLjava/util/List;Ljava/util/List;IJLjava/lang/String;)V

    iget-object p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p2, v0, p1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsCache(Ljava/lang/String;Lcom/bytedancehttpdns/httpdns/DnsRecord;)V

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsResolvingFuture(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_6
    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 7

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHosts:Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mCallbackHostList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDomain()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsUtil;->isValidHost(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->getHttpDnsDomainFailedCnt()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v3, 0x2

    if-ge v1, v3, :cond_1

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v3

    invoke-direct {p0, v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->doHttpDnsRequest(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;

    move-result-object v0

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponse()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->addHttpDnsDomainFailedCnt()V

    goto :goto_1

    :cond_1
    const-wide/16 v5, 0x0

    move-object v0, v2

    :cond_2
    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponse()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponse()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v5, v6}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->parseHttpDnsResponse(Ljava/lang/String;J)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->resetHttpDnsDomainFailedCnt()V

    goto :goto_3

    :cond_3
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHardCodeIps()Ljava/util/concurrent/ConcurrentSkipListSet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v3

    invoke-direct {p0, v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->doHttpDnsRequest(Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;

    move-result-object v0

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getCurrentTimeStamps()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponse()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponseCode()I

    move-result v3

    if-gtz v3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponse()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v5, v6}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->parseHttpDnsResponse(Ljava/lang/String;J)V

    :cond_5
    :goto_3
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v4, v3}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsResolvingFuture(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v4, v3}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->removeHttpDnsCache(Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponseCode()I

    move-result v1

    if-lez v1, :cond_7

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getResponseCode()I

    move-result v0

    goto :goto_5

    :cond_7
    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getNetErrorCode()I

    move-result v0

    goto :goto_5

    :cond_8
    const/4 v0, -0x1

    :goto_5
    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mCallbackHostList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHostResolveManager:Lcom/bytedancehttpdns/httpdns/HostResolveManager;

    invoke-virtual {v4, v3, v0}, Lcom/bytedancehttpdns/httpdns/HostResolveManager;->setHttpDnsResolveResult(Ljava/lang/String;I)V

    goto :goto_6

    :cond_9
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v0, Landroid/os/Message;->what:I

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mCallbackHostList:Ljava/util/List;

    check-cast v3, Ljava/util/ArrayList;

    const-string v4, "httpdns_completed_hosts"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveCall;->mHttpDnsHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-virtual {v1, v0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->sendMessage(Landroid/os/Message;)Z

    return-object v2
.end method
