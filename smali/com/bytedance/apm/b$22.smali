.class final Lcom/bytedance/apm/b$22;
.super Ljava/lang/Object;
.source "ApmAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/b;->startCollectCurrent(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/b$22;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->getInstance()Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/b$22;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->startSceneMonitor(Ljava/lang/String;)V

    return-void
.end method
