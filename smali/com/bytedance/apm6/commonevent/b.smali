.class public Lcom/bytedance/apm6/commonevent/b;
.super Ljava/lang/Object;
.source "CommonEventDeliverer.java"


# static fields
.field private static final a:I = 0x3e8

.field private static volatile b:Lcom/bytedance/apm6/commonevent/config/a;

.field private static volatile c:Z

.field private static d:Lcom/bytedance/apm6/util/cache/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/apm6/util/cache/a<",
            "Lcom/bytedance/apm6/monitor/c;",
            ">;"
        }
    .end annotation
.end field

.field private static e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm6/util/cache/a;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Lcom/bytedance/apm6/util/cache/a;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm6/commonevent/b;->d:Lcom/bytedance/apm6/util/cache/a;

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/apm6/commonevent/b;->e:Z

    new-instance v1, Lcom/bytedance/apm6/commonevent/b$1;

    invoke-direct {v1}, Lcom/bytedance/apm6/commonevent/b$1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/cache/a;->setEvictListener(Lcom/bytedance/apm6/util/cache/a$a;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm6/commonevent/b;->e:Z

    return v0
.end method

.method private static declared-synchronized b()V
    .locals 2

    const-class v0, Lcom/bytedance/apm6/commonevent/b;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/apm6/commonevent/b;->c:Z

    if-nez v1, :cond_0

    const-class v1, Lcom/bytedance/apm6/commonevent/config/b;

    invoke-static {v1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/commonevent/config/b;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/bytedance/apm6/commonevent/config/b;->getConfig()Lcom/bytedance/apm6/commonevent/config/a;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/apm6/commonevent/b;->updateConfig(Lcom/bytedance/apm6/commonevent/config/a;)V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/apm6/commonevent/b;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static monitorCommonLog(Lcom/bytedance/apm6/commonevent/model/b;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/commonevent/b;->b:Lcom/bytedance/apm6/commonevent/config/a;

    const-string v1, "APM-CommonEvent"

    if-nez v0, :cond_2

    sget-object v0, Lcom/bytedance/apm6/commonevent/b;->d:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v0, p0}, Lcom/bytedance/apm6/util/cache/a;->push(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Cached CommonLog: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/commonevent/b;->b()V

    return-void

    :cond_2
    sget-object v0, Lcom/bytedance/apm6/commonevent/b;->b:Lcom/bytedance/apm6/commonevent/config/a;

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/b;->getLogType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/apm6/commonevent/config/a;->isSampledLogType(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/b;->getLogType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/b;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/doctor/b;->onReceivedEvent(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Sampled CommonLog:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    invoke-static {p0}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/b;->getLogType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/b;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/doctor/b;->onReceivedEvent(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "UnSampled CommonLog:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static monitorCommonLog(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "APM-CommonEvent"

    const-string p1, "logType must be not empty"

    invoke-static {p0, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    new-instance v0, Lcom/bytedance/apm6/commonevent/model/b;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/apm6/commonevent/model/b;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {v0}, Lcom/bytedance/apm6/commonevent/b;->monitorCommonLog(Lcom/bytedance/apm6/commonevent/model/b;)V

    return-void
.end method

.method public static monitorDuration(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 8

    new-instance v7, Lcom/bytedance/apm6/commonevent/model/a;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm6/commonevent/model/a;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v7}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Lcom/bytedance/apm6/commonevent/model/a;)V

    return-void
.end method

.method public static monitorEvent(Lcom/bytedance/apm6/commonevent/model/a;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/commonevent/b;->b:Lcom/bytedance/apm6/commonevent/config/a;

    const-string v1, "APM-CommonEvent"

    if-nez v0, :cond_2

    sget-object v0, Lcom/bytedance/apm6/commonevent/b;->d:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {v0, p0}, Lcom/bytedance/apm6/util/cache/a;->push(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "cached CommonEvent:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/commonevent/b;->b()V

    return-void

    :cond_2
    sget-object v0, Lcom/bytedance/apm6/commonevent/b;->b:Lcom/bytedance/apm6/commonevent/config/a;

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getServiceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/apm6/commonevent/config/a;->isSampledService(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getLogType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/doctor/b;->onReceivedEvent(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    :cond_3
    invoke-static {p0}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Sampled CommonEvent:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "UnSampled CommonEvent:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->getLogType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/a;->toJsonObject()Lorg/json/JSONObject;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/bytedance/apm/doctor/b;->onReceivedEvent(Ljava/lang/String;Lorg/json/JSONObject;Z)V

    :cond_6
    :goto_0
    return-void
.end method

.method public static monitorEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 8

    new-instance v7, Lcom/bytedance/apm6/commonevent/model/a;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm6/commonevent/model/a;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v7}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Lcom/bytedance/apm6/commonevent/model/a;)V

    return-void
.end method

.method public static monitorEvent(Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2, p3}, Lcom/bytedance/apm6/commonevent/b;->monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static monitorLegacyEvent(Lcom/bytedance/apm6/commonevent/model/c;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    return-void
.end method

.method public static monitorStatusAndDuration(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 8

    new-instance v7, Lcom/bytedance/apm6/commonevent/model/a;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/apm6/commonevent/model/a;-><init>(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {v7}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Lcom/bytedance/apm6/commonevent/model/a;)V

    return-void
.end method

.method public static monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    const/4 v2, 0x0

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static monitorStatusRate(Ljava/lang/String;ILorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0, p2}, Lcom/bytedance/apm6/commonevent/b;->monitorStatusAndEvent(Ljava/lang/String;ILorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static monitorTrace(Lcom/bytedance/apm6/commonevent/model/d;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "trace_data:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm6/commonevent/model/d;->toJsonObject()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CommonEvent"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-static {p0}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    return-void
.end method

.method public static declared-synchronized setReportFullException(Z)V
    .locals 1

    const-class v0, Lcom/bytedance/apm6/commonevent/b;

    monitor-enter v0

    :try_start_0
    sput-boolean p0, Lcom/bytedance/apm6/commonevent/b;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized updateConfig(Lcom/bytedance/apm6/commonevent/config/a;)V
    .locals 4

    const-string v0, "updateConfig "

    const-class v1, Lcom/bytedance/apm6/commonevent/b;

    monitor-enter v1

    if-eqz p0, :cond_5

    :try_start_0
    sget-object v2, Lcom/bytedance/apm6/commonevent/b;->b:Lcom/bytedance/apm6/commonevent/config/a;

    if-ne v2, p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "APM-CommonEvent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    sput-object p0, Lcom/bytedance/apm6/commonevent/b;->b:Lcom/bytedance/apm6/commonevent/config/a;

    :cond_2
    :goto_0
    sget-object p0, Lcom/bytedance/apm6/commonevent/b;->d:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {p0}, Lcom/bytedance/apm6/util/cache/a;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    sget-object p0, Lcom/bytedance/apm6/commonevent/b;->d:Lcom/bytedance/apm6/util/cache/a;

    invoke-virtual {p0}, Lcom/bytedance/apm6/util/cache/a;->pop()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/apm6/monitor/c;

    instance-of v0, p0, Lcom/bytedance/apm6/commonevent/model/a;

    if-eqz v0, :cond_3

    check-cast p0, Lcom/bytedance/apm6/commonevent/model/a;

    invoke-static {p0}, Lcom/bytedance/apm6/commonevent/b;->monitorEvent(Lcom/bytedance/apm6/commonevent/model/a;)V

    goto :goto_0

    :cond_3
    instance-of v0, p0, Lcom/bytedance/apm6/commonevent/model/b;

    if-eqz v0, :cond_2

    check-cast p0, Lcom/bytedance/apm6/commonevent/model/b;

    invoke-static {p0}, Lcom/bytedance/apm6/commonevent/b;->monitorCommonLog(Lcom/bytedance/apm6/commonevent/model/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_4
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_5
    :goto_1
    monitor-exit v1

    return-void
.end method
