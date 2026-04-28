.class public Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;
.super Ljava/lang/Object;
.source "HttpDnsResolveResult.java"


# static fields
.field public static final HTTPDNS_RESULT_HOST_KEY:Ljava/lang/String; = "httpdns_resolve_result"

.field private static final HTTPDNS_RESULT_REMOVE_TIME:I = 0x5

.field public static final MSG_REMOVE_HTTPDNS_RESOLVE_RESULT:I = 0x15


# instance fields
.field private final mErrorCode:I

.field private final mHandler:Landroid/os/Handler;

.field private final mHost:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mHost:Ljava/lang/String;

    iput p2, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mErrorCode:I

    new-instance p1, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getHttpDnsHandler()Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;-><init>(Landroid/os/Looper;Lcom/bytedancehttpdns/httpdns/util/WeakHandler$IHandler;)V

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mHandler:Landroid/os/Handler;

    invoke-direct {p0}, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->addHttpDnsResultRemoveTask()V

    return-void
.end method

.method private addHttpDnsResultRemoveTask()V
    .locals 4

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v1, 0x15

    iput v1, v0, Landroid/os/Message;->what:I

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "httpdns_resolve_result"

    iget-object v3, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mHost:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method


# virtual methods
.method public getResult()I
    .locals 1

    iget v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mErrorCode:I

    return v0
.end method

.method public removeHttpDnsResultRemoveTask()V
    .locals 2

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x15

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->hasMessages(ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/HttpDnsResolveResult;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method
