.class public final Lperfsight/pp/i;
.super Lcom/bytedance/ttgame/perfsight/PerfSight;
.source "PerfSightImpl.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lperfsight/pp/i$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPerfSightImpl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PerfSightImpl.kt\ncom/bytedance/ttgame/perfsight/core/PerfSightImpl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Iterators.kt\nkotlin/collections/CollectionsKt__IteratorsKt\n*L\n1#1,513:1\n1#2:514\n1849#3:515\n1849#3,2:516\n1850#3:518\n1849#3,2:521\n1849#3:527\n1850#3:530\n1849#3,2:531\n32#4,2:519\n32#4,2:523\n32#4,2:525\n32#4,2:528\n*S KotlinDebug\n*F\n+ 1 PerfSightImpl.kt\ncom/bytedance/ttgame/perfsight/core/PerfSightImpl\n*L\n55#1:515\n56#1:516,2\n55#1:518\n301#1:521,2\n462#1:527\n462#1:530\n503#1:531,2\n255#1:519,2\n326#1:523,2\n388#1:525,2\n471#1:528,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0090\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0001UB\u0007\u00a2\u0006\u0004\u0008S\u0010TJ\u0010\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0003\u001a\u00020\u0002H\u0016J\u0010\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006H\u0016J\u001a\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00062\u0008\u0010\n\u001a\u0004\u0018\u00010\tH\u0016J\u0018\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u0006H\u0016J\u0010\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u000c\u001a\u00020\u0006H\u0016J\u0008\u0010\r\u001a\u00020\u0006H\u0016J\u0008\u0010\u000e\u001a\u00020\u0004H\u0016J\u0012\u0010\u0010\u001a\u00020\u00042\u0008\u0010\u000f\u001a\u0004\u0018\u00010\tH\u0016J\n\u0010\u0011\u001a\u0004\u0018\u00010\u0002H\u0016J\u0008\u0010\u0012\u001a\u00020\u0004H\u0016J\n\u0010\u0013\u001a\u0004\u0018\u00010\tH\u0016J\u001e\u0010\u0017\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u00152\u0006\u0010\u0014\u001a\u00020\u0006H\u0016J\u0008\u0010\u0019\u001a\u00020\u0018H\u0002J\u001a\u0010\u001c\u001a\u00020\u00182\u0008\u0010\u001a\u001a\u0004\u0018\u00010\t2\u0006\u0010\u001b\u001a\u00020\u0006H\u0002J \u0010!\u001a\u00020 2\u0006\u0010\u001d\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020\u001eH\u0002J\u0008\u0010\"\u001a\u00020\u0004H\u0002J\u001a\u0010%\u001a\u00020\u00182\u0006\u0010\u000f\u001a\u00020\u00062\u0008\u0010$\u001a\u0004\u0018\u00010#H\u0002J \u0010*\u001a\u00020)2\u0006\u0010&\u001a\u00020\u00062\u0006\u0010\'\u001a\u00020\t2\u0006\u0010(\u001a\u00020\u0006H\u0002J\u0008\u0010+\u001a\u00020\u0006H\u0002J\u0010\u0010-\u001a\u00020)2\u0006\u0010,\u001a\u00020)H\u0002J\u0008\u0010/\u001a\u0004\u0018\u00010.J\u0006\u00100\u001a\u00020\u0004J\u0006\u00101\u001a\u00020\u0004J\u0006\u00102\u001a\u00020\u0004J\u000e\u00103\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u001eJ \u00105\u001a\u00020\u00042\u0006\u0010\u001d\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020\u001e2\u0006\u0010\u0008\u001a\u000204H\u0002J\u000e\u00106\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u001eJ\u000e\u00107\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u001eJ.\u0010<\u001a\u00020\u00042&\u0010;\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010908j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u000109`:J\"\u0010?\u001a\u00020\u00042\u0006\u0010=\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020 2\u0008\u0010>\u001a\u0004\u0018\u00010\tH\u0002J\u001a\u0010A\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020 2\u0008\u0010@\u001a\u0004\u0018\u00010\tH\u0002J0\u0010B\u001a\u00020\u00042&\u0010;\u001a\"\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010908j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u000109`:H\u0002R\u0018\u0010\u0003\u001a\u0004\u0018\u00010\u00028\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\u0003\u0010CRX\u0010F\u001aD\u0012\u0012\u0012\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010908\u0018\u00010Dj*\u0012$\u0012\"\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010908j\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u000109`:\u0018\u0001`E8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008F\u0010GR\u0016\u0010H\u001a\u00020\u00188\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008H\u0010IR\u0014\u0010J\u001a\u00020\t8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008J\u0010KR\u0014\u0010\u0005\u001a\u00020L8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u0005\u0010MR\u0018\u0010N\u001a\u0004\u0018\u00010.8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008N\u0010OR \u0010Q\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020 0P8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008Q\u0010R\u00a8\u0006V"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/core/PerfSightImpl;",
        "Lcom/bytedance/ttgame/perfsight/PerfSight;",
        "Lcom/bytedance/ttgame/perfsight/PerfSightConfig;",
        "config",
        "",
        "init",
        "",
        "scene",
        "start",
        "Lorg/json/JSONObject;",
        "tags",
        "stop",
        "getAppId",
        "getDeviceId",
        "quit",
        "header",
        "updateHeader",
        "getConfig",
        "flush",
        "getPlugins",
        "name",
        "Landroid/util/ArrayMap;",
        "",
        "getLastAgentData",
        "",
        "checkQuit",
        "filter",
        "sample",
        "checkSampleAndFilter",
        "sceneName",
        "Landroid/os/Message;",
        "msg",
        "Lcom/bytedance/ttgame/perfsight/core/Scene;",
        "createScene",
        "fetchInternalHeaders",
        "Lorg/json/JSONArray;",
        "filterContent",
        "filterMatch",
        "agent",
        "agentConfigOnScene",
        "property",
        "",
        "getAgentConfigForInt",
        "getAppVersion",
        "number",
        "getDigit",
        "Lcom/bytedance/ttgame/perfsight/core/MessageLoop;",
        "getLoop",
        "handleConfigUpdate",
        "handleFlush",
        "handleQuit",
        "handleStart",
        "",
        "handleStartNoSample",
        "handleStop",
        "handleUpdateHeaders",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "json",
        "handleUpload",
        "agentName",
        "agentConfigIn",
        "inflateAgents",
        "sceneItem",
        "startScene",
        "uploadData",
        "Lcom/bytedance/ttgame/perfsight/PerfSightConfig;",
        "Ljava/util/ArrayList;",
        "Lkotlin/collections/ArrayList;",
        "dataCache",
        "Ljava/util/ArrayList;",
        "hasPlugin",
        "Z",
        "headers",
        "Lorg/json/JSONObject;",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "loop",
        "Lcom/bytedance/ttgame/perfsight/core/MessageLoop;",
        "",
        "sceneList",
        "Ljava/util/Map;",
        "<init>",
        "()V",
        "Companion",
        "perfsight_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
