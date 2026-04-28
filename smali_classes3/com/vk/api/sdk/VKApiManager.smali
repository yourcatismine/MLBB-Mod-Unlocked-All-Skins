.class public Lcom/vk/api/sdk/VKApiManager;
.super Ljava/lang/Object;
.source "VKApiManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVKApiManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VKApiManager.kt\ncom/vk/api/sdk/VKApiManager\n*L\n1#1,107:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0016\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J.\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018\"\u0004\u0008\u0000\u0010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0010\u0008\u0002\u0010\u001c\u001a\n\u0012\u0004\u0012\u0002H\u0019\u0018\u00010\u001dH\u0014J*\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u001f\"\u0004\u0008\u0000\u0010\u00192\u0006\u0010 \u001a\u00020!2\u000c\u0010\"\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018H\u0002J9\u0010#\u001a\u0002H\u0019\"\u0004\u0008\u0000\u0010\u00192\u0006\u0010\u001a\u001a\u00020$2\n\u0008\u0002\u0010%\u001a\u0004\u0018\u00010&2\u0010\u0008\u0002\u0010\u001c\u001a\n\u0012\u0004\u0012\u0002H\u0019\u0018\u00010\u001dH\u0007\u00a2\u0006\u0002\u0010\'J\u000e\u0010#\u001a\u00020(2\u0006\u0010\u001a\u001a\u00020\u001bJ+\u0010#\u001a\u0002H\u0019\"\u0004\u0008\u0000\u0010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0010\u0008\u0002\u0010\u001c\u001a\n\u0012\u0004\u0012\u0002H\u0019\u0018\u00010\u001d\u00a2\u0006\u0002\u0010)J!\u0010*\u001a\u0002H\u0019\"\u0004\u0008\u0000\u0010\u00192\u000c\u0010+\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018H\u0014\u00a2\u0006\u0002\u0010,J\u0018\u0010-\u001a\u00020(2\u0006\u0010.\u001a\u00020/2\u0008\u00100\u001a\u0004\u0018\u00010/J*\u00101\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018\"\u0004\u0008\u0000\u0010\u00192\u0006\u0010\u001a\u001a\u00020$2\u000c\u0010\"\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018H\u0014J*\u00101\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018\"\u0004\u0008\u0000\u0010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u000c\u0010\"\u001a\u0008\u0012\u0004\u0012\u0002H\u00190\u0018H\u0014R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001b\u0010\u0007\u001a\u00020\u00088VX\u0096\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u0016\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\u00a8\u00062"
    }
    d2 = {
        "Lcom/vk/api/sdk/VKApiManager;",
        "",
        "config",
        "Lcom/vk/api/sdk/VKApiConfig;",
        "(Lcom/vk/api/sdk/VKApiConfig;)V",
        "getConfig",
        "()Lcom/vk/api/sdk/VKApiConfig;",
        "executor",
        "Lcom/vk/api/sdk/okhttp/OkHttpExecutor;",
        "getExecutor",
        "()Lcom/vk/api/sdk/okhttp/OkHttpExecutor;",
        "executor$delegate",
        "Lkotlin/Lazy;",
        "illegalCredentialsListener",
        "Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;",
        "getIllegalCredentialsListener",
        "()Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;",
        "setIllegalCredentialsListener",
        "(Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;)V",
        "validationHandler",
        "Lcom/vk/api/sdk/VKApiValidationHandler;",
        "getValidationHandler$libapi_sdk_core_release",
        "()Lcom/vk/api/sdk/VKApiValidationHandler;",
        "createMethodChainCall",
        "Lcom/vk/api/sdk/chain/ChainCall;",
        "T",
        "call",
        "Lcom/vk/api/sdk/VKMethodCall;",
        "parser",
        "Lcom/vk/api/sdk/VKApiResponseParser;",
        "createValidationHandlerChainCall",
        "Lcom/vk/api/sdk/chain/ValidationHandlerChainCall;",
        "retryCount",
        "",
        "chainCall",
        "execute",
        "Lcom/vk/api/sdk/VKHttpPostCall;",
        "progress",
        "Lcom/vk/api/sdk/VKApiProgressListener;",
        "(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;",
        "",
        "(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;",
        "executeWithExceptionAdjust",
        "cc",
        "(Lcom/vk/api/sdk/chain/ChainCall;)Ljava/lang/Object;",
        "setCredentials",
        "accessToken",
        "",
        "secret",
        "wrapCall",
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
.field private final config:Lcom/vk/api/sdk/VKApiConfig;

.field private final executor$delegate:Lkotlin/Lazy;

.field private volatile illegalCredentialsListener:Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;

.field private final validationHandler:Lcom/vk/api/sdk/VKApiValidationHandler;


# direct methods
.method public constructor <init>(Lcom/vk/api/sdk/VKApiConfig;)V
    .locals 1

    const-string v0, "config"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vk/api/sdk/VKApiManager;->config:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKApiConfig;->getValidationHandler()Lcom/vk/api/sdk/VKApiValidationHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/vk/api/sdk/VKApiManager;->validationHandler:Lcom/vk/api/sdk/VKApiValidationHandler;

    new-instance p1, Lcom/vk/api/sdk/VKApiManager$executor$2;

    invoke-direct {p1, p0}, Lcom/vk/api/sdk/VKApiManager$executor$2;-><init>(Lcom/vk/api/sdk/VKApiManager;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/vk/api/sdk/VKApiManager;->executor$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static synthetic createMethodChainCall$default(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;ILjava/lang/Object;)Lcom/vk/api/sdk/chain/ChainCall;
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    move-object p3, p2

    check-cast p3, Lcom/vk/api/sdk/VKApiResponseParser;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/vk/api/sdk/VKApiManager;->createMethodChainCall(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Lcom/vk/api/sdk/chain/ChainCall;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: createMethodChainCall"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final createValidationHandlerChainCall(ILcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ValidationHandlerChainCall;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "+TT;>;)",
            "Lcom/vk/api/sdk/chain/ValidationHandlerChainCall<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/vk/api/sdk/chain/ValidationHandlerChainCall;

    invoke-direct {v0, p0, p1, p2}, Lcom/vk/api/sdk/chain/ValidationHandlerChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;ILcom/vk/api/sdk/chain/ChainCall;)V

    return-object v0
.end method

.method public static synthetic execute$default(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    if-nez p5, :cond_2

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    check-cast p2, Lcom/vk/api/sdk/VKApiProgressListener;

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    check-cast p3, Lcom/vk/api/sdk/VKApiResponseParser;

    move-object p3, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: execute"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic execute$default(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    move-object p3, p2

    check-cast p3, Lcom/vk/api/sdk/VKApiResponseParser;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: execute"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method protected createMethodChainCall(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Lcom/vk/api/sdk/chain/ChainCall;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKMethodCall;",
            "Lcom/vk/api/sdk/VKApiResponseParser<",
            "TT;>;)",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/vk/api/sdk/chain/MethodChainCall;

    invoke-virtual {p0}, Lcom/vk/api/sdk/VKApiManager;->getExecutor()Lcom/vk/api/sdk/okhttp/OkHttpExecutor;

    move-result-object v3

    new-instance v1, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    invoke-direct {v1}, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;-><init>()V

    invoke-virtual {v1, p1}, Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;->from(Lcom/vk/api/sdk/VKMethodCall;)Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;

    move-result-object v4

    iget-object p1, p0, Lcom/vk/api/sdk/VKApiManager;->config:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKApiConfig;->getDeviceId()Lkotlin/Lazy;

    move-result-object p1

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    iget-object p1, p0, Lcom/vk/api/sdk/VKApiManager;->config:Lcom/vk/api/sdk/VKApiConfig;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKApiConfig;->getLang()Ljava/lang/String;

    move-result-object v6

    move-object v1, v0

    move-object v2, p0

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/vk/api/sdk/chain/MethodChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/okhttp/OkHttpExecutor;Lcom/vk/api/sdk/okhttp/OkHttpMethodCall$Builder;Ljava/lang/String;Ljava/lang/String;Lcom/vk/api/sdk/VKApiResponseParser;)V

    check-cast v0, Lcom/vk/api/sdk/chain/ChainCall;

    return-object v0
.end method

.method public final execute(Lcom/vk/api/sdk/VKHttpPostCall;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKHttpPostCall;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/vk/api/sdk/VKApiManager;->execute$default(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final execute(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKHttpPostCall;",
            "Lcom/vk/api/sdk/VKApiProgressListener;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/vk/api/sdk/VKApiManager;->execute$default(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final execute(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKHttpPostCall;",
            "Lcom/vk/api/sdk/VKApiProgressListener;",
            "Lcom/vk/api/sdk/VKApiResponseParser<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/vk/api/sdk/chain/HttpPostChainCall;

    invoke-virtual {p0}, Lcom/vk/api/sdk/VKApiManager;->getExecutor()Lcom/vk/api/sdk/okhttp/OkHttpExecutor;

    move-result-object v3

    move-object v1, v0

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/vk/api/sdk/chain/HttpPostChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/okhttp/OkHttpExecutor;Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/VKApiProgressListener;Lcom/vk/api/sdk/VKApiResponseParser;)V

    check-cast v0, Lcom/vk/api/sdk/chain/ChainCall;

    invoke-virtual {p0, p1, v0}, Lcom/vk/api/sdk/VKApiManager;->wrapCall(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ChainCall;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/vk/api/sdk/VKApiManager;->executeWithExceptionAdjust(Lcom/vk/api/sdk/chain/ChainCall;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKMethodCall;",
            "Lcom/vk/api/sdk/VKApiResponseParser<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/vk/api/sdk/VKApiManager;->createMethodChainCall(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Lcom/vk/api/sdk/chain/ChainCall;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/vk/api/sdk/VKApiManager;->wrapCall(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ChainCall;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/vk/api/sdk/VKApiManager;->executeWithExceptionAdjust(Lcom/vk/api/sdk/chain/ChainCall;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final execute(Lcom/vk/api/sdk/VKMethodCall;)V
    .locals 1

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/vk/api/sdk/VKApiManager$execute$1;->INSTANCE:Lcom/vk/api/sdk/VKApiManager$execute$1;

    check-cast v0, Lcom/vk/api/sdk/VKApiResponseParser;

    invoke-virtual {p0, p1, v0}, Lcom/vk/api/sdk/VKApiManager;->execute(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/VKApiResponseParser;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "execute(call, VKApiResponseParser { Unit })"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method protected executeWithExceptionAdjust(Lcom/vk/api/sdk/chain/ChainCall;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "+TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;,
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    const-string v0, "cc"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/vk/api/sdk/chain/ChainArgs;

    invoke-direct {v0}, Lcom/vk/api/sdk/chain/ChainArgs;-><init>()V

    invoke-virtual {p1, v0}, Lcom/vk/api/sdk/chain/ChainCall;->call(Lcom/vk/api/sdk/chain/ChainArgs;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    return-object p1
.end method

.method public final getConfig()Lcom/vk/api/sdk/VKApiConfig;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/VKApiManager;->config:Lcom/vk/api/sdk/VKApiConfig;

    return-object v0
.end method

.method public getExecutor()Lcom/vk/api/sdk/okhttp/OkHttpExecutor;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/VKApiManager;->executor$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/vk/api/sdk/okhttp/OkHttpExecutor;

    return-object v0
.end method

.method public final getIllegalCredentialsListener()Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/VKApiManager;->illegalCredentialsListener:Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;

    return-object v0
.end method

.method public final getValidationHandler$libapi_sdk_core_release()Lcom/vk/api/sdk/VKApiValidationHandler;
    .locals 1

    iget-object v0, p0, Lcom/vk/api/sdk/VKApiManager;->validationHandler:Lcom/vk/api/sdk/VKApiValidationHandler;

    return-object v0
.end method

.method public final setCredentials(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "accessToken"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/vk/api/sdk/VKApiManager;->getExecutor()Lcom/vk/api/sdk/okhttp/OkHttpExecutor;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/vk/api/sdk/okhttp/OkHttpExecutor;->setCredentials(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setIllegalCredentialsListener(Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;)V
    .locals 0

    iput-object p1, p0, Lcom/vk/api/sdk/VKApiManager;->illegalCredentialsListener:Lcom/vk/api/sdk/VKApiIllegalCredentialsListener;

    return-void
.end method

.method protected wrapCall(Lcom/vk/api/sdk/VKHttpPostCall;Lcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ChainCall;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKHttpPostCall;",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "+TT;>;)",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "chainCall"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall;->getRetryCount()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/vk/api/sdk/VKApiManager;->createValidationHandlerChainCall(ILcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ValidationHandlerChainCall;

    move-result-object p2

    check-cast p2, Lcom/vk/api/sdk/chain/ChainCall;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall;->getRetryCount()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Lcom/vk/api/sdk/chain/InternalErrorRetryChainCall;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKHttpPostCall;->getRetryCount()I

    move-result p1

    invoke-direct {v0, p0, p1, p2}, Lcom/vk/api/sdk/chain/InternalErrorRetryChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;ILcom/vk/api/sdk/chain/ChainCall;)V

    move-object p2, v0

    check-cast p2, Lcom/vk/api/sdk/chain/ChainCall;

    :cond_0
    return-object p2
.end method

.method protected wrapCall(Lcom/vk/api/sdk/VKMethodCall;Lcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ChainCall;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/vk/api/sdk/VKMethodCall;",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "+TT;>;)",
            "Lcom/vk/api/sdk/chain/ChainCall<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "call"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "chainCall"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getSkipValidation()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getRetryCount()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/vk/api/sdk/VKApiManager;->createValidationHandlerChainCall(ILcom/vk/api/sdk/chain/ChainCall;)Lcom/vk/api/sdk/chain/ValidationHandlerChainCall;

    move-result-object p2

    check-cast p2, Lcom/vk/api/sdk/chain/ChainCall;

    :goto_0
    new-instance v0, Lcom/vk/api/sdk/chain/InvalidCredentialsObserverChainCall;

    invoke-direct {v0, p0, p2}, Lcom/vk/api/sdk/chain/InvalidCredentialsObserverChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;Lcom/vk/api/sdk/chain/ChainCall;)V

    check-cast v0, Lcom/vk/api/sdk/chain/ChainCall;

    new-instance p2, Lcom/vk/api/sdk/chain/TooManyRequestRetryChainCall;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getRetryCount()I

    move-result v1

    invoke-direct {p2, p0, v1, v0}, Lcom/vk/api/sdk/chain/TooManyRequestRetryChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;ILcom/vk/api/sdk/chain/ChainCall;)V

    check-cast p2, Lcom/vk/api/sdk/chain/ChainCall;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getRetryCount()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Lcom/vk/api/sdk/chain/InternalErrorRetryChainCall;

    invoke-virtual {p1}, Lcom/vk/api/sdk/VKMethodCall;->getRetryCount()I

    move-result p1

    invoke-direct {v0, p0, p1, p2}, Lcom/vk/api/sdk/chain/InternalErrorRetryChainCall;-><init>(Lcom/vk/api/sdk/VKApiManager;ILcom/vk/api/sdk/chain/ChainCall;)V

    move-object p2, v0

    check-cast p2, Lcom/vk/api/sdk/chain/ChainCall;

    :cond_1
    return-object p2
.end method
