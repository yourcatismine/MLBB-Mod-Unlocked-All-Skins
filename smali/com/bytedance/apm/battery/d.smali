.class public Lcom/bytedance/apm/battery/d;
.super Ljava/lang/Object;
.source "BatteryWidget.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init()V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/apm/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/battery/c;

    invoke-direct {v0}, Lcom/bytedance/apm/battery/c;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/c;->init()V

    invoke-static {}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->getInstance()Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->init()V

    :cond_0
    new-instance v0, Lcom/bytedance/apm/battery/b;

    invoke-direct {v0}, Lcom/bytedance/apm/battery/b;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/b;->init()V

    invoke-static {}, Lcom/bytedance/apm/battery/a;->getInstance()Lcom/bytedance/apm/battery/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/battery/a;->init()V

    return-void
.end method
