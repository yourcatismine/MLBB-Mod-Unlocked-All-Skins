.class public Lcom/bytedance/crash/upload/m;
.super Ljava/lang/Object;
.source "MultipartUtility.java"


# static fields
.field private static final a:Ljava/lang/String; = "\r\n"

.field private static final b:I = 0x2000


# instance fields
.field private final c:Ljava/lang/String;

.field private final d:Ljavax/net/ssl/HttpsURLConnection;

.field private final e:Ljava/lang/String;

.field private final f:Z

.field private g:Lcom/bytedance/crash/upload/h;

.field private h:Lcom/bytedance/crash/upload/q;

.field private i:Lcom/bytedance/crash/upload/b;

.field private j:Lcom/bytedance/crash/runtime/m$a;

.field private k:Lcom/bytedance/crash/upload/p;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/crash/upload/m;->e:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/bytedance/crash/upload/m;->f:Z

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "AAA"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/bytedance/crash/upload/m;->c:Ljava/lang/String;

    new-instance p2, Ljava/net/URL;

    invoke-direct {p2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    :try_start_0
    const-string v0, "TLS"

    invoke-static {v0}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v0, p1, p1, p1}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    move-object p1, v0

    goto :goto_0

    :catchall_1
    nop

    :goto_0
    move-object v0, p1

    :goto_1
    invoke-virtual {p2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    iput-object p1, p0, Lcom/bytedance/crash/upload/m;->d:Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v0, :cond_0

    const-string p2, "MultipartUtility:setSSLSocketFactory"

    invoke-static {p2}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    new-instance p2, Lcom/bytedance/crash/upload/u;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/bytedance/crash/upload/u;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    invoke-virtual {p1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setDoInput(Z)V

    const-string v0, "POST"

    invoke-virtual {p1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "multipart/form-data; boundary="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Content-Type"

    invoke-virtual {p1, v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "crash_upload_size"

    invoke-static {v0}, Lcom/bytedance/crash/runtime/m;->newEvent(Ljava/lang/String;)Lcom/bytedance/crash/runtime/m$a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    if-eqz p3, :cond_1

    const-string p3, "Content-Encoding"

    const-string v0, "gzip"

    invoke-virtual {p1, p3, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p3, Lcom/bytedance/crash/upload/b;

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {p3, p1}, Lcom/bytedance/crash/upload/b;-><init>(Ljava/io/OutputStream;)V

    iput-object p3, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    new-instance p1, Lcom/bytedance/crash/upload/q;

    iget-object p3, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-direct {p1, p3}, Lcom/bytedance/crash/upload/q;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    goto :goto_2

    :cond_1
    new-instance p3, Lcom/bytedance/crash/upload/b;

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    invoke-direct {p3, p1}, Lcom/bytedance/crash/upload/b;-><init>(Ljava/io/OutputStream;)V

    iput-object p3, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    new-instance p1, Lcom/bytedance/crash/upload/h;

    iget-object p3, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-direct {p1, p3}, Lcom/bytedance/crash/upload/h;-><init>(Ljava/io/OutputStream;)V

    iput-object p1, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    :goto_2
    new-instance p1, Lcom/bytedance/crash/upload/p;

    invoke-direct {p1, p2}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    iput-object p1, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    return-void
.end method

.method private a(Ljava/io/File;)V
    .locals 4

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x2000

    new-array p1, p1, [B

    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    iget-boolean v2, p0, Lcom/bytedance/crash/upload/m;->f:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    invoke-virtual {v2, p1, v3, v1}, Lcom/bytedance/crash/upload/q;->write([BII)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    invoke-virtual {v2, p1, v3, v1}, Lcom/bytedance/crash/upload/h;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/upload/m;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "--"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\r\nContent-Disposition: form-data; name=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"; filename=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    const-string v2, "; "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "=\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string p1, "\r\nContent-Transfer-Encoding: binary\r\n\r\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/m;->a([B)V

    return-void
.end method

.method private a([B)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/upload/m;->f:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/upload/q;->write([B)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/upload/h;->write([B)V

    :goto_0
    return-void
.end method


# virtual methods
.method public a()Lcom/bytedance/crash/upload/p;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    return-object v0
.end method

.method public addFilePart(Ljava/io/File;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/bytedance/crash/upload/m;->a(Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/m;->a(Ljava/io/File;)V

    const-string p1, "\r\n"

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/m;->a([B)V

    return-void
.end method

.method public addFilePart(Ljava/lang/String;Ljava/io/File;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/b;->count()J

    invoke-direct {p0, p1}, Lcom/bytedance/crash/upload/m;->a(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/m;->a(Ljava/io/File;)V

    const-string p2, "\r\n"

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/m;->a([B)V

    iget-object p2, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_size"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/b;->count()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    invoke-virtual {p2, v0}, Lcom/bytedance/crash/runtime/m$a;->addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    return-void
.end method

.method public varargs addFilePartAsZip(Ljava/lang/String;Ljava/util/Map;[Lcom/bytedance/crash/util/m$b;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Lcom/bytedance/crash/util/m$b;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/b;->count()J

    invoke-direct {p0, p1, p2}, Lcom/bytedance/crash/upload/m;->a(Ljava/lang/String;Ljava/util/Map;)V

    iget-boolean p2, p0, Lcom/bytedance/crash/upload/m;->f:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    invoke-static {p2, p3}, Lcom/bytedance/crash/util/m;->zip(Ljava/io/OutputStream;[Lcom/bytedance/crash/util/m$b;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    invoke-static {p2, p3}, Lcom/bytedance/crash/util/m;->zip(Ljava/io/OutputStream;[Lcom/bytedance/crash/util/m$b;)V

    :goto_0
    const-string p2, "\r\n"

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/m;->a([B)V

    iget-object p2, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_size"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aput-object p1, p3, v0

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/b;->count()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v0, 0x1

    aput-object p1, p3, v0

    invoke-virtual {p2, p3}, Lcom/bytedance/crash/runtime/m$a;->addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    return-void
.end method

.method public varargs addFilePartAsZip(Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/bytedance/crash/upload/m;->addFilePartAsZip(Ljava/lang/String;Ljava/util/Map;[Lcom/bytedance/crash/util/m$b;)V

    return-void
.end method

.method public addFormField(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/bytedance/crash/upload/m;->addFormField(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public addFormField(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/b;->count()J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "--"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\r\nContent-Disposition: form-data; name=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"\r\nContent-Type: text/plain; charset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\r\n\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/m;->a([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    if-eqz p3, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/crash/runtime/ConfigManager;->getEncryptImpl()Lcom/bytedance/crash/IEncrypt;

    move-result-object p3

    invoke-interface {p3, p2}, Lcom/bytedance/crash/IEncrypt;->encrypt([B)[B

    move-result-object p2

    :cond_0
    :try_start_1
    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/m;->a([B)V

    const-string p2, "\r\n"

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/bytedance/crash/upload/m;->a([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    iget-object p2, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_size"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aput-object p1, p3, v0

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {p1}, Lcom/bytedance/crash/upload/b;->count()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v0, 0x1

    aput-object p1, p3, v0

    invoke-virtual {p2, p3}, Lcom/bytedance/crash/runtime/m$a;->addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    return-void
.end method

.method public b(Ljava/lang/String;)Lcom/bytedance/crash/upload/p;
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\r\n--"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "--\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    iget-boolean v2, p0, Lcom/bytedance/crash/upload/m;->f:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    invoke-virtual {v2, v1}, Lcom/bytedance/crash/upload/q;->write([B)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/q;->realFinish()V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->h:Lcom/bytedance/crash/upload/q;

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/q;->realClose()V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    invoke-virtual {v2, v1}, Lcom/bytedance/crash/upload/h;->write([B)V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/h;->flush()V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->g:Lcom/bytedance/crash/upload/h;

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/h;->realClose()V

    :goto_0
    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "data_type"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    aput-object p1, v3, v4

    invoke-virtual {v1, v3}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "total_size"

    aput-object v2, v1, v5

    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->i:Lcom/bytedance/crash/upload/b;

    invoke-virtual {v2}, Lcom/bytedance/crash/upload/b;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->j:Lcom/bytedance/crash/runtime/m$a;

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/m$a;->upload()V

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->d:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p1

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->d:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v1

    new-instance v2, Lcom/bytedance/crash/upload/p;

    invoke-direct {v2, v5}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    iput-object v2, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-virtual {v2, p1}, Lcom/bytedance/crash/upload/p;->b(I)V

    iget-object v2, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-virtual {v2, v1}, Lcom/bytedance/crash/upload/p;->a(Ljava/util/Map;)V

    const/16 v1, 0xc8

    const/16 v2, 0xcf

    if-ne p1, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "MultipartUtility:getResponseCode="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    new-instance p1, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v3, p0, Lcom/bytedance/crash/upload/m;->d:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :goto_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->d:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    const-string p1, "success upload crash log"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/upload/p;->a(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Server returned non-OK status: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_3
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/upload/p;->a(I)V

    :goto_4
    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/upload/p;->a(Lorg/json/JSONObject;)V

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->d:Ljavax/net/ssl/HttpsURLConnection;

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/t;->a(Ljava/net/URL;Lcom/bytedance/crash/upload/p;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    iget-object v0, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/upload/p;->a([B)V

    iget-object p1, p0, Lcom/bytedance/crash/upload/m;->k:Lcom/bytedance/crash/upload/p;

    return-object p1
.end method
