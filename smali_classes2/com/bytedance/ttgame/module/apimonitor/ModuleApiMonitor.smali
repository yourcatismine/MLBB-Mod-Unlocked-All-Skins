.class public Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;
.super Ljava/lang/Object;
.source "ModuleApiMonitor.java"


# instance fields
.field private final apmHandler:Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;

.field private final internalApiHandler:Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;

    invoke-direct {v0}, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;->apmHandler:Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;

    new-instance v0, Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;

    invoke-direct {v0}, Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;->internalApiHandler:Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;

    return-void
.end method


# virtual methods
.method public onApiEnter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p3

    goto :goto_0

    :catchall_1
    move-exception p3

    move-object p2, v0

    :goto_0
    invoke-virtual {p3}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    move-object v3, p2

    move-object v4, v0

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;->apmHandler:Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->onApiEnter(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onApiExit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p3

    goto :goto_0

    :catchall_1
    move-exception p3

    move-object p2, v0

    :goto_0
    invoke-virtual {p3}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    move-object v3, p2

    move-object v4, v0

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;->apmHandler:Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/ttgame/module/apimonitor/ApiApmHandler;->onApiExit(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onProxyApiEnter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p3

    goto :goto_0

    :catchall_1
    move-exception p3

    move-object p2, v0

    :goto_0
    invoke-virtual {p3}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    move-object v3, p2

    move-object v4, v0

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;->internalApiHandler:Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;->onProxyApiEnter(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onProxyApiExit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p3

    goto :goto_0

    :catchall_1
    move-exception p3

    move-object p2, v0

    :goto_0
    invoke-virtual {p3}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    move-object v3, p2

    move-object v4, v0

    if-eqz v3, :cond_0

    if-eqz v4, :cond_0

    iget-object v1, p0, Lcom/bytedance/ttgame/module/apimonitor/ModuleApiMonitor;->internalApiHandler:Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/bytedance/ttgame/module/apimonitor/InternalApiHandler;->onProxyApiExit(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
