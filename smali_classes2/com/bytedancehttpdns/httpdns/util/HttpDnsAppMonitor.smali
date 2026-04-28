.class public Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;
.super Ljava/lang/Object;
.source "HttpDnsAppMonitor.java"

# interfaces
.implements Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "veHttpDns"


# instance fields
.field private mLifeCycleMonitor:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;

.field private mNetworkStateReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;

    invoke-direct {v0}, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;-><init>()V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->mLifeCycleMonitor:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor$1;

    invoke-direct {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor$1;-><init>(Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->mNetworkStateReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private registerForeBackgroundCallback(Landroid/content/Context;)V
    .locals 1

    instance-of v0, p1, Landroid/app/Application;

    if-eqz v0, :cond_0

    check-cast p1, Landroid/app/Application;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->mLifeCycleMonitor:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;

    invoke-virtual {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->setAppStateChangedListener(Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;)V

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->mLifeCycleMonitor:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method

.method private registerNetworkStateChanged(Landroid/content/Context;)V
    .locals 2

    if-eqz p1, :cond_0

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->mNetworkStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_0
    return-void
.end method


# virtual methods
.method public onEnterToBackground()V
    .locals 0

    return-void
.end method

.method public onEnterToForeground()V
    .locals 1

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/HttpDns;->getService()Lcom/bytedancehttpdns/httpdns/HttpDns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedancehttpdns/httpdns/HttpDns;->onResume()V

    return-void
.end method

.method public registerAppMonitorListener(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->registerNetworkStateChanged(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/bytedancehttpdns/httpdns/util/HttpDnsAppMonitor;->registerForeBackgroundCallback(Landroid/content/Context;)V

    return-void
.end method
