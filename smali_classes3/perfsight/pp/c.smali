.class public final Lperfsight/pp/c;
.super Ljava/lang/Object;
.source "Cache.kt"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/adapter/ICache;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0005H\u0016J\u001a\u0010\t\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\u0005H\u0016J\u0018\u0010\r\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u0007H\u0016J\u000e\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0001R\u000e\u0010\u0003\u001a\u00020\u0001X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/core/Cache;",
        "Lcom/bytedance/ttgame/perfsight/adapter/ICache;",
        "()V",
        "cache",
        "getLong",
        "",
        "key",
        "",
        "default",
        "getString",
        "putLong",
        "",
        "value",
        "putString",
        "data",
        "set",
        "impl",
        "perfsight_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final a:Lperfsight/pp/c;

.field private static b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lperfsight/pp/c;

    invoke-direct {v0}, Lperfsight/pp/c;-><init>()V

    sput-object v0, Lperfsight/pp/c;->a:Lperfsight/pp/c;

    new-instance v0, Lperfsight/pp/k;

    invoke-direct {v0}, Lperfsight/pp/k;-><init>()V

    sput-object v0, Lperfsight/pp/c;->b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/bytedance/ttgame/perfsight/adapter/ICache;)V
    .locals 1

    const-string v0, "impl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object p1, Lperfsight/pp/c;->b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    return-void
.end method

.method public getLong(Ljava/lang/String;J)J
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lperfsight/pp/c;->b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/ttgame/perfsight/adapter/ICache;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "default"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lperfsight/pp/c;->b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/ttgame/perfsight/adapter/ICache;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public putLong(Ljava/lang/String;J)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lperfsight/pp/c;->b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/ttgame/perfsight/adapter/ICache;->putLong(Ljava/lang/String;J)V

    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lperfsight/pp/c;->b:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/ttgame/perfsight/adapter/ICache;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
