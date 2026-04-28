.class Lcom/bytedance/crash/runtime/assembly/e;
.super Lcom/bytedance/crash/runtime/assembly/b;
.source "JavaCrashAssembly.java"


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;Z)V
    .locals 0

    if-eqz p4, :cond_0

    sget-object p4, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_0

    :cond_0
    sget-object p4, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_0
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/bytedance/crash/runtime/assembly/b;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    return-void
.end method


# virtual methods
.method public assemblyCrashBodyInner(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/bytedance/crash/runtime/assembly/b;->assemblyCrashBodyInner(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object p2

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->addOtherHeader(Lcom/bytedance/crash/entity/Header;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->addRuntimeHeader(Lcom/bytedance/crash/entity/Header;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->setDeviceId()V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->setUserId()V

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/bytedance/crash/runtime/assembly/e;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/crash/entity/Header;->createHeader(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->expandCommonParams()Lorg/json/JSONObject;

    invoke-virtual {p2, p1}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/e;->a:Lcom/bytedance/crash/CrashType;

    invoke-static {p2, p1, v0}, Lcom/bytedance/crash/util/aa;->packUniqueKey(Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/entity/Header;Lcom/bytedance/crash/CrashType;)V

    :goto_0
    return-object p2
.end method
