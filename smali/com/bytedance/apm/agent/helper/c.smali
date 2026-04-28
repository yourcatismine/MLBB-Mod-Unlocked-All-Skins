.class public Lcom/bytedance/apm/agent/helper/c;
.super Ljava/lang/Object;
.source "PageShowCallback.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onPageShowHideAction(Ljava/lang/Object;Z)V
    .locals 3

    sget-boolean v0, Lcom/bytedance/apm/agent/v2/a;->sUiSwitch:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    instance-of v2, p0, Lcom/bytedance/apm/agent/helper/b;

    if-eqz v2, :cond_2

    check-cast p0, Lcom/bytedance/apm/agent/helper/b;

    invoke-interface {p0}, Lcom/bytedance/apm/agent/helper/b;->getMonitorLabel()Ljava/lang/String;

    move-result-object p0

    const-string v2, "label"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :cond_2
    :goto_1
    if-eqz p1, :cond_3

    const-string p0, "page_show"

    goto :goto_2

    :cond_3
    const-string p0, "page_hide"

    :goto_2
    if-eqz p1, :cond_4

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/internal/ApmDelegate;->getApmInitConfig()Lcom/bytedance/apm/config/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/config/c;->getTraceListener()Lcom/bytedance/apm/trace/a;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/internal/ApmDelegate;->getApmInitConfig()Lcom/bytedance/apm/config/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/config/c;->getTraceListener()Lcom/bytedance/apm/trace/a;

    move-result-object p1

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2}, Lcom/bytedance/apm/trace/a;->pageShow(Ljava/lang/String;Z)V

    :cond_4
    invoke-static {p0, v0, v1}, Lcom/bytedance/apm/agent/monitor/a;->monitorUIAction(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
