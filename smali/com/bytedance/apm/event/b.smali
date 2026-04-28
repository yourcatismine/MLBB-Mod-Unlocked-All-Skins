.class public Lcom/bytedance/apm/event/b;
.super Lcom/bytedance/apm6/perf/base/model/b;
.source "FpsEvent.java"


# static fields
.field private static final j:Ljava/lang/String; = "fps"

.field private static final k:Ljava/lang/String; = "fps"

.field private static final l:Ljava/lang/String; = "refresh_rate"


# instance fields
.field private m:F

.field private n:Ljava/lang/String;

.field private o:I

.field private p:Z


# direct methods
.method public constructor <init>(FLjava/lang/String;IZ)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/perf/base/model/b;-><init>()V

    iput p1, p0, Lcom/bytedance/apm/event/b;->m:F

    iput-object p2, p0, Lcom/bytedance/apm/event/b;->n:Ljava/lang/String;

    iput p3, p0, Lcom/bytedance/apm/event/b;->o:I

    iput-boolean p4, p0, Lcom/bytedance/apm/event/b;->p:Z

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1

    const-string v0, "fps"

    return-object v0
.end method

.method protected b()Lorg/json/JSONObject;
    .locals 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "fps"

    iget v2, p0, Lcom/bytedance/apm/event/b;->m:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected c()Lorg/json/JSONObject;
    .locals 3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "scene"

    iget-object v2, p0, Lcom/bytedance/apm/event/b;->n:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected getFilters()Lorg/json/JSONObject;
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "refresh_rate"

    iget v2, p0, Lcom/bytedance/apm/event/b;->o:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/apm/event/b;->p:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/bytedance/apm/event/b;->p:Z

    const-string v2, "device_max_refresh_rate"

    invoke-static {}, Lcom/bytedance/apm/util/j;->getDeviceMaxRefreshRate()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "refresh_rate_restricted"

    invoke-static {}, Lcom/bytedance/apm/util/j;->isUsingMaxRefreshRate()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
