.class public Lcom/benchmark/runtime/BTCStrategyManagement;
.super Ljava/lang/Object;
.source "BTCStrategyManagement.java"


# static fields
.field private static INSTANCE:Lcom/benchmark/runtime/BTCStrategyManagement; = null

.field private static final TAG:Ljava/lang/String; = "BXStrategyManagement"


# instance fields
.field private mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/benchmark/port/IByteBenchStrategy;",
            ">;"
        }
    .end annotation
.end field

.field private mPort:Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;

    invoke-direct {v0}, Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;-><init>()V

    iput-object v0, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mPort:Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private createByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;
    .locals 3

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->preInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Lcom/benchmark/strategy/ByteBenchStrategy;

    invoke-direct {v0, p1}, Lcom/benchmark/strategy/ByteBenchStrategy;-><init>(I)V

    iget-object v1, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mPort:Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;

    invoke-virtual {v1, p1}, Lcom/benchmark/runtime/nativePort/BXStrategyManagePort;->createByteBenchStrategy(I)V

    iget-object v1, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "create Strategy, appid:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "BXStrategyManagement"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static getInstance()Lcom/benchmark/runtime/BTCStrategyManagement;
    .locals 2

    sget-object v0, Lcom/benchmark/runtime/BTCStrategyManagement;->INSTANCE:Lcom/benchmark/runtime/BTCStrategyManagement;

    if-nez v0, :cond_1

    const-class v0, Lcom/benchmark/runtime/BTCStrategyManagement;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/benchmark/runtime/BTCStrategyManagement;->INSTANCE:Lcom/benchmark/runtime/BTCStrategyManagement;

    if-nez v1, :cond_0

    new-instance v1, Lcom/benchmark/runtime/BTCStrategyManagement;

    invoke-direct {v1}, Lcom/benchmark/runtime/BTCStrategyManagement;-><init>()V

    sput-object v1, Lcom/benchmark/runtime/BTCStrategyManagement;->INSTANCE:Lcom/benchmark/runtime/BTCStrategyManagement;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/benchmark/runtime/BTCStrategyManagement;->INSTANCE:Lcom/benchmark/runtime/BTCStrategyManagement;

    return-object v0
.end method


# virtual methods
.method public getByteBenchStrategy()Lcom/benchmark/port/IByteBenchStrategy;
    .locals 3

    invoke-static {}, Lcom/benchmark/port/ByteBench;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "get Strategy: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BXStrategyManagement"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v1, "strategy is nul"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-object v0
.end method

.method public declared-synchronized getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;
    .locals 5

    const-string v0, "get Strategy, appid:"

    const-string v1, "get Strategy, appid:"

    const-string v2, "invaild Strategy, appid:"

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/benchmark/port/ByteBench;->isInit()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_0

    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    if-gtz p1, :cond_1

    :try_start_1
    const-string v3, "BXStrategyManagement"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result p1

    :cond_1
    iget-object v2, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v0, "BXStrategyManagement"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/benchmark/port/IByteBenchStrategy;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object p1

    :cond_2
    :try_start_2
    const-class v1, Lcom/benchmark/runtime/BTCStrategyManagement;

    monitor-enter v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v2, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-direct {p0, p1}, Lcom/benchmark/runtime/BTCStrategyManagement;->createByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p1

    goto :goto_0

    :cond_3
    const-string v2, "BXStrategyManagement"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/benchmark/port/IByteBenchStrategy;

    :goto_0
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public obtain(Ljava/lang/Class;)Lcom/benchmark/port/IBTCStrategy;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/benchmark/port/IBTCStrategy;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/port/ByteBench;->isInit()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-interface {v0, p1}, Lcom/benchmark/port/IByteBenchStrategy;->obtain(Ljava/lang/Class;)Lcom/benchmark/port/IBTCStrategy;

    move-result-object p1

    return-object p1
.end method

.method public obtain(Ljava/lang/Class;I)Lcom/benchmark/port/IBTCStrategy;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/benchmark/port/IBTCStrategy;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;I)TT;"
        }
    .end annotation

    invoke-static {}, Lcom/benchmark/port/ByteBench;->isInit()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0, p2}, Lcom/benchmark/runtime/BTCStrategyManagement;->getByteBenchStrategy(I)Lcom/benchmark/port/IByteBenchStrategy;

    move-result-object p2

    if-nez p2, :cond_1

    return-object v1

    :cond_1
    invoke-interface {p2, p1}, Lcom/benchmark/port/IByteBenchStrategy;->obtain(Ljava/lang/Class;)Lcom/benchmark/port/IBTCStrategy;

    move-result-object p1

    return-object p1
.end method

.method public releaseByteBenchStrategy(I)V
    .locals 2

    invoke-static {}, Lcom/benchmark/port/ByteBench;->isInit()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-gtz p1, :cond_1

    invoke-static {}, Lcom/benchmark/runtime/ByteBenchContext;->getInstance()Lcom/benchmark/runtime/ByteBenchContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/benchmark/runtime/ByteBenchContext;->getAid()I

    move-result p1

    :cond_1
    iget-object v0, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "release Strategy: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BXStrategyManagement"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/benchmark/runtime/BTCStrategyManagement;->mByteBenchStrategyMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/benchmark/port/IByteBenchStrategy;

    invoke-interface {p1}, Lcom/benchmark/port/IByteBenchStrategy;->release()V

    :cond_2
    return-void
.end method

.method public reportQuota(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p2}, Lcom/benchmark/center/BXAppLogCenter;->onEvent(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
