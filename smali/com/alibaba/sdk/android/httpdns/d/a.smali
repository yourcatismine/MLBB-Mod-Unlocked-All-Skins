.class public Lcom/alibaba/sdk/android/httpdns/d/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/alibaba/sdk/android/httpdns/HttpDnsService;
.implements Lcom/alibaba/sdk/android/httpdns/SyncService;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanHostCache(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public clearSdnsGlobalParams()V
    .locals 0

    return-void
.end method

.method public enableIPv6(Z)V
    .locals 0

    return-void
.end method

.method public getAllByHostAsync(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 0

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public getByHost(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 0

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public getIPv6ByHostAsync(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getIPv6sByHostAsync(Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    return-object p1
.end method

.method public getIpByHostAsync(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 0

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;Lcom/alibaba/sdk/android/httpdns/RequestIpType;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/alibaba/sdk/android/httpdns/RequestIpType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;"
        }
    .end annotation

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;"
        }
    .end annotation

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    sget-object p1, Lcom/alibaba/sdk/android/httpdns/j/b;->a:Lcom/alibaba/sdk/android/httpdns/HTTPDNSResult;

    return-object p1
.end method

.method public getIpsByHostAsync(Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    const-string p1, "init error"

    invoke-static {p1}, Lcom/alibaba/sdk/android/httpdns/log/HttpDnsLog;->w(Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    return-object p1
.end method

.method public getSessionId()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public setAuthCurrentTime(J)V
    .locals 0

    return-void
.end method

.method public setCachedIPEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setCachedIPEnabled(ZZ)V
    .locals 0

    return-void
.end method

.method public setDegradationFilter(Lcom/alibaba/sdk/android/httpdns/DegradationFilter;)V
    .locals 0

    return-void
.end method

.method public setExpiredIPEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setHTTPSRequestEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setIPProbeList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setLogEnabled(Z)V
    .locals 0

    return-void
.end method

.method public setLogger(Lcom/alibaba/sdk/android/httpdns/ILogger;)V
    .locals 0

    return-void
.end method

.method public setPreResolveAfterNetworkChanged(Z)V
    .locals 0

    return-void
.end method

.method public setPreResolveHosts(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setPreResolveHosts(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/alibaba/sdk/android/httpdns/RequestIpType;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public setRegion(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public setSdnsGlobalParams(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public setTimeoutInterval(I)V
    .locals 0

    return-void
.end method
