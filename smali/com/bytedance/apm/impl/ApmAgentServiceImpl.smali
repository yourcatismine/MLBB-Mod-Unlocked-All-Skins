.class public Lcom/bytedance/apm/impl/ApmAgentServiceImpl;
.super Ljava/lang/Object;
.source "ApmAgentServiceImpl.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IApmAgent;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/apm/b;->monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/bytedance/apm/b;->monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorEvent(Lcom/bytedance/services/apm/api/c;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/config/f;->builder()Lcom/bytedance/apm/config/f$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/c;->getServiceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/f$a;->setServiceName(Ljava/lang/String;)Lcom/bytedance/apm/config/f$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/c;->getStatus()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/f$a;->setStatus(I)Lcom/bytedance/apm/config/f$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/c;->getCategory()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/f$a;->setCategory(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/f$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/c;->getMetric()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/f$a;->setMetric(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/f$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/c;->getExtraLog()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/config/f$a;->setExtraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/config/f$a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/services/apm/api/c;->isUploadImmediate()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/bytedance/apm/config/f$a;->isUploadImmediate(Z)Lcom/bytedance/apm/config/f$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/config/f$a;->build()Lcom/bytedance/apm/config/f;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/apm/b;->monitorEvent(Lcom/bytedance/apm/config/f;)V

    return-void
.end method

.method public monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/apm/b;->monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorExceptionLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/apm/b;->monitorExceptionLog(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/apm/b;->monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2, p3, p4}, Lcom/bytedance/apm/b;->monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/bytedance/apm/b;->monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V

    return-void
.end method

.method public reportLegacyMonitorLog(Landroid/content/Context;JJZ)V
    .locals 6

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    move-wide v1, p2

    move-wide v3, p4

    move v5, p6

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm/b;->reportLegacyMonitorLog(Landroid/content/Context;JJZ)V

    return-void
.end method
