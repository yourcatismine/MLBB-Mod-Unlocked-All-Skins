.class public Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;
.super Ljava/lang/Object;
.source "MonitorRecorder.java"


# static fields
.field private static final a:Ljava/lang/String; = "MonitorRecorder"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static recordRequest(Lokhttp3/Request;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V
    .locals 2

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "NetworkLib"

    const-string v1, "OkHttp3"

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->addAssistData(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setUrl(Ljava/lang/String;)V

    invoke-virtual {p0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setMethod(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setStartTime(J)V

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setCarrier(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setWanType(Ljava/lang/String;)V

    invoke-virtual {p0}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    instance-of v0, p0, Lokhttp3/FormBody;

    if-eqz v0, :cond_2

    check-cast p0, Lokhttp3/FormBody;

    invoke-virtual {p0}, Lokhttp3/FormBody;->contentLength()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesSent(J)V

    goto :goto_1

    :cond_2
    instance-of v0, p0, Lokhttp3/MultipartBody;

    if-eqz v0, :cond_3

    :try_start_0
    invoke-virtual {p0}, Lokhttp3/RequestBody;->contentLength()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesSent(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p1, "TransactionData:"

    const-string v0, "can not get MultipartBody content length"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_1
    return-void
.end method

.method public static recordResponse(Lokhttp3/Response;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setStatusCode(I)V

    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesReceived(J)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static reportExceptionMonitor(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public static reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/String;)V
    .locals 13

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->end()Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/bytedance/apm/logging/b;->TAG_NET:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "auto plugin, reportMonitorData: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "sent_bytes"

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->getBytesSent()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "received_bytes"

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->getBytesReceived()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v3, "response"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "request_log"

    invoke-virtual {v12, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "net_consume_type"

    invoke-virtual {v12, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->getTotalTime()J

    move-result-wide v4

    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->getStartTime()J

    move-result-wide v1

    const-wide/16 v6, 0x0

    cmp-long p1, v1, v6

    if-nez p1, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->getRequestStart()J

    move-result-wide p0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->getStartTime()J

    move-result-wide p0

    :goto_0
    move-wide v6, p0

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->getUrl()Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    const-string v10, ""

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->getStatusCode()I

    move-result v11

    invoke-static/range {v4 .. v12}, Lcom/bytedance/apm/agent/monitor/a;->monitorSLA(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public static reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Lokhttp3/Response;)V
    .locals 0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "okhttp"

    invoke-static {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
