.class public Lcom/bytedance/tracing/internal/d;
.super Ljava/lang/Object;
.source "TraceSettings.java"

# interfaces
.implements Lcom/bytedance/services/slardar/config/a;


# static fields
.field private static volatile e:Lcom/bytedance/tracing/internal/d;


# instance fields
.field private a:Z

.field private b:Z

.field private c:Lorg/json/JSONObject;

.field private d:Lorg/json/JSONObject;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/tracing/internal/d;->b:Z

    return-void
.end method

.method public static getInstance()Lcom/bytedance/tracing/internal/d;
    .locals 3

    sget-object v0, Lcom/bytedance/tracing/internal/d;->e:Lcom/bytedance/tracing/internal/d;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/tracing/internal/d;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/tracing/internal/d;->e:Lcom/bytedance/tracing/internal/d;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/tracing/internal/d;

    invoke-direct {v1}, Lcom/bytedance/tracing/internal/d;-><init>()V

    sput-object v1, Lcom/bytedance/tracing/internal/d;->e:Lcom/bytedance/tracing/internal/d;

    const-class v1, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v1}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/services/slardar/config/IConfigManager;

    sget-object v2, Lcom/bytedance/tracing/internal/d;->e:Lcom/bytedance/tracing/internal/d;

    invoke-interface {v1, v2}, Lcom/bytedance/services/slardar/config/IConfigManager;->registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/tracing/internal/d;->e:Lcom/bytedance/tracing/internal/d;

    return-object v0
.end method


# virtual methods
.method public getSampleRate(Ljava/lang/String;)D
    .locals 5

    iget-object v0, p0, Lcom/bytedance/tracing/internal/d;->c:Lorg/json/JSONObject;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result p1

    if-eqz p1, :cond_1

    return-wide v1

    :cond_1
    return-wide v3
.end method

.method public isErrorOrSampleHit(ZLjava/lang/String;)I
    .locals 8

    iget-boolean v0, p0, Lcom/bytedance/tracing/internal/d;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-wide/16 v2, 0x0

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/tracing/internal/d;->d:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    cmpl-double p1, v6, v2

    if-lez p1, :cond_2

    :cond_1
    const/16 v1, 0x10

    :cond_2
    iget-object p1, p0, Lcom/bytedance/tracing/internal/d;->c:Lorg/json/JSONObject;

    if-eqz p1, :cond_3

    invoke-virtual {p1, p2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p1

    cmpl-double v0, p1, v2

    if-lez v0, :cond_3

    or-int/lit8 v1, v1, 0x1

    :cond_3
    return v1
.end method

.method public onReady()V
    .locals 0

    return-void
.end method

.method public onRefresh(Lorg/json/JSONObject;Z)V
    .locals 2

    const-string p2, "tracing"

    const-string v0, "enable_open"

    const/4 v1, 0x1

    invoke-static {p1, p2, v0, v1}, Lcom/bytedance/apm/util/l;->optBoolean(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/tracing/internal/d;->b:Z

    iget-boolean v0, p0, Lcom/bytedance/tracing/internal/d;->a:Z

    if-nez v0, :cond_0

    const-string v0, "allow_service_list"

    invoke-static {p1, p2, v0}, Lcom/bytedance/apm/util/l;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/tracing/internal/d;->c:Lorg/json/JSONObject;

    const-string v0, "allow_error_list"

    invoke-static {p1, p2, v0}, Lcom/bytedance/apm/util/l;->optJSONObject(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/tracing/internal/d;->d:Lorg/json/JSONObject;

    iput-boolean v1, p0, Lcom/bytedance/tracing/internal/d;->a:Z

    :cond_0
    return-void
.end method
