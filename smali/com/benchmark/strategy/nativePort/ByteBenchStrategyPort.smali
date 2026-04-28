.class public Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;
.super Ljava/lang/Object;
.source "ByteBenchStrategyPort.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ByteBenchStrategyPort"


# instance fields
.field private mOriginId:I

.field private mSettings:Lcom/benchmark/settings/StrategySettings;

.field private mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/benchmark/strategy/BXStrategyPublish;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mOriginId:I

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private native native_contains(ILjava/lang/String;)Z
.end method

.method private native native_init(J)V
.end method

.method private native native_obtainBoolStrategy(ILjava/lang/String;ZLjava/lang/String;Z)Z
.end method

.method private native native_obtainFloatStrategy(ILjava/lang/String;FLjava/lang/String;Z)F
.end method

.method private native native_obtainIntStrategy(ILjava/lang/String;ILjava/lang/String;Z)I
.end method

.method private native native_obtainLongStrategy(ILjava/lang/String;JLjava/lang/String;Z)J
.end method

.method private native native_obtainStaticBoolStrategy(ILjava/lang/String;Z)Z
.end method

.method private native native_obtainStaticFloatStrategy(ILjava/lang/String;F)F
.end method

.method private native native_obtainStaticIntStrategy(ILjava/lang/String;I)I
.end method

.method private native native_obtainStaticLongStrategy(ILjava/lang/String;J)J
.end method

