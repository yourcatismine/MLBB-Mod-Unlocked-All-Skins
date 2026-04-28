.class Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;
.super Ljava/lang/Object;
.source "HttpWebRequest.java"

# interfaces
.implements Lcom/moba/common/network/http/IWebRequest;


# static fields
.field private static final TAG:Ljava/lang/String; = "MyHttpURLConnectionWebRequest"


# instance fields
.field private mBufferSize:I

.field private mCallback:Lcom/moba/common/network/http/IAsyncCallback;

.field private mConnection:Ljava/net/HttpURLConnection;

.field private mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mLoggable:Z

.field private mTag:Ljava/lang/String;

.field private mUrl:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBufferSize(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)I
    .locals 0

    iget p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mBufferSize:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnection(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/net/HttpURLConnection;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsCancelled(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLoggable(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTag(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUrl(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mUrl:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCallback(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;Lcom/moba/common/network/http/IAsyncCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    invoke-direct {p0, v0, p1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    const-string v1, "MyHttpURLConnectionWebRequest"

    iput-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    const-string v2, ""

    iput-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mUrl:Ljava/lang/String;

    const/16 v3, 0x1000

    iput v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mBufferSize:I

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    iput-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v3, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-nez p1, :cond_0

    move-object p1, v2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    iput-object p2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mUrl:Ljava/lang/String;

    :try_start_0
    new-instance p1, Ljava/net/URL;

    iget-object p2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mUrl:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    iput-object p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MyHttpURLConnectionWebRequest, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addHeader, key: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public begin(Lcom/moba/common/network/http/IAsyncCallback;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;

    invoke-direct {v0, p0}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest$1;-><init>(Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-begin"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    const-string v1, "begin, url null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_2

    new-instance v0, Lcom/moba/common/network/http/HttpWebResponse;

    iget-object v1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    const-string v2, "url null or empty"

    invoke-direct {v0, v1, v2}, Lcom/moba/common/network/http/HttpWebResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/moba/common/network/http/IWebResponse;->setCode(I)V

    invoke-interface {p1, v0}, Lcom/moba/common/network/http/IAsyncCallback;->onResult(Lcom/moba/common/network/http/IWebResponse;)V

    :cond_2
    return-void
.end method

.method public cancel()V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    const-string v1, "cancel..."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public end()V
    .locals 2

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    const-string v1, "end"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setBufferSize(I)V
    .locals 3

    if-gtz p1, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setBufferSize, value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " <= 0, current: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mBufferSize:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setBufferSize: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    iput p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mBufferSize:I

    return-void
.end method

.method public setConnectTimeoutMS(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setConnectTimeoutMS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    return-void
.end method

.method public setContentLengthLong(J)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setContentLengthLong: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Content-Length"

    invoke-virtual {v0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setContentType: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    const-string v1, "Content-Type"

    invoke-virtual {v0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setInstanceFollowRedirects(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setInstanceFollowRedirects: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    return-void
.end method

.method public setLoggable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    return-void
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMethod: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMethod, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public setReadTimeoutMS(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setReadTimeoutMS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-void
.end method

.method public setUseCaches(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setUseCaches: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mConnection:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    return-void
.end method

.method public setWriteTimeoutMS(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mLoggable:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setWriteTimeoutMS: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
