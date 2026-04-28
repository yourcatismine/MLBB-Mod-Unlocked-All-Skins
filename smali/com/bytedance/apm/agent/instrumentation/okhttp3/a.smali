.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/a;
.super Ljava/lang/Object;
.source "InterceptorImpl.java"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "InterceptorImpl"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 6

    invoke-interface {p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v0

    const-string v1, "User-Agent"

    invoke-virtual {v0, v1}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "tt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-direct {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;-><init>()V

    invoke-static {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->recordRequest(Lokhttp3/Request;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    :try_start_0
    invoke-interface {p1, v0}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {p1, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->recordResponse(Lokhttp3/Response;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    invoke-virtual {v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->getReceivedBytes()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    const-string v0, "Transfer-Encoding"

    invoke-virtual {p1, v0}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p1, v0}, Lokhttp3/Response;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->addAssistData(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v0

    new-instance v2, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;

    invoke-direct {v2, p0, p1, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/a$a;-><init>(Lcom/bytedance/apm/agent/instrumentation/okhttp3/a;Lokhttp3/Response;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    invoke-virtual {v0, v2}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p1

    return-object p1

    :cond_1
    invoke-static {v1, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Lokhttp3/Response;)V

    return-object p1

    :catch_0
    move-exception p1

    invoke-static {v1, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->reportExceptionMonitor(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/Exception;)V

    throw p1
.end method
