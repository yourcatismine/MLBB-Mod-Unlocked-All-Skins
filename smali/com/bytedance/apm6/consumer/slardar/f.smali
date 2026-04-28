.class public Lcom/bytedance/apm6/consumer/slardar/f;
.super Ljava/lang/Object;
.source "SlardarHandler.java"

# interfaces
.implements Lcom/bytedance/apm6/monitor/d;


# static fields
.field private static volatile a:Lcom/bytedance/apm6/consumer/slardar/f;


# instance fields
.field private b:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

.field private c:Lcom/bytedance/apm6/consumer/slardar/config/a;

.field private volatile d:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/f;

    invoke-direct {v0}, Lcom/bytedance/apm6/consumer/slardar/f;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/consumer/slardar/f;->a:Lcom/bytedance/apm6/consumer/slardar/f;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/f;->d:Z

    return-void
.end method

.method private declared-synchronized a()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/f;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v1, "Initializing SlardarHandler..."

    invoke-static {v0, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/bytedance/apm/logging/a;->getInnerLogger()Lcom/bytedance/apm/logging/c;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v2, "ensureInited"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/apm/logging/c;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/b;->getInstance()Lcom/bytedance/apm6/consumer/slardar/header/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/header/b;->init()V

    const-class v0, Lcom/bytedance/apm6/consumer/slardar/config/b;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/consumer/slardar/config/b;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/bytedance/apm6/consumer/slardar/config/b;->getConfig()Lcom/bytedance/apm6/consumer/slardar/config/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/consumer/slardar/f;->setSlardarHandlerConfig(Lcom/bytedance/apm6/consumer/slardar/config/a;)V

    :cond_3
    new-instance v0, Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/header/d;->getUniqueHeaderId()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getPersistentFile()Ljava/io/File;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/c;->getFlushDirectory()Ljava/io/File;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;-><init>(JLjava/io/File;Ljava/io/File;)V

    iput-object v0, p0, Lcom/bytedance/apm6/consumer/slardar/f;->b:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/f;->b:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/consumer/slardar/d;->setPersistentBuffer(Lcom/bytedance/apm6/consumer/slardar/persistent/c;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->addStrategy(Lcom/bytedance/apm6/consumer/slardar/weedout/d;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->addStrategy(Lcom/bytedance/apm6/consumer/slardar/weedout/d;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->init()V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/d;->init()V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/send/d;->init()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/f;->d:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 7

    const-string v0, "sid"

    const-string v1, "network_type"

    const-string v2, "timestamp"

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getSessionId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "session_id"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getSessionId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/common/utility/l;->getNetworkTypeFast(Landroid/content/Context;)Lcom/bytedance/common/utility/l$b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/common/utility/l$b;->getValue()I

    move-result v4

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lcom/bytedance/common/utility/l$b;->is2G()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v3}, Lcom/bytedance/common/utility/l$b;->is3GOrHigher()Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getContext()Landroid/app/Application;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm6/util/h;->getMobileNetworkType(Landroid/content/Context;)I

    move-result v1

    const/16 v3, -0x2710

    if-eq v1, v3, :cond_2

    const-string v3, "network_type_code"

    invoke-virtual {p1, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gtz v1, :cond_4

    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_4
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getStartId()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_5
    const-string v0, "process_name"

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p2, :cond_6

    const-string p2, "seq_no"

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/e;->getInstance()Lcom/bytedance/apm6/consumer/slardar/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/consumer/slardar/e;->next()J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object p2, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    const-string v0, "addExtension"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_6
    :goto_0
    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/consumer/slardar/f;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/consumer/slardar/f;->a:Lcom/bytedance/apm6/consumer/slardar/f;

    return-object v0
.end method


# virtual methods
.method public handle(Lcom/bytedance/apm6/monitor/c;)V
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/apm6/consumer/slardar/f;->d:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm6/consumer/slardar/f;->a()V

    :cond_0
    invoke-interface {p1}, Lcom/bytedance/apm6/monitor/c;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->EXCEPTION_TYPE:Ljava/util/List;

    invoke-interface {p1}, Lcom/bytedance/apm6/monitor/c;->getLogType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    const-string v1, "tracing"

    invoke-interface {p1}, Lcom/bytedance/apm6/monitor/c;->getLogType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/bytedance/apm6/consumer/slardar/f;->a(Lorg/json/JSONObject;Z)V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/apm6/consumer/slardar/f;->a(Lorg/json/JSONObject;Z)V

    :goto_1
    iget-object v1, p0, Lcom/bytedance/apm6/consumer/slardar/f;->b:Lcom/bytedance/apm6/consumer/slardar/persistent/c;

    invoke-virtual {v1, v0}, Lcom/bytedance/apm6/consumer/slardar/persistent/c;->push(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Lcom/bytedance/apm6/monitor/c;->getLogType()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0, v2}, Lcom/bytedance/apm/doctor/b;->onReceivedEvent(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    :cond_3
    return-void
.end method

.method public declared-synchronized setSlardarHandlerConfig(Lcom/bytedance/apm6/consumer/slardar/config/a;)V
    .locals 4

    const-string v0, "setSlardarHandlerConfig:"

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm6/consumer/slardar/f;->c:Lcom/bytedance/apm6/consumer/slardar/config/a;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/send/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/send/c;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bytedance/apm6/consumer/slardar/send/c;->updateConfig(Lcom/bytedance/apm6/consumer/slardar/config/a;)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getReportInterval()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/apm6/consumer/slardar/d;->setLoopInterval(J)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/d;->getInstance()Lcom/bytedance/apm6/consumer/slardar/d;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getOnceReportMaxSizeBytes()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/apm6/consumer/slardar/d;->setOnceReportMaxSizeBytes(J)V

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getMaxSizeMB()I

    move-result v2

    invoke-virtual {p1}, Lcom/bytedance/apm6/consumer/slardar/config/a;->getKeepDays()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->setWeedOutConfig(II)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/bytedance/apm6/consumer/slardar/b;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
