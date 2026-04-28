.class public Lcom/benchmark/strategy/ByteBenchStrategy;
.super Ljava/lang/Object;
.source "ByteBenchStrategy.java"

# interfaces
.implements Lcom/benchmark/port/IByteBenchStrategy;


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteBenchStrategy"

.field private static final sByteBenchLock:Ljava/lang/Object;


# instance fields
.field private mExtraInfo:Lcom/google/gson/JsonObject;

.field private mGson:Lcom/google/gson/Gson;

.field private volatile mInit:Z

.field private volatile mOpenRepo:Z

.field private mOriginAppId:I

.field private mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

.field private mSettings:Lcom/benchmark/settings/StrategySettings;

.field private mStrategyInstanceCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/benchmark/port/IBTCStrategy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/benchmark/strategy/ByteBenchStrategy;->sByteBenchLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mStrategyInstanceCache:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mInit:Z

    iput-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOpenRepo:Z

    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mGson:Lcom/google/gson/Gson;

    new-instance v0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-direct {v0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;-><init>()V

    iput-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    iput p1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    return-void
.end method

.method private openRepo()V
    .locals 2

    iget-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOpenRepo:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOpenRepo:Z

    if-eqz v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    invoke-static {}, Lcom/benchmark/strategy/BXDataProvider;->getInstance()Lcom/benchmark/strategy/BXDataProvider;

    move-result-object v0

    invoke-virtual {p0}, Lcom/benchmark/strategy/ByteBenchStrategy;->getRepoName()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->openRepo(I)V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOpenRepo:Z

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public containsKey(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->contains(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getDeviceFeature([Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)Ljava/lang/Boolean;
    .locals 2

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result v0

    invoke-static {}, Lcom/benchmark/strategy/BXDataProvider;->getInstance()Lcom/benchmark/strategy/BXDataProvider;

    move-result-object v1

    invoke-virtual {v1, v0, p1, p2}, Lcom/benchmark/strategy/BXDataProvider;->getDeviceFeature(I[Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getRepoName()I
    .locals 1

    iget v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    if-gtz v0, :cond_1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public getSettings()Lcom/benchmark/settings/StrategySettings;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mSettings:Lcom/benchmark/settings/StrategySettings;

    return-object v0
.end method

.method public init(Lcom/benchmark/settings/StrategySettings;)I
    .locals 6

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 p1, -0x69

    return p1

    :cond_0
    iget-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mInit:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-object p1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mSettings:Lcom/benchmark/settings/StrategySettings;

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getSecondAppId()I

    move-result p1

    const-string v0, "ByteBenchStrategy"

    if-lez p1, :cond_2

    iget-object p1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mSettings:Lcom/benchmark/settings/StrategySettings;

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getSecondAppId()I

    move-result p1

    iget v4, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    if-eq p1, v4, :cond_2

    const-string p1, "the settings\'s appid not equal to origin appid"

    invoke-static {v0, p1}, Lcom/benchmark/tools/BXLogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, -0x64

    return p1

    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mInit:Z

    iget-object p1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    iget-object v4, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mSettings:Lcom/benchmark/settings/StrategySettings;

    iget v5, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    invoke-virtual {p1, v4, v5}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->init(Lcom/benchmark/settings/StrategySettings;I)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "init cost: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "  the app id is: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/benchmark/tools/BXLogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "bytebench_strategy_init_v2"

    invoke-static {p1}, Lcom/benchmark/strategy/ByteBenchAppLogSamplingHelper;->isAppLogInSample(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "cost_time"

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "strategy_origin_id"

    iget v3, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {p1, v0}, Lcom/benchmark/center/BXAppLogCenter;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_3
    const-string p1, "AppLogOpt"

    const-string v0, "Event: bytebench_strategy_init_v2, filter upload by sample"

    invoke-static {p1, v0}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :catch_0
    :goto_0
    return v1
.end method

.method public isInit()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mInit:Z

    return v0
.end method

.method public obtain(Ljava/lang/Class;)Lcom/benchmark/port/IBTCStrategy;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/benchmark/port/IBTCStrategy;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "create IBXStrategy instance cost: "

    const-string v1, "obtain class name: "

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v2

    invoke-virtual {v2}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mStrategyInstanceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/benchmark/port/IBTCStrategy;

    if-nez v3, :cond_3

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    monitor-enter v4

    :try_start_0
    iget-object v3, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mStrategyInstanceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/benchmark/port/IBTCStrategy;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v5, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    if-nez v2, :cond_1

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "$$Imp"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "ByteBenchStrategy"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v11, v1, p1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    new-array v12, v6, [Ljava/lang/Class;

    invoke-virtual {p1, v12}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/benchmark/port/IBTCStrategy;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-interface {p1, p0}, Lcom/benchmark/port/IBTCStrategy;->setByteBenchStrategy(Lcom/benchmark/port/IByteBenchStrategy;)V

    iget-object v1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mStrategyInstanceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v11, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long v7, v1, v9

    const-string v1, "ByteBenchStrategy"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v2, p1

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v2, p1

    goto :goto_0

    :catch_1
    move-exception v0

    :goto_0
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v6, -0x1

    :cond_1
    :goto_1
    const-string p1, "bytebench_strategy_class_obtain_v2"

    invoke-static {p1}, Lcom/benchmark/strategy/ByteBenchAppLogSamplingHelper;->isAppLogInSample(Ljava/lang/String;)Z

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_2

    :try_start_4
    const-string p1, "cost_time"

    invoke-virtual {v3, p1, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p1, "ret"

    invoke-virtual {v3, p1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "message"

    invoke-virtual {v3, p1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "strategy_origin_id"

    iget v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    invoke-virtual {v3, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "bytebench_strategy_class_obtain_v2"

    invoke-static {p1, v3}, Lcom/benchmark/center/BXAppLogCenter;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_2
    :try_start_5
    const-string p1, "AppLogOpt"

    const-string v0, "Event: bytebench_strategy_class_obtain_v2, filter upload by sample"

    invoke-static {p1, v0}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :catch_2
    :goto_2
    monitor-exit v4

    return-object v2

    :catchall_0
    move-exception p1

    monitor-exit v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1

    :cond_3
    return-object v3
.end method

.method public obtainBoolStrategy(Ljava/lang/String;Z)Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/benchmark/strategy/ByteBenchStrategy;->obtainBoolStrategy(Ljava/lang/String;ZZ)Z

    move-result p1

    return p1
.end method

.method public obtainBoolStrategy(Ljava/lang/String;ZZ)Z
    .locals 2

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    const-string/jumbo v1, "{}"

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainBoolStrategy(Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public obtainBoolStrategy(Ljava/lang/String;Z[Lcom/benchmark/port/BXFeatureParam;Z)Z
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainBoolStrategy(Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public obtainFloatStrategy(Ljava/lang/String;F)F
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/benchmark/strategy/ByteBenchStrategy;->obtainFloatStrategy(Ljava/lang/String;FZ)F

    move-result p1

    return p1
.end method

.method public obtainFloatStrategy(Ljava/lang/String;FZ)F
    .locals 2

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    const-string/jumbo v1, "{}"

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainFloatStrategy(Ljava/lang/String;FLjava/lang/String;Z)F

    move-result p1

    return p1
.end method

.method public obtainFloatStrategy(Ljava/lang/String;F[Lcom/benchmark/port/BXFeatureParam;Z)F
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    const-class v1, Lcom/benchmark/port/BXFeatureParam;

    new-instance v2, Lcom/benchmark/port/BXFeatureParamAdapter;

    invoke-direct {v2}, Lcom/benchmark/port/BXFeatureParamAdapter;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainFloatStrategy(Ljava/lang/String;FLjava/lang/String;Z)F

    move-result p1

    return p1
.end method

.method public obtainInStrategy(Ljava/lang/String;IZ)I
    .locals 2

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    const-string/jumbo v1, "{}"

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainIntStrategy(Ljava/lang/String;ILjava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public obtainIntStrategy(Ljava/lang/String;I)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/benchmark/strategy/ByteBenchStrategy;->obtainInStrategy(Ljava/lang/String;IZ)I

    move-result p1

    return p1
.end method

.method public obtainIntStrategy(Ljava/lang/String;I[Lcom/benchmark/port/BXFeatureParam;Z)I
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainIntStrategy(Ljava/lang/String;ILjava/lang/String;Z)I

    move-result p1

    return p1
.end method

.method public obtainLongStrategy(Ljava/lang/String;J)J
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/benchmark/strategy/ByteBenchStrategy;->obtainLongStrategy(Ljava/lang/String;JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public obtainLongStrategy(Ljava/lang/String;JZ)J
    .locals 7

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return-wide p2

    :cond_1
    iget-object v1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    const-string/jumbo v5, "{}"

    move-object v2, p1

    move-wide v3, p2

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainLongStrategy(Ljava/lang/String;JLjava/lang/String;Z)J

    move-result-wide p1

    return-wide p1
.end method

.method public obtainLongStrategy(Ljava/lang/String;J[Lcom/benchmark/port/BXFeatureParam;Z)J
    .locals 7

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return-wide p2

    :cond_1
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p4}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    move-object v2, p1

    move-wide v3, p2

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainLongStrategy(Ljava/lang/String;JLjava/lang/String;Z)J

    move-result-wide p1

    return-wide p1
.end method

.method public obtainStaticBoolStrategy(Ljava/lang/String;Z)Z
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStaticBoolStrategy(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public obtainStaticFloatStrategy(Ljava/lang/String;F)F
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStaticFloatStrategy(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public obtainStaticIntStrategy(Ljava/lang/String;I)I
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStaticIntStrategy(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public obtainStaticLongStrategy(Ljava/lang/String;J)J
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return-wide p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2, p3}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStaticLongStrategy(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public obtainStaticStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return-object p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStaticStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/benchmark/strategy/ByteBenchStrategy;->obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return-object p2

    :cond_1
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    const-string/jumbo v1, "{}"

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;[Lcom/benchmark/port/BXFeatureParam;Z)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_1

    return-object p2

    :cond_1
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p3}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public registerBoolStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->registerBoolStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z

    move-result p1

    return p1
.end method

.method public registerFloatStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Float;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->registerFloatStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z

    move-result p1

    return p1
.end method

.method public registerIntStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->registerIntStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z

    move-result p1

    return p1
.end method

.method public registerLongStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Long;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->registerLongStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z

    move-result p1

    return p1
.end method

.method public registerStrStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->registerStrStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z

    move-result p1

    return p1
.end method

.method public release()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mInit:Z

    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    iget v1, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mOriginAppId:I

    invoke-virtual {v0, v1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->release(I)V

    return-void
.end method

.method public unregisterStrategy(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/benchmark/strategy/ByteBenchStrategy;->mPort:Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->unregisterStrategy(Ljava/lang/String;)V

    return-void
.end method
