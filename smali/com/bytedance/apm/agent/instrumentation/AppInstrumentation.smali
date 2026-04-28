.class public Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;
.super Ljava/lang/Object;
.source "AppInstrumentation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppInstrumentation"

.field private static attachBaseContextEndTime:J

.field private static attachBaseContextStartTime:J

.field private static constructorEndTime:J

.field private static constructorStartTime:J

.field private static isValid:Z

.field private static launcherActivityCreateEndTime:J

.field private static launcherActivityCreateStartTime:J

.field private static launcherActivityName:Ljava/lang/String;

.field private static launcherActivityOnWindowFocusChangedTime:J

.field private static launcherActivityResumeEndTime:J

.field private static launcherActivityResumeStartTime:J

.field private static onCreateEndTime:J

.field private static onCreateStartTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachBaseContextEnd()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->attachBaseContextEndTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->attachBaseContextEndTime:J

    :cond_0
    return-void
.end method

.method public static attachBaseContextStart()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->attachBaseContextStartTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->attachBaseContextStartTime:J

    :cond_0
    return-void
.end method

.method public static initEnd()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorEndTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorEndTime:J

    :cond_0
    return-void
.end method

.method public static initStart()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorStartTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorStartTime:J

    :cond_0
    return-void
.end method

.method public static launcherActivityOnCreateEnd()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateEndTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    sget-boolean v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->isValid:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateEndTime:J

    :cond_0
    return-void
.end method

.method public static launcherActivityOnCreateStart(Ljava/lang/String;)V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateStartTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateStartTime:J

    sget-wide v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateEndTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x320

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->isValid:Z

    sput-object p0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityName:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public static launcherActivityOnResumeEnd()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeEndTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    sget-boolean v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->isValid:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeEndTime:J

    :cond_0
    return-void
.end method

.method public static launcherActivityOnResumeStart(Ljava/lang/String;)V
    .locals 4

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeStartTime:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    sget-boolean p0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->isValid:Z

    if-eqz p0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeStartTime:J

    :cond_0
    return-void
.end method

.method public static launcherActivityOnWindowFocusChangedEnd()V
    .locals 0

    return-void
.end method

.method public static launcherActivityOnWindowFocusChangedStart(Ljava/lang/String;)V
    .locals 12

    const-string p0, "launcher_activity_onResume#"

    const-string v0, "launcher_activity_onCreate#"

    const-string v1, "app_to_first_activity_windowfocus#"

    sget-wide v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnWindowFocusChangedTime:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    sget-wide v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateStartTime:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    sget-boolean v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->isValid:Z

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityOnWindowFocusChangedTime:J

    sget-wide v6, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorStartTime:J

    sub-long/2addr v2, v6

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    const-wide/16 v6, 0x3a98

    cmp-long v8, v2, v6

    if-gez v8, :cond_0

    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "application_constructor"

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorEndTime:J

    sget-wide v10, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorStartTime:J

    sub-long/2addr v8, v10

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "application_attachBaseContext"

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->attachBaseContextEndTime:J

    sget-wide v10, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->attachBaseContextStartTime:J

    sub-long/2addr v8, v10

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "application_onCreate"

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateEndTime:J

    sget-wide v10, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateStartTime:J

    sub-long/2addr v8, v10

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "launcher_activity_onCreate"

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateEndTime:J

    sget-wide v10, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateStartTime:J

    sub-long/2addr v8, v10

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "launcher_activity_onResume"

    sget-wide v8, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeEndTime:J

    sget-wide v10, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeStartTime:J

    sub-long/2addr v8, v10

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "app_to_first_activity_windowfocus"

    invoke-virtual {v6, v7, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityName:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-wide v1, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateEndTime:J

    sget-wide v7, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityCreateStartTime:J

    sub-long/2addr v1, v7

    invoke-virtual {v6, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeEndTime:J

    sget-wide v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeStartTime:J

    sub-long/2addr v0, v2

    invoke-virtual {v6, p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->constructorStartTime:J

    sget-wide v2, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->launcherActivityResumeEndTime:J

    invoke-static {v6, v0, v1, v2, v3}, Lcom/bytedance/apm/agent/monitor/a;->monitorStart(Lorg/json/JSONObject;JJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    sput-wide v4, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateStartTime:J

    const/4 p0, 0x0

    sput-boolean p0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->isValid:Z

    :cond_0
    return-void
.end method

.method public static onCreateEnd()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateEndTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateEndTime:J

    :cond_0
    return-void
.end method

.method public static onCreateStart()V
    .locals 5

    sget-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateStartTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/apm/agent/instrumentation/AppInstrumentation;->onCreateStartTime:J

    :cond_0
    return-void
.end method
