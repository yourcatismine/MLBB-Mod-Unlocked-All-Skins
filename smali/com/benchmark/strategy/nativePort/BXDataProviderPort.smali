.class public Lcom/benchmark/strategy/nativePort/BXDataProviderPort;
.super Ljava/lang/Object;
.source "BXDataProviderPort.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private ifEnableNativeEnvironment()Z
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    return v0
.end method

.method private native native_getDeviceFeature(IJ)I
.end method


# virtual methods
.method public clearRepo(I)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public closeRepo(I)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public deleteRepo(I)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public dumpRepo(I)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public getBoolean(ILjava/lang/String;Z)Z
    .locals 1

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    return p3

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Lcom/benchmark/port/IByteBenchStrategy;->obtainBoolStrategy(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getDeviceFeature(I[Lcom/benchmark/port/BTCFeature;Landroid/os/Bundle;)V
    .locals 5

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/benchmark/ByteBenchBundle;->obtain()Lcom/benchmark/ByteBenchBundle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/ByteBenchBundle;->getHandle()J

    move-result-wide v1

    invoke-direct {p0, p1, v1, v2}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->native_getDeviceFeature(IJ)I

    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_4

    aget-object v2, p2, v1

    sget-object v3, Lcom/benchmark/strategy/nativePort/BXDataProviderPort$1;->$SwitchMap$com$benchmark$port$BTCFeature$BTCFeatureKind:[I

    iget-object v4, v2, Lcom/benchmark/port/BTCFeature;->mKind:Lcom/benchmark/port/BTCFeature$BTCFeatureKind;

    invoke-virtual {v4}, Lcom/benchmark/port/BTCFeature$BTCFeatureKind;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    iget-object v3, v2, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/benchmark/ByteBenchBundle;->getBool(Ljava/lang/String;)Z

    move-result v3

    iget-object v2, v2, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    invoke-virtual {p3, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_1

    :cond_2
    iget-object v3, v2, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/benchmark/ByteBenchBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    invoke-virtual {p3, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    iget-object v3, v2, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/benchmark/ByteBenchBundle;->getFloat(Ljava/lang/String;)F

    move-result v3

    iget-object v2, v2, Lcom/benchmark/port/BTCFeature;->mKey:Ljava/lang/String;

    invoke-virtual {p3, v2, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/benchmark/ByteBenchBundle;->recycle()V

    return-void
.end method

.method public getFloat(ILjava/lang/String;F)F
    .locals 1

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    return p3

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Lcom/benchmark/port/IByteBenchStrategy;->obtainFloatStrategy(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public getInt(ILjava/lang/String;I)I
    .locals 1

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    return p3

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Lcom/benchmark/port/IByteBenchStrategy;->obtainIntStrategy(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getLong(ILjava/lang/String;J)J
    .locals 1

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    return-wide p3

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    invoke-interface {p1, p2, p3, p4}, Lcom/benchmark/port/IByteBenchStrategy;->obtainLongStrategy(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getString(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    const-string v0, ""

    invoke-interface {p1, p2, v0}, Lcom/benchmark/port/IByteBenchStrategy;->obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hasValue(ILjava/lang/String;)Z
    .locals 1

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/BTCStrategyManagement;->getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/benchmark/port/IByteBenchStrategy;->containsKey(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public init(Ljava/lang/String;)I
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isOpenRuntimeDecision(Z)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public openRepo(I)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeBoolean(ILjava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeDeviceFeatureFloat(Ljava/lang/String;F)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeFloat(ILjava/lang/String;ZF)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeInt(ILjava/lang/String;ZI)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeLong(ILjava/lang/String;ZJ)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeStrategy(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method

.method public storeString(ILjava/lang/String;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Lcom/benchmark/strategy/nativePort/BXDataProviderPort;->ifEnableNativeEnvironment()Z

    return-void
.end method