.end annotation


# static fields
.field public static final a:Lperfsight/pp/i$a;

.field private static final b:Lperfsight/pp/i;

.field private static final c:Ljava/lang/String; = "PerfSightImpl"


# instance fields
.field private d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

.field private e:Lperfsight/pp/h;

.field private final f:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final g:Lorg/json/JSONObject;

.field private final h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lperfsight/pp/j;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private j:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lperfsight/pp/i$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lperfsight/pp/i$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    new-instance v0, Lperfsight/pp/i;

    invoke-direct {v0}, Lperfsight/pp/i;-><init>()V

    sput-object v0, Lperfsight/pp/i;->b:Lperfsight/pp/i;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/PerfSight;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lperfsight/pp/i;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lperfsight/pp/i;->h:Ljava/util/Map;

    return-void
.end method

.method private final a(I)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    if-le p1, v1, :cond_0

    div-int/lit8 p1, p1, 0xa

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private final a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)I
    .locals 0

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    if-nez p2, :cond_1

    sget-object p2, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    invoke-virtual {p2}, Lperfsight/pp/d;->c()Ljava/util/HashMap;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :cond_1
    :goto_0
    return p2
.end method

.method public static final synthetic a()Lperfsight/pp/i;
    .locals 1

    sget-object v0, Lperfsight/pp/i;->b:Lperfsight/pp/i;

    return-object v0
