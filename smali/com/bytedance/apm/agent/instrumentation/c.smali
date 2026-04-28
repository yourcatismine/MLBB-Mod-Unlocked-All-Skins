.class public Lcom/bytedance/apm/agent/instrumentation/c;
.super Ljavax/net/ssl/HttpsURLConnection;
.source "HttpsURLConnectionExtension.java"


# static fields
.field private static final c:Lcom/bytedance/apm/agent/logging/a;


# instance fields
.field private a:Ljavax/net/ssl/HttpsURLConnection;

.field private b:Lcom/bytedance/apm/agent/instrumentation/transaction/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/agent/logging/b;->getAgentLog()Lcom/bytedance/apm/agent/logging/a;

    move-result-object v0

    sput-object v0, Lcom/bytedance/apm/agent/instrumentation/c;->c:Lcom/bytedance/apm/agent/logging/a;

    return-void
.end method

.method public constructor <init>(Ljavax/net/ssl/HttpsURLConnection;)V
    .locals 1

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-direct {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;-><init>(Ljava/net/URL;)V

    iput-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/agent/instrumentation/c;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    return-object p0
.end method

.method private a()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/h;->inspectAndInstrumentResponse(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/net/HttpURLConnection;)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/agent/instrumentation/c;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/agent/instrumentation/c;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    return-void
.end method

.method private a(Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V
    .locals 4

    invoke-virtual {p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->end()Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    move-result-object v0

    const-string v1, "httpurlconnection"

    invoke-static {p1, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/bytedance/apm/logging/b;->TAG_NET:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addTransactionAndErrorData: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {p1, v1}, Lcom/bytedance/apm/logging/e;->d(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/Exception;)V
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/h;->setErrorCodeFromException(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/Exception;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v0, p1}, Lcom/bytedance/apm/agent/instrumentation/h;->inspectAndInstrumentResponse(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/net/HttpURLConnection;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->end()Lcom/bytedance/apm/agent/instrumentation/transaction/a;

    move-result-object p1

    const-string v1, "httpurlconnection"

    invoke-static {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/okhttp3/b;->reportMonitorData(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_NET:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addTransactionAndErrorData: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/agent/instrumentation/transaction/a;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->b:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-direct {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->b:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v0, v1}, Lcom/bytedance/apm/agent/instrumentation/h;->inspectAndInstrument(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/net/HttpURLConnection;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->b:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    return-object v0
.end method


# virtual methods
.method public addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public connect()V
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->connect()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public disconnect()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->b:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->b:Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    return-void
.end method

.method public getAllowUserInteraction()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getAllowUserInteraction()Z

    move-result v0

    return v0
.end method

.method public getCipherSuite()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getCipherSuite()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getConnectTimeout()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getConnectTimeout()I

    move-result v0

    return v0
.end method

.method public getContent()Ljava/lang/Object;
    .locals 5

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getContent()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getContentLength()I

    move-result v1

    if-ltz v1, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->isComplete()Z

    move-result v3

    if-nez v3, :cond_0

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Lcom/bytedance/apm/agent/instrumentation/transaction/b;->setBytesReceived(J)V

    invoke-direct {p0, v2}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    :cond_0
    return-object v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getContent([Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->getContent([Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object p1

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw p1
.end method

.method public getContentEncoding()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object v0
.end method

.method public getContentLength()I
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getContentLength()I

    move-result v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return v0
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object v0
.end method

.method public getDate()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getDate()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-wide v0
.end method

.method public getDefaultUseCaches()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getDefaultUseCaches()Z

    move-result v0

    return v0
.end method

.method public getDoInput()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getDoInput()Z

    move-result v0

    return v0
.end method

.method public getDoOutput()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getDoOutput()Z

    move-result v0

    return v0
.end method

.method public getErrorStream()Ljava/io/InputStream;
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    :try_start_0
    new-instance v0, Lcom/bytedance/apm/agent/instrumentation/io/a;

    iget-object v1, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/bytedance/apm/agent/instrumentation/io/a;-><init>(Ljava/io/InputStream;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/c;->c:Lcom/bytedance/apm/agent/logging/a;

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/bytedance/apm/agent/logging/a;->error(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getExpiration()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getExpiration()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-wide v0
.end method

.method public getHeaderField(I)Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object p1
.end method

.method public getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object p1
.end method

.method public getHeaderFieldDate(Ljava/lang/String;J)J
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1, p2, p3}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFieldDate(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-wide p1
.end method

.method public getHeaderFieldInt(Ljava/lang/String;I)I
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFieldInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return p1
.end method

.method public getHeaderFieldKey(I)Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFieldKey(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object p1
.end method

.method public getHeaderFields()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object v0
.end method

.method public getHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v0

    return-object v0
.end method

.method public getIfModifiedSince()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getIfModifiedSince()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-wide v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    move-result-object v0

    :try_start_0
    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/io/a;

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v2}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/io/a;-><init>(Ljava/io/InputStream;)V

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {v0, v2}, Lcom/bytedance/apm/agent/instrumentation/h;->inspectAndInstrumentResponse(Lcom/bytedance/apm/agent/instrumentation/transaction/b;Ljava/net/HttpURLConnection;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v2, Lcom/bytedance/apm/agent/instrumentation/c$1;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c$1;-><init>(Lcom/bytedance/apm/agent/instrumentation/c;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/io/a;->addStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V

    return-object v1

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getInstanceFollowRedirects()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getInstanceFollowRedirects()Z

    move-result v0

    return v0
.end method

.method public getLastModified()J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getLastModified()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-wide v0
.end method

.method public getLocalCertificates()[Ljava/security/cert/Certificate;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getLocalCertificates()[Ljava/security/cert/Certificate;

    move-result-object v0

    return-object v0
.end method

.method public getLocalPrincipal()Ljava/security/Principal;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getLocalPrincipal()Ljava/security/Principal;

    move-result-object v0

    return-object v0
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    move-result-object v0

    :try_start_0
    new-instance v1, Lcom/bytedance/apm/agent/instrumentation/io/b;

    iget-object v2, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v2}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/io/b;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v2, Lcom/bytedance/apm/agent/instrumentation/c$2;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c$2;-><init>(Lcom/bytedance/apm/agent/instrumentation/c;Lcom/bytedance/apm/agent/instrumentation/transaction/b;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/agent/instrumentation/io/b;->addStreamCompleteListener(Lcom/bytedance/apm/agent/instrumentation/io/d;)V

    return-object v1

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getPeerPrincipal()Ljava/security/Principal;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getPeerPrincipal()Ljava/security/Principal;

    move-result-object v0

    return-object v0
.end method

.method public getPermission()Ljava/security/Permission;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getPermission()Ljava/security/Permission;

    move-result-object v0

    return-object v0
.end method

.method public getReadTimeout()I
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getReadTimeout()I

    move-result v0

    return v0
.end method

.method public getRequestMethod()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRequestProperties()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getRequestProperties()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getRequestProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getResponseCode()I
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getResponseMessage()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->b()Lcom/bytedance/apm/agent/instrumentation/transaction/b;

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0}, Lcom/bytedance/apm/agent/instrumentation/c;->a()V

    return-object v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    return-object v0
.end method

.method public getServerCertificates()[Ljava/security/cert/Certificate;
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getServerCertificates()[Ljava/security/cert/Certificate;

    move-result-object v0
    :try_end_0
    .catch Ljavax/net/ssl/SSLPeerUnverifiedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getURL()Ljava/net/URL;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public getUseCaches()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getUseCaches()Z

    move-result v0

    return v0
.end method

.method public setAllowUserInteraction(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setAllowUserInteraction(Z)V

    return-void
.end method

.method public setChunkedStreamingMode(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setChunkedStreamingMode(I)V

    return-void
.end method

.method public setConnectTimeout(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    return-void
.end method

.method public setDefaultUseCaches(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultUseCaches(Z)V

    return-void
.end method

.method public setDoInput(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    return-void
.end method

.method public setDoOutput(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    return-void
.end method

.method public setFixedLengthStreamingMode(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setFixedLengthStreamingMode(I)V

    return-void
.end method

.method public setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public setIfModifiedSince(J)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setIfModifiedSince(J)V

    return-void
.end method

.method public setInstanceFollowRedirects(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    return-void
.end method

.method public setReadTimeout(I)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    return-void
.end method

.method public setRequestMethod(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-direct {p0, p1}, Lcom/bytedance/apm/agent/instrumentation/c;->a(Ljava/lang/Exception;)V

    throw p1
.end method

.method public setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    return-void
.end method

.method public setUseCaches(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public usingProxy()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/agent/instrumentation/c;->a:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->usingProxy()Z

    move-result v0

    return v0
.end method
