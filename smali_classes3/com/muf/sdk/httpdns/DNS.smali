.class public Lcom/muf/sdk/httpdns/DNS;
.super Ljava/lang/Object;
.source "DNS.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DNS"

.field private static _cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

.field private static httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

.field private static sandbox:Z

.field private static ttlMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/muf/sdk/httpdns/DNS;->ttlMap:Ljava/util/Map;

    const/4 v0, 0x0

    sput-object v0, Lcom/muf/sdk/httpdns/DNS;->_cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ChangeCacheTtl(Ljava/lang/String;I)V
    .locals 5

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz v0, :cond_1

    const-string v0, "DNS"

    const-string v1, "ChangeCacheTtl, host:%s, ttl:%d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->ttlMap:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/muf/sdk/httpdns/DNS;->ttlMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static GetIpByHostAsync(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "DNS"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    sget-boolean p0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p0, :cond_0

    const-string p0, "GetIpByHostAsync, host is null or empty"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v2

    :cond_1
    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    if-nez v0, :cond_3

    sget-boolean p0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p0, :cond_2

    const-string p0, "GetIpByHostAsync, httpDns is null"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v2

    :cond_3
    :try_start_0
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_4

    sget-object p1, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {p1, p0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->getIpByHostAsync(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_5

    sget-object p1, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {p1, p0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->getIPv6ByHostAsync(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_5
    sget-object p1, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {p1, p0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->getIpByHostAsync(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "GetIpByHostAsync, Exception: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_0
    return-object v2
.end method

.method public static GetIpsByHostAsync(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "DNS"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    sget-boolean p0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p0, :cond_0

    const-string p0, "GetIpsByHostAsync, host is null or empty"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-object v2

    :cond_1
    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    if-nez v0, :cond_3

    sget-boolean p0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p0, :cond_2

    const-string p0, "GetIpsByHostAsync, httpDns is null"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-object v2

    :cond_3
    :try_start_0
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_4

    sget-object p1, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {p1, p0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->getIpsByHostAsync(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_5

    sget-object p1, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {p1, p0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->getIPv6sByHostAsync(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "GetIpsByHostAsync, Exception: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    move-object p0, v2

    :goto_0
    if-nez p0, :cond_6

    return-object v2

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    :goto_1
    array-length v1, p0

    if-lt v0, v1, :cond_7

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    if-eqz v0, :cond_8

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    aget-object v1, p0, v0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public static Init(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 16

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "DNS"

    if-eqz v0, :cond_0

    const-string v0, "parameters is null or empty"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v2, p1

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v2, "sandbox"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    const-string v2, "region"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "enableHttps"

    const/4 v5, 0x1

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    const-string/jumbo v6, "timeoutMS"

    const/16 v7, 0x2710

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "enableCacheIp"

    invoke-virtual {v0, v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v5, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    const-string v8, "ipProbeItems"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, ","

    if-nez v9, :cond_4

    :try_start_1
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v12, v8

    const/4 v13, 0x0

    :goto_2
    if-lt v13, v12, :cond_3

    goto :goto_3

    :cond_3
    aget-object v14, v8, v13

    const-string v15, ":"

    invoke-virtual {v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;

    aget-object v11, v14, v3

    aget-object v14, v14, v5

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    invoke-direct {v15, v11, v14}, Lcom/alibaba/sdk/android/httpdns/probe/IPProbeItem;-><init>(Ljava/lang/String;I)V

    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_4
    const/4 v9, 0x0

    :goto_3
    const-string v8, "hostListWithFixedIp"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_5

    invoke-virtual {v8, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    goto :goto_4

    :cond_5
    const/4 v11, 0x0

    :goto_4
    const-string v8, "accountID"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v10, "secretKey"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "enableExpiredIp"

    invoke-virtual {v0, v12, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v5, :cond_6

    const/4 v3, 0x1

    :cond_6
    new-instance v0, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    invoke-direct {v0}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;-><init>()V

    invoke-virtual {v0, v2}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->setRegion(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->setEnableHttps(Z)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->setTimeout(I)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->setEnableCacheIp(Z)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->setEnableExpiredIp(Z)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    move-result-object v0

    if-eqz v9, :cond_7

    invoke-virtual {v0, v9}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->setIpProbeItems(Ljava/util/List;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    :cond_7
    invoke-static {}, Lcom/muf/sdk/httpdns/DNS;->getCacheTtlChanger()Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->configCacheTtlChanger(Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    if-eqz v11, :cond_8

    invoke-virtual {v0, v11}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->configHostWithFixedIp(Ljava/util/List;)Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;

    :cond_8
    invoke-virtual {v0, v8}, Lcom/alibaba/sdk/android/httpdns/InitConfig$Builder;->buildFor(Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/InitConfig;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v8, v10}, Lcom/alibaba/sdk/android/httpdns/HttpDns;->getService(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    move-result-object v0

    sput-object v0, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {v0, v4}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->setHTTPSRequestEnabled(Z)V

    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    sget-boolean v2, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    invoke-interface {v0, v2}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->setLogEnabled(Z)V

    sget-boolean v0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz v0, :cond_9

    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    new-instance v2, Lcom/muf/sdk/httpdns/DNS$1;

    invoke-direct {v2}, Lcom/muf/sdk/httpdns/DNS$1;-><init>()V

    invoke-interface {v0, v2}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->setLogger(Lcom/alibaba/sdk/android/httpdns/ILogger;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    sget-boolean v2, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz v2, :cond_9

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Init, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_5
    return-void
.end method

.method public static SetPreResolveHosts(Ljava/lang/String;I)V
    .locals 5

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "DNS"

    if-eqz v0, :cond_1

    sget-boolean p0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p0, :cond_0

    const-string p0, "SetPreResolveHosts, hostNames is null or empty"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    :try_start_0
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_2

    invoke-static {p1}, Lcom/muf/sdk/httpdns/DNS;->getIpType(I)Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    move-result-object p0

    sget-object p1, Lcom/muf/sdk/httpdns/DNS;->httpDns:Lcom/alibaba/sdk/android/httpdns/HttpDnsService;

    invoke-interface {p1, v0, p0}, Lcom/alibaba/sdk/android/httpdns/HttpDnsService;->setPreResolveHosts(Ljava/util/ArrayList;Lcom/alibaba/sdk/android/httpdns/RequestIpType;)V

    goto :goto_1

    :cond_2
    aget-object v4, p0, v3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "SetPreResolveHosts, Exception: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic access$0()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/httpdns/DNS;->sandbox:Z

    return v0
.end method

.method static synthetic access$1()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->ttlMap:Ljava/util/Map;

    return-object v0
.end method

.method private static getCacheTtlChanger()Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;
    .locals 1

    sget-object v0, Lcom/muf/sdk/httpdns/DNS;->_cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Lcom/muf/sdk/httpdns/DNS$2;

    invoke-direct {v0}, Lcom/muf/sdk/httpdns/DNS$2;-><init>()V

    sput-object v0, Lcom/muf/sdk/httpdns/DNS;->_cacheTtlChanger:Lcom/alibaba/sdk/android/httpdns/CacheTtlChanger;

    return-object v0
.end method

.method private static getIpType(I)Lcom/alibaba/sdk/android/httpdns/RequestIpType;
    .locals 1

    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p0, v0, :cond_0

    sget-object p0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v4:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p0, v0, :cond_1

    sget-object p0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->v6:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    invoke-virtual {v0}, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->ordinal()I

    move-result v0

    if-ne p0, v0, :cond_2

    sget-object p0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->both:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/alibaba/sdk/android/httpdns/RequestIpType;->auto:Lcom/alibaba/sdk/android/httpdns/RequestIpType;

    :goto_0
    return-object p0
.end method
