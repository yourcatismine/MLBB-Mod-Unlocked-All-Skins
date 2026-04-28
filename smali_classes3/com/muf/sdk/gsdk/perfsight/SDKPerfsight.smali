.class public Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;
.super Ljava/lang/Object;
.source "SDKPerfsight.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$AgentConfigHandler;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SDKPerfsight"

.field private static gameObject:Ljava/lang/String;

.field private static lastThermalEvent:I

.field private static final monitor:Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;

.field private static sandbox:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$1;

    invoke-direct {v0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$1;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->monitor:Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;

    const/4 v0, -0x1

    sput v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->lastThermalEvent:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Flush()V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz v0, :cond_0

    const-string v0, "SDKPerfsight"

    const-string v1, "Flush"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/bytedance/ttgame/perfsight/PerfSight;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSight;->flush()V

    return-void
.end method

.method public static GetLastAgentData(Ljava/lang/String;)V
    .locals 5

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    const-string v1, "SDKPerfsight"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getLastAgentData, name:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/bytedance/ttgame/perfsight/PerfSight;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/ttgame/perfsight/PerfSight;->getLastAgentData(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p0, "|"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->gameObject:Ljava/lang/String;

    const-string v2, "OnGetLastAgentData"

    invoke-static {v0, v2, p0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GetLastAgentData, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "GetLastAgentData, Exception:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method

.method public static Init(Landroid/content/Context;Ljava/lang/String;)V
    .locals 12

    const-string/jumbo v0, "temperature"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "agents"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    array-length v5, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "battery"

    const/4 v7, 0x1

    if-ge v4, v5, :cond_2

    :try_start_1
    aget-object v5, v2, v4

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_3

    return-void

    :cond_3
    const-string/jumbo v2, "sandbox"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    const-string v2, "gameObject"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->gameObject:Ljava/lang/String;

    const-string v2, "did"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "appId"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "channel"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "region"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v9, "modifyAgentConfig"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "delayUpload"

    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sget-boolean v3, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz v3, :cond_4

    const-string v3, "SDKPerfsight"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Init, parameters: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    new-instance p1, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    invoke-direct {p1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;-><init>()V

    invoke-virtual {p1, v2}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->deviceId(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appId(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->channel(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    invoke-virtual {p1, v8}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->serverRegion(I)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    invoke-virtual {p1, v7}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->mainProcess(Z)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    new-instance v2, Lcom/bytedance/ttgame/perfsight/ConfigGetImpl;

    invoke-direct {v2}, Lcom/bytedance/ttgame/perfsight/ConfigGetImpl;-><init>()V

    invoke-virtual {p1, v2}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->configGet(Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    new-instance v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$AgentConfigHandler;

    const/4 v3, 0x0

    invoke-direct {v2, v9, v3}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$AgentConfigHandler;-><init>(Ljava/lang/String;Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$1;)V

    invoke-virtual {p1, v2}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentConfigHandler(Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    const-class v2, Lcom/bytedance/ttgame/perfsight/BatteryAgent;

    invoke-virtual {p1, v6, v2}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agent(Ljava/lang/String;Ljava/lang/Class;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    const-class v2, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;

    invoke-virtual {p1, v0, v2}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agent(Ljava/lang/String;Ljava/lang/Class;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->createThermalPlugin()Lcom/bytedance/ttgame/perfsight/ThermalPlugin;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->plugin(Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    sget-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->monitor:Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;

    invoke-virtual {p1, v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->monitor(Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    new-instance v0, Lcom/bytedance/ttgame/perfsight/AppLogMonitorImpl;

    invoke-direct {v0}, Lcom/bytedance/ttgame/perfsight/AppLogMonitorImpl;-><init>()V

    invoke-virtual {p1, v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->monitor(Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->context(Landroid/content/Context;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->delayUpload(Z)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->build()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    move-result-object p0

    invoke-static {}, Lcom/bytedance/ttgame/perfsight/PerfSight;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/ttgame/perfsight/PerfSight;->init(Lcom/bytedance/ttgame/perfsight/PerfSightConfig;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public static Start(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Start, scene: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKPerfsight"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/bytedance/ttgame/perfsight/PerfSight;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/ttgame/perfsight/PerfSight;->start(Ljava/lang/String;)V

    return-void
.end method

.method public static Stop(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stop, scene: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKPerfsight"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {}, Lcom/bytedance/ttgame/perfsight/PerfSight;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/ttgame/perfsight/PerfSight;->stop(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    return v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->gameObject:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()I
    .locals 1

    sget v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->lastThermalEvent:I

    return v0
.end method

.method static synthetic access$302(I)I
    .locals 0

    sput p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->lastThermalEvent:I

    return p0
.end method

.method private static createThermalPlugin()Lcom/bytedance/ttgame/perfsight/ThermalPlugin;
    .locals 2

    new-instance v0, Lcom/bytedance/ttgame/perfsight/ThermalPlugin;

    invoke-direct {v0}, Lcom/bytedance/ttgame/perfsight/ThermalPlugin;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/perfsight/ThermalPlugin;->setExecutor(Ljava/util/concurrent/Executor;)V

    new-instance v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$2;

    invoke-direct {v1}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/perfsight/ThermalPlugin;->setEventCallback(Lcom/bytedance/ttgame/perfsight/IThermalCallback;)V

    return-object v0
.end method

.method private static sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-nez p2, :cond_2

    return-void

    :cond_2
    :try_start_0
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "UnitySendMessage"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    aput-object p1, v2, v6

    aput-object p2, v2, v7

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsight;->sandbox:Z

    if-eqz p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "sendMessage, Throwable: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SDKPerfsight"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method
