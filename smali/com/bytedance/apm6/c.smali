.class Lcom/bytedance/apm6/c;
.super Lcom/bytedance/apm6/hub/config/f;
.source "DefaultMemoryConfigService.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/hub/config/f;-><init>()V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/memory/config/a;
    .locals 2

    invoke-super {p0}, Lcom/bytedance/apm6/hub/config/f;->getConfig()Lcom/bytedance/apm6/memory/config/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/c;->isDeviceInfoOnPerfDataEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/memory/config/a;->setRealTimeMemEnable(Z)V

    invoke-static {}, Lcom/bytedance/apm/c;->isStopWhenBackground()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/memory/config/a;->setStopWhenBackground(Z)V

    :cond_0
    return-object v0
.end method
