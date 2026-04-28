.class public Lcom/bytedance/common/utility/a;
.super Ljava/lang/Object;
.source "AppLogNetworkStatusMonitor.java"


# instance fields
.field final a:Landroid/content/Context;

.field b:Z

.field c:Landroid/content/BroadcastReceiver;

.field d:Lcom/bytedance/common/utility/l$b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/common/utility/a;->b:Z

    sget-object v0, Lcom/bytedance/common/utility/l$b;->MOBILE:Lcom/bytedance/common/utility/l$b;

    iput-object v0, p0, Lcom/bytedance/common/utility/a;->d:Lcom/bytedance/common/utility/l$b;

    iput-object p1, p0, Lcom/bytedance/common/utility/a;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/bytedance/common/utility/a;->a()V

    return-void
.end method

.method private a()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/common/utility/a;->b:Z

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Lcom/bytedance/common/utility/AppLogNetworkStatusMonitor$1;

    invoke-direct {v1, p0}, Lcom/bytedance/common/utility/AppLogNetworkStatusMonitor$1;-><init>(Lcom/bytedance/common/utility/a;)V

    iput-object v1, p0, Lcom/bytedance/common/utility/a;->c:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/bytedance/common/utility/a;->b:Z

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/common/utility/a;->a:Landroid/content/Context;

    invoke-virtual {v2, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    iget-object v0, p0, Lcom/bytedance/common/utility/a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/common/utility/l;->getNetworkType(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/common/utility/a;->d:Lcom/bytedance/common/utility/l$b;

    return-void
.end method

.method private b()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/common/utility/a;->b:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/common/utility/a;->b:Z

    iget-object v0, p0, Lcom/bytedance/common/utility/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/common/utility/a;->c:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/common/utility/a;->c:Landroid/content/BroadcastReceiver;

    :cond_0
    return-void
.end method


# virtual methods
.method public getNetworkType()Lcom/bytedance/common/utility/l$b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/common/utility/a;->d:Lcom/bytedance/common/utility/l$b;

    return-object v0
.end method

.method public isNetworkOn()Z
    .locals 2

    sget-object v0, Lcom/bytedance/common/utility/l$b;->NONE:Lcom/bytedance/common/utility/l$b;

    iget-object v1, p0, Lcom/bytedance/common/utility/a;->d:Lcom/bytedance/common/utility/l$b;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isWifiOn()Z
    .locals 2

    sget-object v0, Lcom/bytedance/common/utility/l$b;->WIFI:Lcom/bytedance/common/utility/l$b;

    iget-object v1, p0, Lcom/bytedance/common/utility/a;->d:Lcom/bytedance/common/utility/l$b;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onDestroy()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/utility/a;->b()V

    return-void
.end method

.method public onPause()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/utility/a;->b()V

    return-void
.end method

.method public onResume()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/common/utility/a;->a()V

    return-void
.end method
