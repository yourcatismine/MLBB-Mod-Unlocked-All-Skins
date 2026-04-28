.class public Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;
.super Ljava/lang/Object;
.source "HttpsURLConnClient.java"


# static fields
.field private static final KHTTPDNSKeyTimeStamp:Ljava/lang/String; = "X-HTTPDNS-Key-Timestamp"

.field private static final KHTTPDNSTmpKey:Ljava/lang/String; = "X-HTTPDNS-Tmp-Key"

.field private static final TAG:Ljava/lang/String; = "veHttpDns"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static convertConnectException(Ljava/io/IOException;I)I
    .locals 2

    if-nez p0, :cond_0

    return p1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;->convertConnectionExceptionInternal(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eq v0, p1, :cond_1

    return v0

    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    :cond_3
    invoke-static {p0, p1}, Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;->convertConnectionExceptionInternal(Ljava/lang/String;I)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move p1, v0

    :catchall_1
    move p0, p1

    :goto_0
    return p0
.end method

.method private static convertConnectionExceptionInternal(Ljava/lang/String;I)I
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    :cond_0
    const-string v0, "ECONNRESET"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "Connection reset"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "reset by peer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_3

    :cond_1
    const-string v0, "ECONNREFUSED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 p1, -0x66

    goto :goto_4

    :cond_2
    const-string v0, "CONNECTION_ABORTED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "connection abort"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const-string v0, "ENETDOWN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "Network is unreachable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    const-string v0, "EHOSTUNREACH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "ENETUNREACH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    :cond_5
    const-string v0, "EADDRNOTAVAIL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 p1, -0x6c

    goto :goto_4

    :cond_6
    const-string v0, "EADDRINUSE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/16 p1, -0x93

    goto :goto_4

    :cond_7
    :goto_0
    const/16 p1, -0x6d

    goto :goto_4

    :cond_8
    :goto_1
    const/16 p1, -0x6a

    goto :goto_4

    :cond_9
    :goto_2
    const/16 p1, -0x67

    goto :goto_4

    :cond_a
    :goto_3
    const/16 p1, -0x65

    :cond_b
    :goto_4
    return p1
.end method

.method public static convertExceptionToErrorCode(Ljava/io/IOException;)I
    .locals 2

    instance-of v0, p0, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_0

    const/16 p0, -0x94

    goto/16 :goto_0

    :cond_0
    instance-of v0, p0, Ljavax/net/ssl/SSLKeyException;

    if-eqz v0, :cond_1

    const/16 p0, -0x95

    goto/16 :goto_0

    :cond_1
    instance-of v0, p0, Ljavax/net/ssl/SSLProtocolException;

    if-eqz v0, :cond_2

    const/16 p0, -0x6b

    goto/16 :goto_0

    :cond_2
    instance-of v0, p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz v0, :cond_3

    const/16 p0, -0x99

    goto/16 :goto_0

    :cond_3
    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_4

    const/16 p0, -0x69

    goto/16 :goto_0

    :cond_4
    instance-of v0, p0, Ljava/net/ConnectException;

    if-eqz v0, :cond_5

    const/16 v0, -0x68

    invoke-static {p0, v0}, Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;->convertConnectException(Ljava/io/IOException;I)I

    move-result p0

    goto :goto_0

    :cond_5
    instance-of v0, p0, Ljava/net/PortUnreachableException;

    if-eqz v0, :cond_6

    const/16 p0, -0x6c

    goto :goto_0

    :cond_6
    instance-of v0, p0, Ljava/net/NoRouteToHostException;

    if-eqz v0, :cond_7

    const/16 p0, -0x6d

    goto :goto_0

    :cond_7
    instance-of v0, p0, Ljava/net/BindException;

    if-eqz v0, :cond_8

    const/16 p0, -0x93

    goto :goto_0

    :cond_8
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_9

    const/16 v0, -0xf

    invoke-static {p0, v0}, Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;->convertConnectException(Ljava/io/IOException;I)I

    move-result p0

    goto :goto_0

    :cond_9
    instance-of v0, p0, Ljava/net/MalformedURLException;

    if-eqz v0, :cond_a

    const/16 p0, -0x12c

    goto :goto_0

    :cond_a
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_b

    const/16 p0, -0x76

    goto :goto_0

    :cond_b
    instance-of v0, p0, Ljava/net/ProtocolException;

    if-eqz v0, :cond_c

    const/16 p0, -0x385

    goto :goto_0

    :cond_c
    instance-of v0, p0, Ljava/net/HttpRetryException;

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, -0xc4

    if-nez v0, :cond_d

    const-string v0, "Too many follow-up requests"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_d

    const/16 p0, -0x136

    goto :goto_0

    :cond_d
    const/16 p0, -0xc4

    goto :goto_0

    :cond_e
    instance-of p0, p0, Ljava/net/UnknownServiceException;

    if-eqz p0, :cond_f

    const/16 p0, -0x386

    goto :goto_0

    :cond_f
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static executeGet(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;
    .locals 8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "start HttpDns request, url is "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "veHttpDns"

    invoke-static {v0, p1}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;

    invoke-direct {v1}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsRequestTimeout()I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    invoke-virtual {p0, v4}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsRequestTimeout()I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    invoke-virtual {p0, v4}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    const-string v4, "User-Agent"

    const-string v5, "trafficroute"

    invoke-virtual {p0, v4, v5}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    move-result-object v4

    invoke-interface {v4}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->isTemporaryAuthentication()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "X-HTTPDNS-Tmp-Key"

    const-string v5, "1"

    invoke-virtual {p0, v4, v5}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "X-HTTPDNS-Key-Timestamp"

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v5

    invoke-virtual {v5}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsDepend()Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;

    move-result-object v5

    invoke-interface {v5}, Lcom/bytedancehttpdns/httpdns/IHttpDnsDepend;->getHttpdnsTemporaryKeyTimeStamp()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_2

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    const-string v7, "UTF-8"

    invoke-direct {v6, v4, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    :try_start_3
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_1
    move-object v2, v5

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_4

    :catch_0
    move-exception p1

    goto :goto_5

    :cond_2
    move-object v4, v2

    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->setResponse(ILjava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_3
    if-eqz v2, :cond_4

    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    goto :goto_2

    :catch_1
    move-exception p0

    goto :goto_3

    :cond_4
    :goto_2
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_7

    :goto_3
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_7

    :catchall_1
    move-exception p1

    move-object v5, v2

    goto :goto_4

    :catch_2
    move-exception p1

    move-object v5, v2

    goto :goto_5

    :catchall_2
    move-exception p1

    move-object v4, v2

    move-object v5, v4

    :goto_4
    move-object v2, p0

    goto :goto_8

    :catch_3
    move-exception p1

    move-object v4, v2

    move-object v5, v4

    :goto_5
    move-object v2, p0

    goto :goto_6

    :catchall_3
    move-exception p1

    move-object v4, v2

    move-object v5, v4

    goto :goto_8

    :catch_4
    move-exception p1

    move-object v4, v2

    move-object v5, v4

    :goto_6
    :try_start_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "httpdns request exception: "

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/bytedancehttpdns/httpdns/util/HttpsURLConnClient;->convertExceptionToErrorCode(Ljava/io/IOException;)I

    move-result p0

    invoke-virtual {v1, p0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->setNetErrorCode(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_5
    if-eqz v5, :cond_6

    :try_start_7
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    :cond_6
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    :cond_7
    :goto_7
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "httpdns request completed, response code is "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", err "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/bytedancehttpdns/httpdns/HttpDnsResponse;->getNetErrorCode()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :catchall_4
    move-exception p1

    :goto_8
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_8
    if-eqz v5, :cond_9

    :try_start_8
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    goto :goto_9

    :catch_5
    move-exception p0

    goto :goto_a

    :cond_9
    :goto_9
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_b

    :goto_a
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_a
    :goto_b
    goto :goto_d

    :goto_c
    throw p1

    :goto_d
    goto :goto_c
.end method
