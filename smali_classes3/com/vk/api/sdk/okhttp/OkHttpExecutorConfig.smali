.class public final Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;
.super Ljava/lang/Object;
.source "OkHttpExecutorConfig.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\'\u001a\u00020\u0006H\u0016R\u0011\u0010\u0005\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\t\u001a\u00020\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\u000e8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0011\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0015\u001a\u00020\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0008R\u0011\u0010\u0017\u001a\u00020\u00188F\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u001b\u001a\u00020\u001c8F\u00a2\u0006\u0006\u001a\u0004\u0008\u001d\u0010\u001eR\u0011\u0010\u001f\u001a\u00020 8F\u00a2\u0006\u0006\u001a\u0004\u0008!\u0010\"R\u0011\u0010#\u001a\u00020\u00128F\u00a2\u0006\u0006\u001a\u0004\u0008$\u0010\u0014R\u0013\u0010%\u001a\u0004\u0018\u00010\u00068F\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010\u0008\u00a8\u0006("
    }
    d2 = {
        "Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;",
        "",
        "apiConfig",
        "Lcom/vk/api/sdk/VKApiConfig;",
        "(Lcom/vk/api/sdk/VKApiConfig;)V",
        "accessToken",
        "",
        "getAccessToken",
        "()Ljava/lang/String;",
        "appId",
        "",
        "getAppId",
        "()I",
        "context",
        "Landroid/content/Context;",
        "getContext",
        "()Landroid/content/Context;",
        "defaultTimeoutMs",
        "",
        "getDefaultTimeoutMs",
        "()J",
        "host",
        "getHost",
        "logFilterCredentials",
        "",
        "getLogFilterCredentials",
        "()Z",
        "logger",
        "Lcom/vk/api/sdk/utils/log/Logger;",
        "getLogger",
        "()Lcom/vk/api/sdk/utils/log/Logger;",
        "okHttpProvider",
        "Lcom/vk/api/sdk/VKOkHttpProvider;",
        "getOkHttpProvider",
        "()Lcom/vk/api/sdk/VKOkHttpProvider;",
        "postRequestsTimeout",
        "getPostRequestsTimeout",
        "secret",
        "getSecret",
        "toString",
        "libapi-sdk-core_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private final apiConfig:Lcom/vk/api/sdk/VKApiConfig;


# direct methods
.method public constructor <init>(Lcom/vk/api/sdk/VKApiConfig;)V
    .locals 1

    const-string v0, "apiConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    sget-object p1, Lcom/vk/api/sdk/internal/Validation;->INSTANCE:Lcom/vk/api/sdk/internal/Validation;

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/vk/api/sdk/internal/Validation;->assertContextValid(Landroid/content/Context;)V

    sget-object p1, Lcom/vk/api/sdk/internal/Validation;->INSTANCE:Lcom/vk/api/sdk/internal/Validation;

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/vk/api/sdk/internal/Validation;->assertHttpHostValid(Ljava/lang/String;)V

    sget-object p1, Lcom/vk/api/sdk/internal/Validation;->INSTANCE:Lcom/vk/api/sdk/internal/Validation;

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/vk/api/sdk/internal/Validation;->assertAccessTokenValid(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getAccessToken()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getAccessToken()Lkotlin/Lazy;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final getAppId()I
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getAppId()I

    move-result v0

    return v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public final getDefaultTimeoutMs()J
    .locals 2

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getDefaultTimeoutMs()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getHost()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getHttpApiHost()Lkotlin/Lazy;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final getLogFilterCredentials()Z
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getLogFilterCredentials()Z

    move-result v0

    return v0
.end method

.method public final getLogger()Lcom/vk/api/sdk/utils/log/Logger;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getLogger()Lcom/vk/api/sdk/utils/log/Logger;

    move-result-object v0

    return-object v0
.end method

.method public final getOkHttpProvider()Lcom/vk/api/sdk/VKOkHttpProvider;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getOkHttpProvider()Lcom/vk/api/sdk/VKOkHttpProvider;

    move-result-object v0

    return-object v0
.end method

.method public final getPostRequestsTimeout()J
    .locals 2

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getPostRequestsTimeout()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getSecret()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->apiConfig:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {v0}, Lcom/vk/api/sdk/VKApiConfig;->getSecret()Lkotlin/Lazy;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OkHttpExecutorConfig(host=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', accessToken=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', secret=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getSecret()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', logFilterCredentials="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/vk/api/sdk/okhttp/OkHttpExecutorConfig;->getLogFilterCredentials()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
