.class public Lcom/benchmark/strategy/BXDataProvider;
.super Ljava/lang/Object;
.source "BXDataProvider.java"


# static fields
.field private static INSTANCE:Lcom/benchmark/strategy/BXDataProvider;


# instance fields
.field private mDefaultValueMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/benchmark/strategy/BXDataProvider;

    invoke-direct {v0}, Lcom/benchmark/strategy/BXDataProvider;-><init>()V

    sput-object v0, Lcom/benchmark/strategy/BXDataProvider;->INSTANCE:Lcom/benchmark/strategy/BXDataProvider;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-direct {v0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;-><init>()V

    iput-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mDefaultValueMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public static getInstance()Lcom/benchmark/strategy/BXDataProvider;
    .locals 1

    sget-object v0, Lcom/benchmark/strategy/BXDataProvider;->INSTANCE:Lcom/benchmark/strategy/BXDataProvider;

    return-object v0
.end method

.method private reportGetOperationCostTime(ILjava/lang/String;J)V
    .locals 3

    const-string v0, "bytebench_strategy_get_operation_cost_time"

    invoke-static {v0}, Lcom/benchmark/strategy/ByteBenchAppLogSamplingHelper;->isAppLogInSample(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string p1, "AppLogOpt"

    const-string p2, "Event: bytebench_strategy_get_operation_cost_time, filter upload by sample"

    invoke-static {p1, p2}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p3

    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string p4, "cost_time"

    invoke-virtual {p3, p4, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string p4, "appid"

    invoke-virtual {p3, p4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "request_key"

    invoke-virtual {p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v0, p3}, Lcom/benchmark/center/BXAppLogCenter;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public clearRepo(I)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->clearRepo(I)V

    return-void
.end method

.method public closeRepo(I)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->closeRepo(I)V

    return-void
.end method

.method public deleteRepo(I)Ljava/lang/Boolean;
    .locals 0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public dumpRepo(I)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->dumpRepo(I)V

    return-void
.end method

.method public getBoolean(ILjava/lang/String;Z)Z
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v2, p1, p2, p3}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->getBoolean(ILjava/lang/String;Z)Z

    move-result p3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->reportGetOperationCostTime(ILjava/lang/String;J)V

    return p3
.end method

.method public getDefaultValue(Ljava/lang/Class;Lcom/benchmark/port/IDefaultInstanceCreator;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/benchmark/port/IDefaultInstanceCreator;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/benchmark/strategy/BXDataProvider;->mDefaultValueMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/benchmark/strategy/BXDataProvider;->mDefaultValueMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-interface {p2, p1}, Lcom/benchmark/port/IDefaultInstanceCreator;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/benchmark/strategy/BXDataProvider;->mDefaultValueMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2, v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public getDeviceFeature(I[Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2, p3}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->getDeviceFeature(I[Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)V

    return-void
.end method

.method public getFloat(ILjava/lang/String;F)F
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v2, p1, p2, p3}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->getFloat(ILjava/lang/String;F)F

    move-result p3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->reportGetOperationCostTime(ILjava/lang/String;J)V

    return p3
.end method

.method public getInt(ILjava/lang/String;I)I
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v2, p1, p2, p3}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->getInt(ILjava/lang/String;I)I

    move-result p3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->reportGetOperationCostTime(ILjava/lang/String;J)V

    return p3
.end method

.method public getLong(ILjava/lang/String;J)J
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->getLong(ILjava/lang/String;J)J

    move-result-wide p3

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->reportGetOperationCostTime(ILjava/lang/String;J)V

    return-wide p3
.end method

.method public getString(ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->isOpenDebugTools()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/benchmark/center/BXDebugToolsCenter;->getDebugValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v2, p1, p2}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->reportGetOperationCostTime(ILjava/lang/String;J)V

    return-object v2
.end method

.method public hasValue(ILjava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->hasValue(ILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public init(Ljava/lang/String;Landroid/content/Context;)I
    .locals 0

    iget-object p2, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {p2, p1}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->init(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public isOpenRuntimeDecision(Z)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->isOpenRuntimeDecision(Z)V

    return-void
.end method

.method public openRepo(I)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->openRepo(I)V

    return-void
.end method

.method public storeBoolean(ILjava/lang/String;ZZ)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeBoolean(ILjava/lang/String;ZZ)V

    return-void
.end method

.method public storeDeviceFeatureFloat(Ljava/lang/String;F)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeDeviceFeatureFloat(Ljava/lang/String;F)V

    return-void
.end method

.method public storeFloat(ILjava/lang/String;ZF)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeFloat(ILjava/lang/String;ZF)V

    return-void
.end method

.method public storeInt(ILjava/lang/String;ZI)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeInt(ILjava/lang/String;ZI)V

    return-void
.end method

.method public storeLong(ILjava/lang/String;ZJ)V
    .locals 6

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeLong(ILjava/lang/String;ZJ)V

    return-void
.end method

.method public storeStrategy(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeStrategy(ILjava/lang/String;)V

    return-void
.end method

.method public storeString(ILjava/lang/String;ZLjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/BXDataProvider;->mNativePort:Lcom/benchmark/strategy/nativePort/BXDataProviderPort;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->storeString(ILjava/lang/String;ZLjava/lang/String;)V

    return-void
.end method
