.class public final Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion;
.super Ljava/lang/Object;
.source "AssetServiceLoader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAssetServiceLoader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AssetServiceLoader.kt\ncom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,46:1\n11416#2,2:47\n1642#3,2:49\n*E\n*S KotlinDebug\n*F\n+ 1 AssetServiceLoader.kt\ncom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion\n*L\n23#1,2:47\n38#1,2:49\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004\"\u0008\u0008\u0000\u0010\u0006*\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u0002H\u00060\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion;",
        "",
        "()V",
        "loadService",
        "",
        "Lcom/bytedance/ttgame/framework/module/spi/IService;",
        "T",
        "context",
        "Landroid/content/Context;",
        "clazz",
        "Ljava/lang/Class;",
        "module_manager_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/ttgame/library/module_manager/internal/AssetServiceLoader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final loadService(Landroid/content/Context;Ljava/lang/Class;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/bytedance/ttgame/framework/module/spi/IService;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Ljava/util/Set<",
            "Lcom/bytedance/ttgame/framework/module/spi/IService;",
            ">;"
        }
    .end annotation

    const-string v0, "g/services/"

    const-string v1, "clazz"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u6b63\u5728\u901a\u8fc7 asset \u88c5\u8f7d service: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V

    const/4 v1, 0x0

    if-nez p1, :cond_0

    sget-object p1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u65e0\u6cd5\u901a\u8fc7 asset \u8fdb\u884c service "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u88c5\u8f7d\uff0c\u56e0\u4e3a context \u4e3a\u7a7a\u3002"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logWarning(Ljava/lang/String;)V

    return-object v1

    :cond_0
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v2, Ljava/util/Set;

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    array-length v0, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    aget-object v4, p1, v3

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1

    check-cast v4, Lcom/bytedance/ttgame/framework/module/spi/IService;

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type com.bytedance.ttgame.framework.module.spi.IService"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    instance-of v0, p1, Ljava/io/IOException;

    if-nez v0, :cond_3

    instance-of v0, p1, Ljava/lang/ClassNotFoundException;

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    check-cast p1, Ljava/lang/Throwable;

    throw p1

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u901a\u8fc7 assets \u6ca1\u6709\u53d1\u73b0\u670d\u52a1: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const p2, 0xff01

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logError(Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    sget-object p1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u901a\u8fc7 assets \u88c5\u8f7d\u670d\u52a1: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u6210\u529f\uff01"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logSuccess(Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    const-string p2, "\u53d1\u73b0 service \u7684\u5b9e\u73b0\u5217\u8868\uff1a"

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V

    move-object p1, v2

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/ttgame/framework/module/spi/IService;

    sget-object v0, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->INSTANCE:Lcom/bytedance/ttgame/library/module_manager/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\t\t"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/bytedance/ttgame/library/module_manager/internal/Logger;->logVerbose(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    :goto_3
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_4

    :cond_6
    move-object v1, v2

    :goto_4
    return-object v1
.end method
