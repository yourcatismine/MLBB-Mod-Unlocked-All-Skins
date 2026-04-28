.class public Lcom/bytedance/apm/data/type/f;
.super Ljava/lang/Object;
.source "PerfData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field public extraStatus:Lorg/json/JSONObject;

.field public extraValues:Lorg/json/JSONObject;

.field public filters:Lorg/json/JSONObject;

.field public forceReport:Z

.field public isSaveImmediately:Z

.field public logExtr:Lorg/json/JSONObject;

.field public metricName:Ljava/lang/String;

.field public serviceName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 7

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/data/type/f;->metricName:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/bytedance/apm/data/type/f;->forceReport:Z

    iput-object p4, p0, Lcom/bytedance/apm/data/type/f;->extraValues:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    iput-object p6, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 7

    const-string v2, ""

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;ZLorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method


# virtual methods
.method public appendFilters(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->filters:Lorg/json/JSONObject;

    return-object p0
.end method

.method public extraLog(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    return-object p0
.end method

.method public extraStatus(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    return-object p0
.end method

.method public extraValues(Lorg/json/JSONObject;)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->extraValues:Lorg/json/JSONObject;

    return-object p0
.end method

.method public forceReport(Z)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/data/type/f;->forceReport:Z

    return-object p0
.end method

.method public getMetricName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->metricName:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    return-object v0
.end method

.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    const-string v0, "performance_monitor"

    return-object v0
.end method

.method public isAddDeviceInfo()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    const-string v1, "memory"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 4

    const-string v0, "fps"

    iget-object v1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_9

    const-string v0, "fps_drop"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "temperature"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result p1

    goto/16 :goto_2

    :cond_1
    const-string v0, "battery"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    :goto_0
    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    const-string v0, "start"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/data/type/f;->metricName:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getMetricSwitch(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 p1, 0x0

    goto :goto_2

    :cond_5
    const-string v0, "start_trace"

    iget-object v3, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz p1, :cond_7

    const-string v0, "enable_perf_data_collect"

    invoke-static {v0}, Lcom/bytedance/apm/samplers/c;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "perf_data"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_6
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/apm/samplers/c;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "trace"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_7

    const-string v0, "spans"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :cond_7
    iget-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p1

    goto :goto_2

    :cond_8
    iget-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfAllowSwitch(Ljava/lang/String;)Z

    move-result p1

    goto :goto_2

    :cond_9
    :goto_1
    iget-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->metricName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/bytedance/apm/samplers/c;->getPerfFpsAllowSwitch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    :goto_2
    iget-boolean v0, p0, Lcom/bytedance/apm/data/type/f;->forceReport:Z

    if-nez v0, :cond_a

    if-eqz p1, :cond_b

    :cond_a
    const/4 v1, 0x1

    :cond_b
    return v1
.end method

.method public isSaveImmediately()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/data/type/f;->isSaveImmediately:Z

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public metricName(Ljava/lang/String;)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->metricName:Ljava/lang/String;

    return-object p0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    const-string v1, "log_type"

    const-string v2, "performance_monitor"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    const-string v1, "service"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->extraValues:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bytedance/apm/util/l;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    const-string v1, "extra_values"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/f;->extraValues:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string v0, "start"

    iget-object v1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "from"

    iget-object v1, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    const-string v2, "monitor-plugin"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    const-string v1, "start_mode"

    invoke-static {}, Lcom/bytedance/apm/c;->getLaunchMode()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bytedance/apm/util/l;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    const-string v1, "extra_status"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/f;->extraStatus:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->filters:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bytedance/apm/util/l;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;

    const-string v1, "filters"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/f;->filters:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5
    iget-object v0, p0, Lcom/bytedance/apm/data/type/f;->logExtr:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public serviceName(Ljava/lang/String;)Lcom/bytedance/apm/data/type/f;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/data/type/f;->serviceName:Ljava/lang/String;

    return-object p0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
