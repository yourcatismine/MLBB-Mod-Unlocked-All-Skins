.class final Lcom/bytedance/apm6/hub/a$9;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "Apm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/hub/a;->init(Lcom/bytedance/apm6/hub/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/util/timetask/a;-><init>(J)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm6/consumer/slardar/f;->getInstance()Lcom/bytedance/apm6/consumer/slardar/f;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm6/monitor/b;->registerHandler(Lcom/bytedance/apm6/monitor/d;)V

    invoke-static {}, Lcom/bytedance/apm6/memory/c;->getInstance()Lcom/bytedance/apm6/memory/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/memory/c;->init()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm6/disk/c;->getInstance()Lcom/bytedance/apm6/disk/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/disk/c;->init()V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/cpu/collect/b;->init()V

    invoke-static {}, Lcom/bytedance/apm/h;->getInstance()Lcom/bytedance/apm/h;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/h;->init()V

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/launch/g;->init()V

    invoke-static {}, Lcom/bytedance/apm/trace/b;->getTraceStartTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/c;->setAppLaunchStartTimestamp(J)V

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/bytedance/apm6/fd/c;->getInstance()Lcom/bytedance/apm6/fd/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/fd/c;->init()V

    :cond_2
    return-void
.end method
