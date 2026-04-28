.class public final Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;
.super Landroid/content/BroadcastReceiver;
.source "BatteryAgent.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/perfsight/BatteryAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/BatteryAgent$BatteryReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)V",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
        "perfsight_battery_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public final synthetic a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;


# direct methods
.method public constructor <init>(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-static {v0, p2}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$ifCharged(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Landroid/content/Intent;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-static {p2, v0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$setCharged$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Z)V

    iget-object p2, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-static {p2, p1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$unregister(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Landroid/content/Context;)V

    :cond_0
    sget-object p1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-static {v1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$getTAG$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, p2, v2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isCharged: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-static {v2}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$isCharged$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v0

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    return-void
.end method
