.class Lcom/bytedancehttpdns/httpdns/HttpDns$1;
.super Landroid/os/Handler;
.source "HttpDns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedancehttpdns/httpdns/HttpDns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedancehttpdns/httpdns/HttpDns;


# direct methods
.method constructor <init>(Lcom/bytedancehttpdns/httpdns/HttpDns;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/HttpDns$1;->this$0:Lcom/bytedancehttpdns/httpdns/HttpDns;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    if-eqz p1, :cond_3

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Lcom/bytedancehttpdns/httpdns/HttpDns;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "callback_dnsresult_key"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/bytedancehttpdns/httpdns/DnsResult;

    const-string v2, "callback_dnsresult_job_key"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "callback dns result for host "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " in thread "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/bytedancehttpdns/httpdns/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v0, Lcom/bytedancehttpdns/httpdns/HostResolveJob;->mHttpDnsCallback:Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;

    invoke-interface {p1, v1}, Lcom/bytedancehttpdns/httpdns/IHttpDnsCallback;->onHttpDnsCompleted(Lcom/bytedancehttpdns/httpdns/DnsResult;)V

    :cond_3
    :goto_0
    return-void
.end method
