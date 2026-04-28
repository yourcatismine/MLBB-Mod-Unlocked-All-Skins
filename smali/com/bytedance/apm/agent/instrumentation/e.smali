.class public Lcom/bytedance/apm/agent/instrumentation/e;
.super Ljava/lang/Object;
.source "OkHttp3Instrumentation.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Lokhttp3/OkHttpClient$Builder;)Lokhttp3/OkHttpClient;
    .locals 2

    invoke-virtual {p0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/interceptor/a;

    invoke-direct {v1}, Lcom/bytedance/apm/agent/instrumentation/interceptor/a;-><init>()V

    invoke-virtual {p0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;

    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->eventListenerFactory()Lokhttp3/EventListener$Factory;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;-><init>(Lokhttp3/EventListener$Factory;)V

    invoke-virtual {p0, v1}, Lokhttp3/OkHttpClient$Builder;->eventListenerFactory(Lokhttp3/EventListener$Factory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object p0

    return-object p0
.end method

.method public static init()Lokhttp3/OkHttpClient;
    .locals 3

    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/interceptor/a;

    invoke-direct {v1}, Lcom/bytedance/apm/agent/instrumentation/interceptor/a;-><init>()V

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/c;-><init>(Lokhttp3/EventListener$Factory;)V

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->eventListenerFactory(Lokhttp3/EventListener$Factory;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method
