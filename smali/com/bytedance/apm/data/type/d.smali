.class public Lcom/bytedance/apm/data/type/d;
.super Ljava/lang/Object;
.source "ExceptionLogData.java"

# interfaces
.implements Lcom/bytedance/apm/data/b;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lorg/json/JSONObject;

.field private c:Z

.field private d:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/bytedance/apm/data/type/d;-><init>(Ljava/lang/String;Lorg/json/JSONObject;J)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/apm/data/type/d;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    iput-wide p3, p0, Lcom/bytedance/apm/data/type/d;->d:J

    return-void
.end method


# virtual methods
.method public crashTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/data/type/d;->d:J

    return-wide v0
.end method

.method public forceSample()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/data/type/d;->c:Z

    return-void
.end method

.method public getLogJson()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getSubTypeLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->a:Ljava/lang/String;

    return-object v0
.end method

.method public isSampled(Lorg/json/JSONObject;)Z
    .locals 0

    iget-boolean p1, p0, Lcom/bytedance/apm/data/type/d;->c:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/data/type/d;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/samplers/c;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public isSaveImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isUploadImmediately()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public packLog()Lorg/json/JSONObject;
    .locals 6

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    :try_start_0
    const-string v1, "timestamp"

    iget-wide v2, p0, Lcom/bytedance/apm/data/type/d;->d:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    const-string v1, "crash_time"

    iget-wide v2, p0, Lcom/bytedance/apm/data/type/d;->d:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    const-string v1, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    const-string v1, "process_name"

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    const-string v1, "log_type"

    iget-object v2, p0, Lcom/bytedance/apm/data/type/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    move-result-wide v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "app_launch_start_time"

    cmp-long v5, v0, v2

    if-gtz v5, :cond_0

    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v5, v0, v2

    if-eqz v5, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/c;->getAppLaunchStartTimestamp()J

    move-result-wide v1

    invoke-virtual {v0, v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm/c;->getStartId()J

    move-result-wide v1

    invoke-virtual {v0, v4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public supportFetch()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ExceptionLogData{eventType=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm/data/type/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', logJson="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/apm/data/type/d;->b:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", forceSampled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/bytedance/apm/data/type/d;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/bytedance/apm/data/type/d;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