.end method

.method private final a(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)Lperfsight/pp/j;
    .locals 3

    new-instance v0, Lperfsight/pp/j;

    invoke-direct {v0, p1, p2}, Lperfsight/pp/j;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "_start_tags"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lperfsight/pp/j;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "PerfSightImpl"

    aput-object v2, p3, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "get start params failed, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, p3, v2

    invoke-virtual {p2, p3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-object v0
.end method

.method private final a(Ljava/lang/String;Landroid/os/Message;J)V
    .locals 10

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "PerfSightImpl"

    aput-object v4, v2, v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "start scene "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v2, v7

    invoke-virtual {v0, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    const-string v0, "out"

    invoke-direct {p0, p1, v0, p2}, Lperfsight/pp/i;->a(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)Lperfsight/pp/j;

    move-result-object p1

    sget-object p2, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    invoke-virtual {p2}, Lperfsight/pp/d;->c()Ljava/util/HashMap;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v2, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    invoke-virtual {v2}, Lperfsight/pp/d;->c()Ljava/util/HashMap;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_0

    const-string v5, "it"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, p1, v2}, Lperfsight/pp/i;->a(Ljava/lang/String;Lperfsight/pp/j;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lperfsight/pp/j;->b()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_3

    invoke-virtual {p1}, Lperfsight/pp/j;->d()V

    iget-object p2, p0, Lperfsight/pp/i;->h:Ljava/util/Map;

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v0, v1, [Ljava/lang/String;

    aput-object v4, v0, v3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "start scene cost "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, p3

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v0, v7

    invoke-virtual {p2, v0}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    new-array p3, v1, [Ljava/lang/String;

    aput-object v4, p3, v3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " success with "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lperfsight/pp/j;->b()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " agents"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v7

    invoke-virtual {p2, p3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    sget-object p2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array p3, v1, [Ljava/lang/String;

    aput-object v4, p3, v3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "no agent found for scene "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v7

    invoke-virtual {p2, p3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->w([Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private final a(Ljava/lang/String;Lperfsight/pp/j;Lorg/json/JSONObject;)V
    .locals 6

    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAgentConfigHandler()Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p1, p3}, Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;->modify(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object p3, v0

    :goto_1
    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAgents()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/ttgame/perfsight/adapter/IAgent;

    goto :goto_2

    :cond_2
    move-object v0, v1

    :goto_2
    if-eqz v0, :cond_5

    if-eqz p3, :cond_5

    new-instance v2, Lperfsight/pp/b;

    const-string v3, "interval"

    invoke-direct {p0, p1, p3, v3}, Lperfsight/pp/i;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const-string/jumbo v4, "type"

    invoke-direct {p0, p1, p3, v4}, Lperfsight/pp/i;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "detail"

    invoke-direct {p0, p1, p3, v5}, Lperfsight/pp/i;->a(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p3

    invoke-direct {v2, v0, v3, v4, p3}, Lperfsight/pp/b;-><init>(Lcom/bytedance/ttgame/perfsight/adapter/IAgent;III)V

    iget-boolean p3, p0, Lperfsight/pp/i;->j:Z

    if-eqz p3, :cond_4

    iget-object p3, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAgentPlugins()Ljava/util/Map;

    move-result-object p3

    if-eqz p3, :cond_3

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/util/ArrayList;

    :cond_3
    invoke-virtual {v2, v1}, Lperfsight/pp/b;->a(Ljava/util/ArrayList;)V

    :cond_4
    invoke-virtual {p2}, Lperfsight/pp/j;->b()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    return-void
.end method

.method private final a(Lperfsight/pp/j;Lorg/json/JSONObject;)V
    .locals 9

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "PerfSightImpl"

    aput-object v4, v2, v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "start scene "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v2, v7

    invoke-virtual {v0, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    if-eqz p2, :cond_0

    const-string v0, "agent"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, "keys()"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v8, "agentName"

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v2, p1, v5}, Lperfsight/pp/i;->a(Ljava/lang/String;Lperfsight/pp/j;Lorg/json/JSONObject;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lperfsight/pp/j;->b()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_2

    invoke-virtual {p1}, Lperfsight/pp/j;->d()V

    iget-object p2, p0, Lperfsight/pp/i;->h:Ljava/util/Map;

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v0, v1, [Ljava/lang/String;

    aput-object v4, v0, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " success with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lperfsight/pp/j;->b()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " agents"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v7

    invoke-virtual {p2, v0}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    sget-object p2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v0, v1, [Ljava/lang/String;

    aput-object v4, v0, v3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no agent found for scene "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lperfsight/pp/j;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v7

    invoke-virtual {p2, v0}, Lcom/bytedance/ttgame/perfsight/core/Logger;->w([Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private final a(Ljava/lang/String;Lorg/json/JSONArray;)Z
    .locals 3

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p2, p1, v2, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private final a(Lorg/json/JSONObject;Ljava/lang/String;)Z
    .locals 11

    const-string v0, "PerfSightImpl"

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    if-eqz v2, :cond_1

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_0

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-direct {p0, v4, v3}, Lperfsight/pp/i;->a(Ljava/lang/String;Lorg/json/JSONArray;)Z

    move-result v3

    if-nez v3, :cond_0

    sget-object p1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string p2, "filer not hit"

    filled-new-array {v0, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    return v1

    :cond_1
    const/4 p1, 0x1

    :try_start_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    :cond_2
    const-string v2, "*"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return p1

    :cond_3
    invoke-virtual {p0}, Lperfsight/pp/i;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "&"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    move-object v4, p2

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    const-string v4, "-"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v3}, Lperfsight/pp/i;->a(I)I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "this as java.lang.String).substring(startIndex)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-gt v5, v2, :cond_4

    if-gt v2, v4, :cond_4

    const/4 v2, 0x1

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_5

    return p1

    :cond_5
    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string/jumbo v3, "sample not hit"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v0, v3, v1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "check sample failed "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v3, p1

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :goto_1
    return v1
.end method

.method private final b(Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getMonitor()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-interface {v1}, Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;->getParamsBeforeUpload()Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    const-string v4, "params"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_1

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    const-string v6, "dynamicParams.keys()"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    invoke-interface {v1, v3, v2}, Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;->upload(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_3
    return-void
.end method

.method private final b()Z
    .locals 1

    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lperfsight/pp/h;->c()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method private final c()V
    .locals 4

    iget-object v0, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    invoke-direct {p0}, Lperfsight/pp/i;->d()Ljava/lang/String;

    move-result-object v1

    const-string v2, "app_v"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getUpdateVersion()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const-string v3, "app_lv"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAppName()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    const-string v3, "app_name"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getChannel()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    const-string v3, "channel"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getServerRegion()Ljava/lang/Integer;

    move-result-object v1

    goto :goto_3

    :cond_3
    move-object v1, v2

    :goto_3
    const-string v3, "region"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v3, "device"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v3, "brand"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_p"

    const-string v3, "android"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v3, "os_v"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v3, "os_v_int"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAppId()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_4
    move-object v1, v2

    :goto_4
    const-string v3, "app_id"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getGraphicLevel()Ljava/lang/Integer;

    move-result-object v1

    goto :goto_5

    :cond_5
    move-object v1, v2

    :goto_5
    const-string v3, "graphic"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->isEmulator()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    :cond_6
    const-string v1, "is_simu"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, Lcom/bytedance/ttgame/perfsight/status/Display;->INSTANCE:Lcom/bytedance/ttgame/perfsight/status/Display;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/status/Display;->supportMultipleRefreshRate()Z

    move-result v1

    const-string v2, "multi_refresh_rate"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string/jumbo v1, "sdk_v"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getHeaders()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v1, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    invoke-static {v1, v0}, Lcom/bytedance/ttgame/perfsight/core/UtilsKt;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    :cond_7
    return-void
.end method

.method private final d()Ljava/lang/String;
    .locals 4

    const-string v0, ""

    :try_start_0
    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    :catchall_0
    :goto_1
    return-object v0
.end method


# virtual methods
.method public final a(Landroid/os/Message;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "PerfSightImpl"

    const-string v0, "msg"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_6

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    iget-object v0, v1, Lperfsight/pp/i;->h:Ljava/util/Map;

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    invoke-virtual {v0}, Lperfsight/pp/d;->f()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-direct {v1, v6, v2, v4, v5}, Lperfsight/pp/i;->a(Ljava/lang/String;Landroid/os/Message;J)V

    return-void

    :cond_1
    invoke-virtual {v0}, Lperfsight/pp/d;->g()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONArray;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    move-object v7, v0

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_5

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v8, :cond_5

    :try_start_0
    invoke-virtual {v7, v10}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-eqz v0, :cond_4

    const-string v13, "filter"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    const-string/jumbo v14, "sample"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string/jumbo v15, "sceneJson.optString(\"sample\")"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v13, v14}, Lperfsight/pp/i;->a(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-direct {v1, v6, v14, v2}, Lperfsight/pp/i;->a(Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)Lperfsight/pp/j;

    move-result-object v13

    const-string/jumbo v14, "tag"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-eqz v14, :cond_3

    invoke-virtual {v14}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v15

    if-eqz v15, :cond_3

    const-string v12, "keys()"

    invoke-static {v15, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const-string v9, "key"

    invoke-static {v12, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v11, "tag.optString(key)"

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v13, v12, v9}, Lperfsight/pp/j;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    invoke-direct {v1, v13, v0}, Lperfsight/pp/i;->a(Lperfsight/pp/j;Lorg/json/JSONObject;)V

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v9, 0x2

    new-array v11, v9, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v3, v11, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "start scene cost "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v4

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v12, 0x1

    aput-object v9, v11, v12

    invoke-virtual {v0, v11}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_4
    const/4 v12, 0x0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v9, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v3, v11, v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "check scene array item failed, "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x1

    aput-object v0, v11, v13

    invoke-virtual {v9, v11}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_1

    :cond_5
    return-void

    :cond_6
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "null cannot be cast to non-null type kotlin.String"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public final a(Ljava/util/HashMap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "json"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getDelayUpload()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lperfsight/pp/i;->b(Ljava/util/HashMap;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    :cond_2
    iget-object v0, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v1, "PerfSightImpl"

    const-string/jumbo v2, "something wrong with upload"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public final b(Landroid/os/Message;)V
    .locals 1

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_1

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lperfsight/pp/i;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lperfsight/pp/j;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lperfsight/pp/j;->a()V

    iget-object v0, p0, Lperfsight/pp/i;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void

    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type kotlin.String"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Landroid/os/Message;)V
    .locals 1

    const-string v0, "msg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p1, :cond_0

    check-cast p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lperfsight/pp/i;->g:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/bytedance/ttgame/perfsight/core/UtilsKt;->merge(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type org.json.JSONObject"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e()Lperfsight/pp/h;
    .locals 1

    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    return-object v0
.end method

.method public final f()V
    .locals 2

    sget-object v0, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    invoke-virtual {v0}, Lperfsight/pp/d;->i()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lperfsight/pp/i;->c()V

    :cond_1
    :goto_0
    return-void
.end method

.method public flush()V
    .locals 2

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const-string v1, "it.obtainMessage()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x5

    iput v1, v0, Landroid/os/Message;->what:I

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_1
    return-void
.end method

.method public final g()V
    .locals 6

    iget-object v0, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    return-void

    :cond_2
    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "PerfSightImpl"

    aput-object v4, v3, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "dataCache: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    :goto_2
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-virtual {v0, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->w([Ljava/lang/String;)V

    iget-object v0, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    :try_start_0
    invoke-direct {p0, v1}, Lperfsight/pp/i;->b(Ljava/util/HashMap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string/jumbo v3, "something wrong with upload when flush"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lperfsight/pp/i;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_5
    return-void
.end method

.method public getAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAppId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, ""

    :cond_1
    return-object v0
.end method

.method public getConfig()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;
    .locals 1

    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, ""

    :cond_1
    return-object v0
.end method

.method public getLastAgentData(Ljava/lang/String;)Landroid/util/ArrayMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lperfsight/pp/g;->a:Lperfsight/pp/g;

    invoke-virtual {v0, p1}, Lperfsight/pp/g;->a(Ljava/lang/String;)Landroid/util/ArrayMap;

    move-result-object p1

    return-object p1
.end method

.method public getPlugins()Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    invoke-virtual {v0}, Lperfsight/pp/d;->e()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public final h()V
    .locals 1

    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lperfsight/pp/h;->quitSafely()Z

    :cond_0
    return-void
.end method

.method public init(Lcom/bytedance/ttgame/perfsight/PerfSightConfig;)V
    .locals 4

    const-string v0, "config"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getMainProcess()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lperfsight/pp/i;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-object p1, p0, Lperfsight/pp/i;->d:Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    invoke-virtual {p1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getLogger()Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v3, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    invoke-virtual {v3, v0}, Lcom/bytedance/ttgame/perfsight/core/Logger;->set(Lcom/bytedance/ttgame/perfsight/adapter/ILogger;)V

    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getCache()Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v3, Lperfsight/pp/c;->a:Lperfsight/pp/c;

    invoke-virtual {v3, v0}, Lperfsight/pp/c;->a(Lcom/bytedance/ttgame/perfsight/adapter/ICache;)V

    :cond_1
    new-instance v0, Lperfsight/pp/h;

    const-string v3, "perfSight-loop"

    invoke-direct {v0, v3}, Lperfsight/pp/h;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    invoke-virtual {v0}, Lperfsight/pp/h;->start()V

    invoke-virtual {v0}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAgentPlugins()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_4

    iput-boolean v2, p0, Lperfsight/pp/i;->j:Z

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;

    sget-object v3, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v3}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;->onInit(Landroid/content/Context;)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method public quit()V
    .locals 1

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lperfsight/pp/h;->quitSafely()Z

    :cond_1
    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 2

    const-string/jumbo v0, "scene"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const-string v1, "it.obtainMessage()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->what:I

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_1
    return-void
.end method

.method public start(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string/jumbo v0, "scene"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tags"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "_start_tags"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object p2

    const-string v1, "it.obtainMessage()"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput v1, p2, Landroid/os/Message;->what:I

    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p2, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lperfsight/pp/i;->start(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public start(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    const-string/jumbo v0, "scene"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "_start_tags"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object p2

    const-string v1, "it.obtainMessage()"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput v1, p2, Landroid/os/Message;->what:I

    iput-object p1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p2, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lperfsight/pp/i;->start(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public stop(Ljava/lang/String;)V
    .locals 3

    const-string/jumbo v0, "scene"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const-string v2, "it.obtainMessage()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x2

    iput v2, v1, Landroid/os/Message;->what:I

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    return-void
.end method

.method public updateHeader(Lorg/json/JSONObject;)V
    .locals 2

    invoke-direct {p0}, Lperfsight/pp/i;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lperfsight/pp/i;->e:Lperfsight/pp/h;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lperfsight/pp/h;->b()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const-string v1, "it.obtainMessage()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x4

    iput v1, v0, Landroid/os/Message;->what:I

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_1
    return-void
.end method
