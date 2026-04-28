.class Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;
.super Ljava/lang/Object;
.source "SDKMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->flushReport()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->g(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/e;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$4;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->h(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdklib/b;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/b;->packAndSendLog(Z)Z

    :cond_0
    return-void
.end method
