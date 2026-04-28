.class public Lcom/bytedance/apm/agent/instrumentation/h;
.super Ljava/lang/Object;
.source "TransactionStateUtil.java"


# static fields
.field private static final a:Lcom/bytedance/apm/agent/logging/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/agent/logging/b;->getAgentLog()Lcom/bytedance/apm/agent/logging/a;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/agent/instrumentation/h;->a:Lcom/bytedance/apm/agent/logging/a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static inspectAndInstrument(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/net/HttpURLConnection;)V
    .locals 2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setUrl(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setStartTime(J)V

    const-string p1, ""

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setCarrier(Ljava/lang/String;)V

    return-void
.end method

.method public static inspectAndInstrumentResponse(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/net/HttpURLConnection;)V
    .locals 2

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    if-ltz v0, :cond_0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesReceived(J)V

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setStatusCode(I)V

    return-void
.end method

.method public static setErrorCodeFromException(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/Exception;)V
    .locals 1

    instance-of v0, p1, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_0

    const/16 p1, -0xa

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setErrorCode(I)V

    goto :goto_1

    :cond_0
    instance-of v0, p1, Ljava/net/SocketTimeoutException;

    if-nez v0, :cond_5

    instance-of v0, p1, Lorg/apache/http/conn/ConnectTimeoutException;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    instance-of v0, p1, Ljava/net/ConnectException;

    if-eqz v0, :cond_2

    const/16 p1, -0xc

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setErrorCode(I)V

    goto :goto_1

    :cond_2
    instance-of v0, p1, Ljava/net/MalformedURLException;

    if-eqz v0, :cond_3

    const/16 p1, -0xd

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setErrorCode(I)V

    goto :goto_1

    :cond_3
    instance-of p1, p1, Ljavax/net/ssl/SSLException;

    if-eqz p1, :cond_4

    const/16 p1, -0xe

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setErrorCode(I)V

    goto :goto_1

    :cond_4
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setErrorCode(I)V

    goto :goto_1

    :cond_5
    :goto_0
    const/16 p1, -0xb

    invoke-virtual {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setErrorCode(I)V

    :goto_1
    return-void
.end method
