.class public Lcom/bytedance/crash/java/f;
.super Ljava/lang/Object;
.source "LaunchCrashUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isLaunchCrash(J)Z
    .locals 5

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x400

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    sub-long/2addr p0, v3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getLaunchCrashInterval()J

    move-result-wide v3

    cmp-long v0, p0, v3

    if-gtz v0, :cond_2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->isCurrentMiniAppProcess()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getMiniAppId()I

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    return v1
.end method
