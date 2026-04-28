.class Lcom/bytedance/crash/runtime/assembly/f;
.super Lcom/bytedance/crash/runtime/assembly/b;
.source "NativeCrashAssembly.java"


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/bytedance/crash/runtime/assembly/b;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    return-void
.end method


# virtual methods
.method public assemblyCrashBodyInner(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/bytedance/crash/runtime/assembly/b;->assemblyCrashBodyInner(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object p2

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->addRuntimeHeader(Lcom/bytedance/crash/entity/Header;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->setDeviceId()V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->setUserId()V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/bytedance/crash/runtime/assembly/f;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->createHeader(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->expandCommonParams()Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/f;->a:Lcom/bytedance/crash/CrashType;

    invoke-static {p2, p1, v0}, Lcom/bytedance/crash/util/aa;->packUniqueKey(Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/entity/Header;Lcom/bytedance/crash/CrashType;)V

    :goto_0
    return-object p2
.end method

.method protected b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public priorCount()I
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->priorCount()I

    move-result v0

    return v0
.end method
