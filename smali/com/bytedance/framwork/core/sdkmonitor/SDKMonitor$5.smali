.class Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;
.super Ljava/lang/Object;
.source "SDKMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->flushReport(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;

.field final synthetic b:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->b:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->b:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/e;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->b:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/b;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->b:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/b;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/bytedance/framwork/core/sdklib/b;->packAndSendLog(Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;

    invoke-interface {v1, v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;->callback(Z)V

    return-void

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$5;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;

    invoke-interface {v2, v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$a;->callback(Z)V

    throw v1
.end method
