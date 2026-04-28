.class public final Lcom/moba/common/network/http/HttpWebRequest;
.super Ljava/lang/Object;
.source "HttpWebRequest.java"

# interfaces
.implements Lcom/moba/common/network/http/IWebRequest;


# static fields
.field private static final TAG:Ljava/lang/String; = "HttpWebRequest"


# instance fields
.field private mCallback:Lcom/moba/common/network/http/IAsyncCallback;

.field private mCallbackDebug:Lcom/moba/common/network/http/IAsyncCallback;

.field private mDEBUG:Z

.field private mDEBUGTAG:Ljava/lang/String;

.field private mRequest:Lcom/moba/common/network/http/IWebRequest;

.field private mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

.field private mResponseDebug:Lcom/moba/common/network/http/IWebResponse;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IAsyncCallback;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDEBUGTAG(Lcom/moba/common/network/http/HttpWebRequest;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUGTAG:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;)Lcom/moba/common/network/http/IWebResponse;
    .locals 0

    iget-object p0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mResponseDebug:Lcom/moba/common/network/http/IWebResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmResponseDebug(Lcom/moba/common/network/http/HttpWebRequest;Lcom/moba/common/network/http/IWebResponse;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mResponseDebug:Lcom/moba/common/network/http/IWebResponse;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    const-string v1, "[DEBUG]"

    iput-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUGTAG:Ljava/lang/String;

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallbackDebug:Lcom/moba/common/network/http/IAsyncCallback;

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mResponseDebug:Lcom/moba/common/network/http/IWebResponse;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    new-instance v0, Lcom/moba/common/network/http/MyOkHttpWebRequest;

    invoke-direct {v0, p1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUGTAG:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;

    invoke-direct {v0, p1}, Lcom/moba/common/network/http/MyHttpURLConnectionWebRequest;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Lcom/moba/common/network/http/MyOkHttpWebRequest;

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUGTAG:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lcom/moba/common/network/http/MyOkHttpWebRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1, p2}, Lcom/moba/common/network/http/IWebRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1, p2}, Lcom/moba/common/network/http/IWebRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public begin(Lcom/moba/common/network/http/IAsyncCallback;)V
    .locals 1

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iput-object p1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    new-instance p1, Lcom/moba/common/network/http/HttpWebRequest$1;

    invoke-direct {p1, p0}, Lcom/moba/common/network/http/HttpWebRequest$1;-><init>(Lcom/moba/common/network/http/HttpWebRequest;)V

    iput-object p1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallbackDebug:Lcom/moba/common/network/http/IAsyncCallback;

    :cond_0
    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->begin(Lcom/moba/common/network/http/IAsyncCallback;)V

    :cond_1
    return-void
.end method

.method public cancel()V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0}, Lcom/moba/common/network/http/IWebRequest;->cancel()V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0}, Lcom/moba/common/network/http/IWebRequest;->cancel()V

    :cond_0
    return-void
.end method

.method public end()V
    .locals 2

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0}, Lcom/moba/common/network/http/IWebRequest;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallback:Lcom/moba/common/network/http/IAsyncCallback;

    iget-boolean v1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v1}, Lcom/moba/common/network/http/IWebRequest;->end()V

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mCallbackDebug:Lcom/moba/common/network/http/IAsyncCallback;

    iput-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mResponseDebug:Lcom/moba/common/network/http/IWebResponse;

    :cond_0
    return-void
.end method

.method public setBufferSize(I)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setBufferSize(I)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setBufferSize(I)V

    :cond_0
    return-void
.end method

.method public setConnectTimeoutMS(I)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setConnectTimeoutMS(I)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setConnectTimeoutMS(I)V

    :cond_0
    return-void
.end method

.method public setContentLengthLong(J)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1, p2}, Lcom/moba/common/network/http/IWebRequest;->setContentLengthLong(J)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1, p2}, Lcom/moba/common/network/http/IWebRequest;->setContentLengthLong(J)V

    :cond_0
    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setContentType(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setContentType(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setInstanceFollowRedirects(Z)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setInstanceFollowRedirects(Z)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setInstanceFollowRedirects(Z)V

    :cond_0
    return-void
.end method

.method public setLoggable(Z)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setLoggable(Z)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setLoggable(Z)V

    :cond_0
    return-void
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setMethod(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setMethod(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setReadTimeoutMS(I)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setReadTimeoutMS(I)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setReadTimeoutMS(I)V

    :cond_0
    return-void
.end method

.method public setUseCaches(Z)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setUseCaches(Z)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setUseCaches(Z)V

    :cond_0
    return-void
.end method

.method public setWriteTimeoutMS(I)V
    .locals 1

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequest:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setWriteTimeoutMS(I)V

    iget-boolean v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mDEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/common/network/http/HttpWebRequest;->mRequestDebug:Lcom/moba/common/network/http/IWebRequest;

    invoke-interface {v0, p1}, Lcom/moba/common/network/http/IWebRequest;->setWriteTimeoutMS(I)V

    :cond_0
    return-void
.end method
