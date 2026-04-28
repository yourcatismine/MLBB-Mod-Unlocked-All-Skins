.class public final Lcom/bytedance/ttgame/perfsight/ConfigGetImpl;
.super Ljava/lang/Object;
.source "ConfigGetImpl.kt"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0002J\n\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/ConfigGetImpl;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;",
        "()V",
        "getBaseUrl",
        "",
        "request",
        "Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;",
        "perfsight_config_overseas_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getBaseUrl()Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/bytedance/ttgame/perfsight/PerfSight;->Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSight;->getConfig()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getServerRegion()Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_2

    const-string v0, "https://gsdk-sg.bytegsdk.com/"

    goto :goto_3

    :cond_2
    :goto_1
    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_4

    const-string v0, "https://gsdk-va.bytegsdk.com/"

    goto :goto_3

    :cond_4
    :goto_2
    const-string v0, ""

    :goto_3
    return-object v0
.end method


# virtual methods
.method public request()Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;
    .locals 9

    const-string v0, "ConfigGetImpl"

    new-instance v1, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v1}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x64

    invoke-virtual {v1, v3, v4, v2}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    const-wide/16 v3, 0x3c

    invoke-virtual {v1, v3, v4, v2}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    invoke-virtual {v1, v3, v4, v2}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v1

    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/ConfigGetImpl;->getBaseUrl()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_0
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_0

    const/4 v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    if-eqz v7, :cond_2

    sget-object v7, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "service/settings/v3/"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Lokhttp3/HttpUrl$Companion;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "aid"

    :try_start_1
    sget-object v8, Lcom/bytedance/ttgame/perfsight/PerfSight;->Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    invoke-virtual {v8}, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bytedance/ttgame/perfsight/PerfSight;->getAppId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v7, "device_id"

    :try_start_2
    sget-object v8, Lcom/bytedance/ttgame/perfsight/PerfSight;->Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    invoke-virtual {v8}, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bytedance/ttgame/perfsight/PerfSight;->getDeviceId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    invoke-virtual {v3}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v3

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object v2

    const-string v3, "Content-Type"

    const-string v7, "application/json"

    invoke-virtual {v2, v3, v7}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v6

    :goto_1
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    const-class v3, Lcom/bytedance/ttgame/perfsight/SettingsResponseData;

    invoke-virtual {v2, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/ttgame/perfsight/SettingsResponseData;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/SettingsResponseData;->isSuccess()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/SettingsResponseData;->getData()Lcom/bytedance/ttgame/perfsight/Data;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/Data;->getSettings()Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_3

    const-string v2, "perfsight_config"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3

    new-instance v2, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;-><init>(Ljava/lang/String;)V

    move-object v6, v2

    goto :goto_2

    :cond_2
    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v2, "base url empty"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v0, v3, v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "fail to request "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-object v6
.end method
