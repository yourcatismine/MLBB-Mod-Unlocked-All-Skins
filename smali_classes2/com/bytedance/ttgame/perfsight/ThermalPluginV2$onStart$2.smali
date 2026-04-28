.class public final Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$onStart$2;
.super Ljava/lang/Object;
.source "ThermalPluginV2.kt"

# interfaces
.implements Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u000cH\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/bytedance/ttgame/perfsight/ThermalPluginV2$onStart$2",
        "Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;",
        "notifyFrequency",
        "",
        "gameturboFrequency",
        "",
        "originFrequency",
        "notifyTemperature",
        "temperature",
        "",
        "onSuccess",
        "success",
        "",
        "perfsight_thermal_release"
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
.field final synthetic this$0:Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$onStart$2;->this$0:Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyFrequency(II)V
    .locals 0

    iget-object p2, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$onStart$2;->this$0:Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;

    invoke-static {p2, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->access$scaleByGameTurbo(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V

    return-void
.end method

.method public notifyTemperature(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Z)V
    .locals 0

    return-void
.end method
