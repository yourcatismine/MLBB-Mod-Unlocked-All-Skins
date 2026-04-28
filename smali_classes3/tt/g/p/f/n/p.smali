.class public abstract Ltt/g/p/f/n/p;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static o:Ljavax/net/ssl/HostnameVerifier;


# instance fields
.field private a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field private c:I

.field private d:I

.field private e:[B

.field private f:I

.field private g:[B

.field private h:I

.field private i:I

.field private j:I

.field private k:Z

.field private l:Landroid/os/HandlerThread;

.field private m:Landroid/os/Handler;

.field private n:Ljava/net/HttpURLConnection;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ltt/g/p/f/n/q;

    invoke-direct {v0}, Ltt/g/p/f/n/q;-><init>()V

    sput-object v0, Ltt/g/p/f/n/p;->o:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    iput-object p1, p0, Ltt/g/p/f/n/p;->b:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Ltt/g/p/f/n/p;->f:I

    const/4 v0, 0x0

    iput-object v0, p0, Ltt/g/p/f/n/p;->g:[B

    const/16 v1, 0x2710

    iput v1, p0, Ltt/g/p/f/n/p;->h:I

    const/4 v1, 0x1

    iput v1, p0, Ltt/g/p/f/n/p;->i:I

    const/4 v1, 0x0

    iput v1, p0, Ltt/g/p/f/n/p;->j:I

    iput-boolean v1, p0, Ltt/g/p/f/n/p;->k:Z

    iput-object v0, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1

    :cond_0
    move-object p2, p1

    :cond_1
    iput-object p2, p0, Ltt/g/p/f/n/p;->a:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ltt/g/p/f/n/p;)I
    .locals 0

    iget p0, p0, Ltt/g/p/f/n/p;->j:I

    return p0
.end method

.method static synthetic a(Ltt/g/p/f/n/p;I)I
    .locals 0

    iput p1, p0, Ltt/g/p/f/n/p;->j:I

    return p1
.end method

.method private a(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    const-string p1, "GET"

    goto :goto_0

    :cond_0
    const-string p1, "TRACE"

    goto :goto_0

    :cond_1
    const-string p1, "HEAD"

    goto :goto_0

    :cond_2
    const-string p1, "DELETE"

    goto :goto_0

    :cond_3
    const-string p1, "PUT"

    goto :goto_0

    :cond_4
    const-string p1, "POST"

    :goto_0
    iget-object v0, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    return-void
.end method

.method private a()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    iget-object v2, p0, Ltt/g/p/f/n/p;->b:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    iput-object v2, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v2, "https"

    :try_start_1
    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v2, Ltt/g/p/f/n/p;->o:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_0
    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    iget v2, p0, Ltt/g/p/f/n/p;->h:I

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    iget v2, p0, Ltt/g/p/f/n/p;->h:I

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    iget v1, p0, Ltt/g/p/f/n/p;->c:I

    invoke-direct {p0, v1}, Ltt/g/p/f/n/p;->a(I)V

    iget v1, p0, Ltt/g/p/f/n/p;->d:I

    invoke-direct {p0, v1}, Ltt/g/p/f/n/p;->b(I)V

    iget-object v1, p0, Ltt/g/p/f/n/p;->e:[B

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    array-length v1, v1

    if-lez v1, :cond_1

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    iget-object v3, p0, Ltt/g/p/f/n/p;->e:[B

    invoke-virtual {v1, v3}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    :cond_1
    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->connect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    iput v1, p0, Ltt/g/p/f/n/p;->f:I

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-direct {p0, v1}, Ltt/g/p/f/n/p;->a(Ljava/io/InputStream;)[B

    move-result-object v3

    iput-object v3, p0, Ltt/g/p/f/n/p;->g:[B
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_2

    goto :goto_1

    :catchall_0
    nop

    goto :goto_0

    :catchall_1
    nop

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_2

    :goto_1
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_2
    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_3

    goto :goto_2

    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    :goto_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    iput-object v0, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    :cond_3
    if-eqz v2, :cond_4

    iget v0, p0, Ltt/g/p/f/n/p;->f:I

    iget-object v1, p0, Ltt/g/p/f/n/p;->g:[B

    invoke-virtual {p0, v0, v1}, Ltt/g/p/f/n/p;->a(I[B)Z

    :cond_4
    return v2

    :catchall_3
    move-exception v1

    iget-object v2, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    iput-object v0, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    :cond_5
    throw v1
.end method

.method static synthetic a(Ltt/g/p/f/n/p;Z)Z
    .locals 0

    iput-boolean p1, p0, Ltt/g/p/f/n/p;->k:Z

    return p1
.end method

.method private a(Ljava/io/InputStream;)[B
    .locals 5

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x400

    new-array v2, v1, [B

    :goto_0
    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v0, v2, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method

.method static synthetic b(Ltt/g/p/f/n/p;)I
    .locals 2

    iget v0, p0, Ltt/g/p/f/n/p;->j:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ltt/g/p/f/n/p;->j:I

    return v0
.end method

.method private b(I)V
    .locals 5

    const-string v0, "Accept-Language"

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    const-string p1, "application/octet-stream"

    goto :goto_0

    :cond_1
    const-string p1, "application/json; charset=utf-8"

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    const-string v2, "Content-Type"

    invoke-virtual {v1, v2, p1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sessionid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ltt/g/p/f/n/p;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Cookie"

    invoke-virtual {p1, v2, v1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "zh"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, ","

    if-eqz v1, :cond_3

    :try_start_1
    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";q=0.9"

    :goto_1
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    iget-object v1, p0, Ltt/g/p/f/n/p;->n:Ljava/net/HttpURLConnection;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";q=0.9,en-US;q=0.6,en;q=0.4"

    goto :goto_1

    :goto_2
    invoke-virtual {v1, v0, p1}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method

.method private b(II[B)V
    .locals 0

    iput p1, p0, Ltt/g/p/f/n/p;->c:I

    iput p2, p0, Ltt/g/p/f/n/p;->d:I

    iput-object p3, p0, Ltt/g/p/f/n/p;->e:[B

    return-void
.end method

.method static synthetic c(Ltt/g/p/f/n/p;)I
    .locals 0

    iget p0, p0, Ltt/g/p/f/n/p;->i:I

    return p0
.end method

.method static synthetic d(Ltt/g/p/f/n/p;)Landroid/os/HandlerThread;
    .locals 0

    iget-object p0, p0, Ltt/g/p/f/n/p;->l:Landroid/os/HandlerThread;

    return-object p0
.end method

.method static synthetic e(Ltt/g/p/f/n/p;)Z
    .locals 0

    invoke-direct {p0}, Ltt/g/p/f/n/p;->a()Z

    move-result p0

    return p0
.end method

.method static synthetic f(Ltt/g/p/f/n/p;)I
    .locals 0

    iget p0, p0, Ltt/g/p/f/n/p;->h:I

    return p0
.end method

.method static synthetic g(Ltt/g/p/f/n/p;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Ltt/g/p/f/n/p;->m:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized a(II[B)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltt/g/p/f/n/p;->k:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput v0, p0, Ltt/g/p/f/n/p;->i:I

    invoke-direct {p0, p1, p2, p3}, Ltt/g/p/f/n/p;->b(II[B)V

    iput-boolean v0, p0, Ltt/g/p/f/n/p;->k:Z

    const/4 p1, 0x0

    iput p1, p0, Ltt/g/p/f/n/p;->j:I

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "request"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Ltt/g/p/f/n/p;->l:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    new-instance p1, Landroid/os/Handler;

    iget-object p2, p0, Ltt/g/p/f/n/p;->l:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    new-instance p3, Ltt/g/p/f/n/p$a;

    invoke-direct {p3, p0}, Ltt/g/p/f/n/p$a;-><init>(Ltt/g/p/f/n/p;)V

    invoke-direct {p1, p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Ltt/g/p/f/n/p;->m:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public abstract a(I[B)Z
.end method
