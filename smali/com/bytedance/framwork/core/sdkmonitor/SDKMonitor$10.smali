.class Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;
.super Ljava/lang/Object;
.source "SDKMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Z)V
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

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->c(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->d(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v2, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&encrypt=close"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->e(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/services/apm/api/IHttpService;

    move-result-object v2

    invoke-interface {v2, v1, v3}, Lcom/bytedance/services/apm/api/IHttpService;->doGet(Ljava/lang/String;Ljava/util/Map;)Lcom/bytedance/services/apm/api/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/services/apm/api/d;->getResponseBytes()[B

    move-result-object v1

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->f(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Z

    move-result v2

    invoke-static {v1, v3, v2}, Lcom/bytedance/framwork/core/sdkmonitor/j;->getRequest(Ljava/lang/String;Ljava/lang/String;Z)[B

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v1}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->a(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;Z)Z

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->b(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)Lcom/bytedance/framwork/core/sdkmonitor/b;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor$10;->a:Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    invoke-virtual {v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/b;->handleCacheData(Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;)V

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_2
    return-void
.end method
