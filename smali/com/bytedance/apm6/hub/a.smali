.class public Lcom/bytedance/apm6/hub/a;
.super Ljava/lang/Object;
.source "Apm.java"


# static fields
.field private static final a:Ljava/lang/String; = "APM-Hub"

.field private static volatile b:Z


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

.method private static a()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->getInstance()Lcom/bytedance/apm6/consumer/slardar/weedout/c;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/a$10;

    invoke-direct {v1}, Lcom/bytedance/apm6/hub/a$10;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/consumer/slardar/weedout/c;->register(Lcom/bytedance/apm6/consumer/slardar/weedout/b;)V

    return-void
.end method

.method public static declared-synchronized init(Lcom/bytedance/apm6/hub/b;)V
    .locals 5

    const-string v0, "APM init start in process "

    const-class v1, Lcom/bytedance/apm6/hub/a;

    monitor-enter v1

    :try_start_0
    sget-boolean v2, Lcom/bytedance/apm6/hub/a;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    monitor-exit v1

    return-void

    :cond_0
    const/4 v2, 0x1

    :try_start_1
    sput-boolean v2, Lcom/bytedance/apm6/hub/a;->b:Z

    invoke-static {p0}, Lcom/bytedance/apm6/foundation/context/a;->setApmContextAdapter(Lcom/bytedance/apm6/foundation/context/b;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/bytedance/apm6/foundation/context/a;->setStartId(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/bytedance/apm6/foundation/context/a;->setInitTimeStamp(J)V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "APM-Hub"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/b;->getProcessName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    new-instance v0, Lcom/bytedance/apm6/foundation/safety/c;

    invoke-direct {v0}, Lcom/bytedance/apm6/foundation/safety/c;-><init>()V

    invoke-static {v0}, Lcom/bytedance/apm6/util/log/b;->setLoggerImpl(Lcom/bytedance/apm6/util/log/a;)V

    const-class v0, Lcom/bytedance/services/apm/api/IHttpService;

    new-instance v2, Lcom/bytedance/apm6/hub/a$1;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$1;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/consumer/slardar/config/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$11;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$11;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/commonevent/config/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$12;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$12;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/cpu/config/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$13;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$13;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm/config/h;

    new-instance v2, Lcom/bytedance/apm6/hub/a$14;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$14;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/service/lifecycle/a;

    new-instance v2, Lcom/bytedance/apm6/hub/a$15;

    invoke-direct {v2}, Lcom/bytedance/apm6/hub/a$15;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/services/apm/api/e;

    new-instance v2, Lcom/bytedance/apm6/hub/a$16;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$16;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/service/encrypt/a;

    new-instance v2, Lcom/bytedance/apm6/hub/a$17;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$17;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/service/perf/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$18;

    invoke-direct {v2}, Lcom/bytedance/apm6/hub/a$18;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    new-instance v0, Lcom/bytedance/apm6/foundation/a;

    invoke-direct {v0}, Lcom/bytedance/apm6/foundation/a;-><init>()V

    const-class v0, Lcom/bytedance/apm6/memory/config/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$2;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$2;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/memory/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$3;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$3;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/service/device/a;

    new-instance v2, Lcom/bytedance/apm6/hub/a$4;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$4;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/disk/config/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$5;

    invoke-direct {v2}, Lcom/bytedance/apm6/hub/a$5;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/service/perf/a;

    new-instance v2, Lcom/bytedance/apm6/hub/a$6;

    invoke-direct {v2}, Lcom/bytedance/apm6/hub/a$6;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/consumer/slardar/h;

    new-instance v2, Lcom/bytedance/apm6/hub/a$7;

    invoke-direct {v2, p0}, Lcom/bytedance/apm6/hub/a$7;-><init>(Lcom/bytedance/apm6/hub/b;)V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    const-class v0, Lcom/bytedance/apm6/fd/config/b;

    new-instance v2, Lcom/bytedance/apm6/hub/a$8;

    invoke-direct {v2}, Lcom/bytedance/apm6/hub/a$8;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/apm6/service/d;->registerService(Ljava/lang/Class;Lcom/bytedance/apm6/service/b;)V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v2, Lcom/bytedance/apm6/hub/a$9;

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/b;->h()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Lcom/bytedance/apm6/hub/a$9;-><init>(J)V

    invoke-virtual {v0, v2}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    invoke-static {}, Lcom/bytedance/apm6/hub/a;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0
.end method
