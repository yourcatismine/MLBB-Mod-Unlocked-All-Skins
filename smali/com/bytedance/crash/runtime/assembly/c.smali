.class public Lcom/bytedance/crash/runtime/assembly/c;
.super Lcom/bytedance/crash/runtime/assembly/b;
.source "BaseCrashAssembly.java"


# direct methods
.method constructor <init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/crash/runtime/assembly/b;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    return-void
.end method


# virtual methods
.method public assemblyCrashBody(Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 3

    invoke-super {p0, p1}, Lcom/bytedance/crash/runtime/assembly/b;->assemblyCrashBody(Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/c;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->createHeader(Landroid/content/Context;)Lcom/bytedance/crash/entity/Header;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->addRuntimeHeader(Lcom/bytedance/crash/entity/Header;)V

    invoke-static {v0}, Lcom/bytedance/crash/entity/Header;->addOtherHeader(Lcom/bytedance/crash/entity/Header;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->expandCommonParams()Lorg/json/JSONObject;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->setDeviceId()V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->setUserId()V

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/c;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "process_name"

    invoke-virtual {p1, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/c;->a:Lcom/bytedance/crash/CrashType;

    invoke-static {p1, v0, v1}, Lcom/bytedance/crash/util/aa;->packUniqueKey(Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/entity/Header;Lcom/bytedance/crash/CrashType;)V

    return-object p1
.end method
