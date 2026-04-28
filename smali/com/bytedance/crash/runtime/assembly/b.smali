.class public abstract Lcom/bytedance/crash/runtime/assembly/b;
.super Ljava/lang/Object;
.source "BaseAssembly.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/assembly/b$a;
    }
.end annotation


# static fields
.field public static final INTERFACE_ERR_INFO:Ljava/lang/String; = "Code err:\n"


# instance fields
.field protected a:Lcom/bytedance/crash/CrashType;

.field protected b:Landroid/content/Context;

.field protected c:Lcom/bytedance/crash/ICommonParams;

.field protected d:Lcom/bytedance/crash/runtime/assembly/a;

.field protected e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/b;->a:Lcom/bytedance/crash/CrashType;

    iput-object p2, p0, Lcom/bytedance/crash/runtime/assembly/b;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/bytedance/crash/runtime/assembly/b;->d:Lcom/bytedance/crash/runtime/assembly/a;

    iput-object p4, p0, Lcom/bytedance/crash/runtime/assembly/b;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/d;->getCommonParams()Lcom/bytedance/crash/ICommonParams;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/b;->c:Lcom/bytedance/crash/ICommonParams;

    return-void
.end method

.method private b(Lcom/bytedance/crash/entity/b;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getMiniAppId()I

    move-result v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getMiniAppVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/crash/entity/b;->setMiniAppInfo(ILjava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->isCurrentMiniAppProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "is_mp"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/b;->c:Lcom/bytedance/crash/ICommonParams;

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setPluginInfo(Lcom/bytedance/crash/ICommonParams;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSdkInfo()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setSdkInfo(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;

    const-string v0, "inner_sdk"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getInnerSDKInfo()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "process_name"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private c(Lcom/bytedance/crash/entity/b;)V
    .locals 5

    const-string v0, "Code err:\n"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "remote_process"

    invoke-virtual {p1, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pid"

    invoke-virtual {p1, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartUpTime()J

    move-result-wide v3

    invoke-virtual {p1, v1, v2, v3, v4}, Lcom/bytedance/crash/entity/b;->setAppStartTime(JJ)Lcom/bytedance/crash/entity/b;

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/assembly/b;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/b;->d:Lcom/bytedance/crash/runtime/assembly/a;

    if-eqz v1, :cond_1

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/entity/b;->setActivityTrace(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/entity/b;

    :cond_1
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/b;->c:Lcom/bytedance/crash/ICommonParams;

    invoke-interface {v1}, Lcom/bytedance/crash/ICommonParams;->getPatchInfo()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/entity/b;->setPatchInfo(Ljava/util/List;)Lcom/bytedance/crash/entity/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setPatchInfo(Ljava/util/List;)Lcom/bytedance/crash/entity/b;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getBusiness()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v1, "business"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/b;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isApplicationBackground(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "is_background"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private d(Lcom/bytedance/crash/entity/b;)V
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/assembly/b;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/b;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/af;->getStorageData(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setStorageInfo(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    :cond_0
    return-void
.end method

.method private e(Lcom/bytedance/crash/entity/b;)V
    .locals 0

    return-void
.end method

.method private f(Lcom/bytedance/crash/entity/b;)V
    .locals 8

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/runtime/assembly/b;->a:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/AppDataCenter;->getAttachUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "custom"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1, v3, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    if-eqz v0, :cond_1

    const/4 p1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_1

    :try_start_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/crash/AttachUserData;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v6, p0, Lcom/bytedance/crash/runtime/assembly/b;->a:Lcom/bytedance/crash/CrashType;

    invoke-interface {v3, v6}, Lcom/bytedance/crash/AttachUserData;->getUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/bytedance/crash/entity/b;->putJson(Lorg/json/JSONObject;Ljava/util/Map;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "custom_cost_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/entity/b;->putErr(Lorg/json/JSONObject;Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/util/NativeTools;->getFDCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "fd_count"

    invoke-static {v2, v0, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v1, v0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :cond_2
    return-void
.end method


# virtual methods
.method a(Lcom/bytedance/crash/entity/b;)V
    .locals 0

    return-void
.end method

.method a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method assemblyCrashBody(Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 0

    return-object p1
.end method

.method public assemblyCrashBody(Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/runtime/assembly/b$a;Z)Lcom/bytedance/crash/entity/b;
    .locals 8

    if-nez p1, :cond_0

    new-instance p1, Lcom/bytedance/crash/entity/b;

    invoke-direct {p1}, Lcom/bytedance/crash/entity/b;-><init>()V

    :cond_0
    const/4 v0, 0x0

    move-object v1, p1

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/assembly/b;->priorCount()I

    move-result v3

    if-ge v2, v3, :cond_6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    if-eqz p2, :cond_1

    :try_start_0
    invoke-interface {p2, v2, v1}, Lcom/bytedance/crash/runtime/assembly/b$a;->beforeAssembly(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v5

    invoke-interface {p2, v5}, Lcom/bytedance/crash/runtime/assembly/b$a;->onException(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    :try_start_1
    invoke-virtual {p0, v2, v1}, Lcom/bytedance/crash/runtime/assembly/b;->assemblyCrashBodyInner(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v5

    if-eqz p2, :cond_2

    invoke-interface {p2, v5}, Lcom/bytedance/crash/runtime/assembly/b$a;->onException(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    if-eqz p2, :cond_5

    :try_start_2
    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/assembly/b;->priorCount()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    if-ne v2, v5, :cond_3

    goto :goto_3

    :cond_3
    const/4 v6, 0x0

    :goto_3
    invoke-interface {p2, v2, v1, v6}, Lcom/bytedance/crash/runtime/assembly/b$a;->afterAssembly(ILcom/bytedance/crash/entity/b;Z)Lcom/bytedance/crash/entity/b;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v5

    invoke-interface {p2, v5}, Lcom/bytedance/crash/runtime/assembly/b$a;->onException(Ljava/lang/Throwable;)V

    :goto_4
    if-eqz p3, :cond_5

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/entity/b;->expandCustom(Lorg/json/JSONObject;)V

    goto :goto_5

    :cond_4
    move-object p1, v1

    :goto_5
    new-instance v1, Lcom/bytedance/crash/entity/b;

    invoke-direct {v1}, Lcom/bytedance/crash/entity/b;-><init>()V

    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "step_cost_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v5, v3}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {p0, p1}, Lcom/bytedance/crash/runtime/assembly/b;->assemblyCrashBody(Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object p1

    return-object p1
.end method

.method assemblyCrashBodyInner(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 1

    if-nez p2, :cond_0

    new-instance p2, Lcom/bytedance/crash/entity/b;

    invoke-direct {p2}, Lcom/bytedance/crash/entity/b;-><init>()V

    :cond_0
    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, p2}, Lcom/bytedance/crash/runtime/assembly/b;->d(Lcom/bytedance/crash/entity/b;)V

    goto :goto_0

    :cond_2
    invoke-direct {p0, p2}, Lcom/bytedance/crash/runtime/assembly/b;->e(Lcom/bytedance/crash/entity/b;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p2}, Lcom/bytedance/crash/runtime/assembly/b;->packP2(Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    goto :goto_0

    :cond_4
    invoke-direct {p0, p2}, Lcom/bytedance/crash/runtime/assembly/b;->c(Lcom/bytedance/crash/entity/b;)V

    invoke-direct {p0, p2}, Lcom/bytedance/crash/runtime/assembly/b;->f(Lcom/bytedance/crash/entity/b;)V

    goto :goto_0

    :cond_5
    invoke-direct {p0, p2}, Lcom/bytedance/crash/runtime/assembly/b;->b(Lcom/bytedance/crash/entity/b;)V

    :goto_0
    return-object p2
.end method

.method b()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public packP2(Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getSessionId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setSessionId(Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    iget-object v0, p0, Lcom/bytedance/crash/runtime/assembly/b;->e:Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;->getBatterLevel()I

    move-result v0

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "battery"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/AppDataCenter;->getTagMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/crash/entity/b;->setFilters(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/alog/a;->isInit()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "alog_inited"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    return-object p1
.end method

.method priorCount()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method
