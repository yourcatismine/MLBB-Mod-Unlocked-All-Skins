.class Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor$1;
.super Landroid/content/BroadcastReceiver;
.source "HttpDnsAppMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;


# direct methods
.method constructor <init>(Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor$1;->this$0:Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor$1;->isInitialStickyBroadcast()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const-string p1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedancehttpdns/httpdns/HttpDns;->onNetworkChanged()V

    return-void
.end method
