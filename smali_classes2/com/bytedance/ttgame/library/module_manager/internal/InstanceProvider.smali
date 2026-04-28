.class public final Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;
.super Ljava/lang/Object;
.source "InstanceProvider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010\u0008\u001a\u00020\t\"\u0008\u0008\u0000\u0010\n*\u00020\u00072\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u0002H\n0\u000cH\u0002J.\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u000e\"\u0008\u0008\u0000\u0010\n*\u00020\u00072\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u0002H\n0\u000c2\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0010R \u0010\u0003\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00070\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;",
        "",
        "()V",
        "serviceCache",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "",
        "Lcom/bytedance/ttgame/framework/module/spi/IService;",
        "doLoadService",
        "",
        "T",
        "clazz",
        "Ljava/lang/Class;",
        "getService",
        "",
        "forceLoad",
        "",
        "module_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;

.field private static final serviceCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/bytedance/ttgame/framework/module/spi/IService;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;

    invoke-direct {v0}, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->serviceCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final doLoadService(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/bytedance/ttgame/framework/module/spi/IService;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader;->Companion:Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion;

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/ModuleManager;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/library/module_manager/ModuleManager;->getAppContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion;->loadService(Landroid/content/Context;Ljava/lang/Class;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/ResourceServiceLoader;->Companion:Lcom/bytedance/ttgame/library/module_manager/internal/ResourceServiceLoader$Companion;

    invoke-virtual {v0, p1}, Lcom/bytedance/ttgame/library/module_manager/internal/ResourceServiceLoader$Companion;->loadService(Ljava/lang/Class;)Ljava/util/Set;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u88c5\u8f7d\u5931\u8d25\uff01"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logError(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->serviceCache:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v1, Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "clazz.name"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    return-void
.end method

.method public static synthetic getService$default(Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;Ljava/lang/Class;ZILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->getService(Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getService(Ljava/lang/Class;Z)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/bytedance/ttgame/framework/module/spi/IService;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;Z)",
            "Ljava/util/List<",
            "Lcom/bytedance/ttgame/framework/module/spi/IService;",
            ">;"
        }
    .end annotation

    const-string v0, "clazz"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    monitor-enter p1

    :try_start_0
    sget-object p2, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;

    invoke-direct {p2, p1}, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->doLoadService(Ljava/lang/Class;)V

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception p2

    monitor-exit p1

    throw p2

    :cond_0
    sget-object p2, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->serviceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    monitor-enter p1

    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    sget-object p2, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;

    invoke-direct {p2, p1}, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->doLoadService(Ljava/lang/Class;)V

    :cond_1
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p1

    goto :goto_0

    :catchall_1
    move-exception p2

    monitor-exit p1

    throw p2

    :cond_2
    :goto_0
    sget-object p2, Lcom/bytedance/ttgame/library/module_manager/internal/InstanceProvider;->serviceCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_3

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :goto_1
    return-object p1
.end method
