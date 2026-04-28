.class Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;
.super Ljava/lang/Object;
.source "SDKMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->init(Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lorg/json/JSONObject;

.field final synthetic c:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

.field final synthetic d:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->d:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->b:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->c:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->d:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->b:Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->c:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Landroid/content/Context;Lorg/json/JSONObject;Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$c;)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->d:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->d:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdkmonitor/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$8;->d:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/b;->handleCacheData(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    :cond_0
    return-void
.end method
