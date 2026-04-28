.class public Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BatteryEnergyCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/battery/BatteryEnergyCollector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PowerConnectionReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bytedance/apm/battery/BatteryEnergyCollector;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;->this$0:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    const-string p1, "status"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget-object p2, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;->this$0:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    invoke-static {p2, p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;Z)Z

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;->this$0:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->e(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;->this$0:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->b(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;->this$0:Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    invoke-static {p2}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    monitor-exit p1

    goto :goto_2

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2

    :cond_2
    :goto_2
    return-void
.end method
