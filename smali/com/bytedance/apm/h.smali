.class public Lcom/bytedance/apm/h;
.super Ljava/lang/Object;
.source "FluencyMonitorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/h$a;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-class v0, Lcom/bytedance/apm/config/h;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/h$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/h;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/h;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/h$a;->a()Lcom/bytedance/apm/h;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public init()V
    .locals 1

    const-class v0, Lcom/bytedance/apm/config/h;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    return-void
.end method

.method public updateConfig(Lcom/bytedance/apm/config/g;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->getSlowMethodDropThreshold()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/apm/block/k;->setEvilThresholdMs(J)V

    invoke-static {}, Lcom/bytedance/apm/block/g;->getInstance()Lcom/bytedance/apm/block/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/block/g;->onReady()V

    invoke-static {}, Lcom/bytedance/apm/block/g;->getInstance()Lcom/bytedance/apm/block/g;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->getBlockMonitorMode()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/apm/block/g;->onRefresh(IZ)V

    invoke-static {p1}, Lcom/bytedance/apm/j;->notify(Lcom/bytedance/apm/config/g;)V

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->isDropSlowMethodSwitch()Z

    move-result v0

    invoke-virtual {p1}, Lcom/bytedance/apm/config/g;->getSlowMethodDropThreshold()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/block/f;->notify(ZJ)V

    return-void
.end method
