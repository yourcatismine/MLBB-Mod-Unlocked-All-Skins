.class public Lcom/bytedance/apm/ttnet/a;
.super Ljava/lang/Object;
.source "TTNetSampleInterceptor.java"

# interfaces
.implements Lcom/bytedance/retrofit2/intercept/Interceptor;


# static fields
.field public static final X_TT_TRACE_LOG:Ljava/lang/String; = "x-tt-trace-log"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Lcom/bytedance/retrofit2/client/Request;Ljava/lang/String;)Lcom/bytedance/retrofit2/client/Request;
    .locals 3

    invoke-virtual {p1}, Lcom/bytedance/retrofit2/client/Request;->getHeaders()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Lcom/bytedance/retrofit2/client/Request;->newBuilder()Lcom/bytedance/retrofit2/client/Request$Builder;

    move-result-object p1

    new-instance v0, Lcom/bytedance/retrofit2/client/Header;

    const-string/jumbo v2, "x-tt-trace-log"

    invoke-direct {v0, v2, p2}, Lcom/bytedance/retrofit2/client/Header;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v1}, Lcom/bytedance/retrofit2/client/Request$Builder;->headers(Ljava/util/List;)Lcom/bytedance/retrofit2/client/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/retrofit2/client/Request$Builder;->build()Lcom/bytedance/retrofit2/client/Request;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public intercept(Lcom/bytedance/retrofit2/intercept/Interceptor$Chain;)Lcom/bytedance/retrofit2/SsResponse;
    .locals 3

    invoke-interface {p1}, Lcom/bytedance/retrofit2/intercept/Interceptor$Chain;->request()Lcom/bytedance/retrofit2/client/Request;

    move-result-object v0

    const-string/jumbo v1, "x-tt-trace-log"

    invoke-virtual {v0, v1}, Lcom/bytedance/retrofit2/client/Request;->headers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm/util/m;->isEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/data/pipeline/d;->isNetWorkV2()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/data/pipeline/d;->isEnableBaseApiAll()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/data/pipeline/d;->isEnableHookNetSample()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "01"

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/ttnet/a;->a(Lcom/bytedance/retrofit2/client/Request;Ljava/lang/String;)Lcom/bytedance/retrofit2/client/Request;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/retrofit2/intercept/Interceptor$Chain;->proceed(Lcom/bytedance/retrofit2/client/Request;)Lcom/bytedance/retrofit2/SsResponse;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/data/pipeline/d;->getReportSLA()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/data/pipeline/d;->isEnableHookNetSample()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "02"

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm/ttnet/a;->a(Lcom/bytedance/retrofit2/client/Request;Ljava/lang/String;)Lcom/bytedance/retrofit2/client/Request;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/retrofit2/intercept/Interceptor$Chain;->proceed(Lcom/bytedance/retrofit2/client/Request;)Lcom/bytedance/retrofit2/SsResponse;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-interface {p1, v0}, Lcom/bytedance/retrofit2/intercept/Interceptor$Chain;->proceed(Lcom/bytedance/retrofit2/client/Request;)Lcom/bytedance/retrofit2/SsResponse;

    move-result-object p1

    return-object p1
.end method