.method private native native_obtainStaticStrStrategy(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private native native_obtainStrStrategy(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
.end method

.method private native native_openRepo(I)V
.end method

.method private native native_registerBoolStrategy(ILjava/lang/String;ZJ)V
.end method

.method private native native_registerFloatStrategy(ILjava/lang/String;FJ)V
.end method

.method private native native_registerIntStrategy(ILjava/lang/String;IJ)V
.end method

.method private native native_registerLongStrategy(ILjava/lang/String;JJ)V
.end method

.method private native native_registerStrStrategy(ILjava/lang/String;Ljava/lang/String;J)V
.end method

.method private native native_release(I)V
.end method

.method private native native_unregisterStrategy(ILjava/lang/String;)V
.end method

.method private update(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/benchmark/strategy/BXStrategyPublish;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/benchmark/strategy/BXStrategyPublish;->update(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_contains(ILjava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getRepoName()I
    .locals 1

    iget v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mOriginId:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public init(Lcom/benchmark/settings/StrategySettings;I)I
    .locals 5

    iput-object p1, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mSettings:Lcom/benchmark/settings/StrategySettings;

    iput p2, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mOriginId:I

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p1, -0x3

    return p1

    :cond_0
    invoke-static {}, Lcom/benchmark/ByteBenchBundle;->obtain()Lcom/benchmark/ByteBenchBundle;

    move-result-object p2

    const-string v0, "ByteBenchStrategyPort"

    const-string v1, "ByteBenchBundle.obtain()"

    invoke-static {v0, v1}, Lcom/benchmark/tools/BXLogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "update_interval_time"

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getUpdateInterval()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lcom/benchmark/ByteBenchBundle;->setLong(Ljava/lang/String;J)I

    const-string v0, "open_real_time_decision"

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->isOpenRealTimeDecision()Z

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/benchmark/ByteBenchBundle;->setBool(Ljava/lang/String;Z)I

    const-string v0, "second_app_id"

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getSecondAppId()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/benchmark/ByteBenchBundle;->setInt(Ljava/lang/String;I)I

    const-string v0, "access_key"

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getAccessKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "secret_key"

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getSecretKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/benchmark/ByteBenchBundle;->setString(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "try_count"

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getTryCount()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/benchmark/ByteBenchBundle;->setInt(Ljava/lang/String;I)I

    const-string v0, "origin_id"

    iget v1, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mOriginId:I

    invoke-virtual {p2, v0, v1}, Lcom/benchmark/ByteBenchBundle;->setInt(Ljava/lang/String;I)I

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mSettings:Lcom/benchmark/settings/StrategySettings;

    invoke-virtual {v0}, Lcom/benchmark/settings/StrategySettings;->getByteBenchId()I

    move-result v0

    const-string v1, "bytebench_app_id"

    invoke-virtual {p2, v1, v0}, Lcom/benchmark/ByteBenchBundle;->setInt(Ljava/lang/String;I)I

    invoke-virtual {p1}, Lcom/benchmark/settings/StrategySettings;->getClientInfoMap()Ljava/util/HashMap;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v1, v0

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v2, v0

    goto :goto_0

    :cond_1
    const-string p1, "client_info_key"

    invoke-virtual {p2, p1, v1}, Lcom/benchmark/ByteBenchBundle;->setStringArray(Ljava/lang/String;[Ljava/lang/String;)I

    const-string p1, "client_info_value"

    invoke-virtual {p2, p1, v2}, Lcom/benchmark/ByteBenchBundle;->setStringArray(Ljava/lang/String;[Ljava/lang/String;)I

    :cond_2
    invoke-virtual {p2}, Lcom/benchmark/ByteBenchBundle;->getHandle()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_init(J)V

    invoke-virtual {p2}, Lcom/benchmark/ByteBenchBundle;->recycle()V

    return v0
.end method

.method public obtainBoolStrategy(Ljava/lang/String;ZLjava/lang/String;Z)Z
    .locals 7

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v2

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainBoolStrategy(ILjava/lang/String;ZLjava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public obtainFloatStrategy(Ljava/lang/String;FLjava/lang/String;Z)F
    .locals 7

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v2

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainFloatStrategy(ILjava/lang/String;FLjava/lang/String;Z)F

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public obtainIntStrategy(Ljava/lang/String;ILjava/lang/String;Z)I
    .locals 7

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v2

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainIntStrategy(ILjava/lang/String;ILjava/lang/String;Z)I

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public obtainLongStrategy(Ljava/lang/String;JLjava/lang/String;Z)J
    .locals 8

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v2

    move-object v1, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainLongStrategy(ILjava/lang/String;JLjava/lang/String;Z)J

    move-result-wide p1

    return-wide p1

    :cond_0
    return-wide p2
.end method

.method public obtainStaticBoolStrategy(Ljava/lang/String;Z)Z
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainStaticBoolStrategy(ILjava/lang/String;Z)Z

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public obtainStaticFloatStrategy(Ljava/lang/String;F)F
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainStaticFloatStrategy(ILjava/lang/String;F)F

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public obtainStaticIntStrategy(Ljava/lang/String;I)I
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainStaticIntStrategy(ILjava/lang/String;I)I

    move-result p1

    return p1

    :cond_0
    return p2
.end method

.method public obtainStaticLongStrategy(Ljava/lang/String;J)J
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainStaticLongStrategy(ILjava/lang/String;J)J

    move-result-wide p1

    return-wide p1

    :cond_0
    return-wide p2
.end method

.method public obtainStaticStrStrategy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainStaticStrStrategy(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method public obtainStrStrategy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 7

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v2

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_obtainStrStrategy(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object p2
.end method

.method public openRepo()V
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_openRepo(I)V

    :cond_0
    return-void
.end method

.method public registerBoolStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v3

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getDefaultValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getUpdateInterval()J

    move-result-wide v6

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_registerBoolStrategy(ILjava/lang/String;ZJ)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerFloatStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Float;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v3

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getDefaultValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getUpdateInterval()J

    move-result-wide v6

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_registerFloatStrategy(ILjava/lang/String;FJ)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerIntStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v3

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getDefaultValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getUpdateInterval()J

    move-result-wide v6

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_registerIntStrategy(ILjava/lang/String;IJ)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerLongStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/Long;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v3

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getDefaultValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getUpdateInterval()J

    move-result-wide v7

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_registerLongStrategy(ILjava/lang/String;JJ)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public registerStrStrategy(Lcom/benchmark/strategy/BXStrategyPublish;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/benchmark/strategy/BXStrategyPublish<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v3

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getDefaultValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/strategy/BXStrategyPublish;->getUpdateInterval()J

    move-result-wide v6

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_registerStrStrategy(ILjava/lang/String;Ljava/lang/String;J)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public release(I)V
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_release(I)V

    :cond_0
    return-void
.end method

.method public strategyNativeCallback(Ljava/lang/String;F)V
    .locals 0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->update(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public strategyNativeCallback(Ljava/lang/String;I)V
    .locals 0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->update(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public strategyNativeCallback(Ljava/lang/String;J)V
    .locals 0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->update(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public strategyNativeCallback(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->update(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public strategyNativeCallback(Ljava/lang/String;Z)V
    .locals 0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->update(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public unregisterStrategy(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->getRepoName()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->native_unregisterStrategy(ILjava/lang/String;)V

    iget-object v0, p0, Lcom/benchmark/strategy/nativePort/ByteBenchStrategyPort;->mStrategyRegisterMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
