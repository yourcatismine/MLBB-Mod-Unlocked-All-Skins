.class public Lcom/bytedance/crash/runtime/task/c;
.super Lcom/bytedance/crash/runtime/task/a;
.source "DeviceIdTask.java"


# direct methods
.method public constructor <init>(Landroid/os/Handler;JJ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/bytedance/crash/runtime/task/a;-><init>(Landroid/os/Handler;JJ)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getHandler()Landroid/os/Handler;
    .locals 1

    invoke-super {p0}, Lcom/bytedance/crash/runtime/task/a;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public run()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/r;->isDidSet()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/runtime/r;->setDeviceId(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[DeviceIdTask] did is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/task/c;->a()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/runtime/task/c;->a(J)V

    const-string v0, "[DeviceIdTask] did is null, continue check."

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method
