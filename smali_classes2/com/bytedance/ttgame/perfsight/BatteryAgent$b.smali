.class public final Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;
.super Landroid/content/BroadcastReceiver;
.source "BatteryAgent.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/perfsight/BatteryAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/BatteryAgent$PowerReceiver;",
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

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;->a:Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    const-string v0, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p1, Lperfsight/ab/a;->a:Lperfsight/ab/a;

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lperfsight/ab/a;->a(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p2, p1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$setDozeMode$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Z)V

    goto :goto_0

    :cond_0
    const-string v0, "android.os.action.POWER_SAVE_MODE_CHANGED"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lperfsight/ab/a;->a:Lperfsight/ab/a;

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lperfsight/ab/a;->b(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p2, p1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->access$setPowerSave$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Z)V

    :cond_1
    :goto_0
    return-void
.end method
