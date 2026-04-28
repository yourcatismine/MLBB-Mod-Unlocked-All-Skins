.class public Lcom/bytedance/apm/agent/instrumentation/interceptor/a;
.super Ljava/lang/Object;
.source "AddHeaderInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# static fields
.field public static final X_TT_TRACE_LOG:Ljava/lang/String; = "x-tt-trace-log"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 4

    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v1

    const-string/jumbo v2, "x-tt-trace-log"

    invoke-virtual {v0, v2}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/d;->isNetWorkV2()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableBaseApiAll()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableHookNetSample()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "01"

    invoke-virtual {v1, v2, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/d;->getReportSLA()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/d;->getInstance()Lcom/bytedance/apm/data/pipeline/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/data/pipeline/d;->isEnableHookNetSample()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "02"

    invoke-virtual {v1, v2, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_1
    :goto_0
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1
.end method
