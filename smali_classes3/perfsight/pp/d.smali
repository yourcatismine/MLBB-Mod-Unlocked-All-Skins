.class public final Lperfsight/pp/d;
.super Ljava/lang/Object;
.source "ConfigStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nConfigStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ConfigStore.kt\ncom/bytedance/ttgame/perfsight/core/ConfigStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Iterators.kt\nkotlin/collections/CollectionsKt__IteratorsKt\n*L\n1#1,155:1\n1#2:156\n1849#3,2:157\n32#4,2:159\n*S KotlinDebug\n*F\n+ 1 ConfigStore.kt\ncom/bytedance/ttgame/perfsight/core/ConfigStore\n*L\n111#1:157,2\n122#1:159,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\n\u0010/\u001a\u0004\u0018\u000100H\u0002J\u0006\u00101\u001a\u00020\nR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R:\u0010\u0015\u001a\"\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0017\u0018\u00010\u0016j\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0017\u0018\u0001`\u0018X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001cR\u001a\u0010\u001d\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u000c\"\u0004\u0008\u001f\u0010\u000eR\u001c\u0010 \u001a\u0004\u0018\u00010\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R\u001a\u0010%\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008&\u0010\u000c\"\u0004\u0008\'\u0010\u000eR(\u0010(\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020*\u0018\u00010)X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010,\"\u0004\u0008-\u0010.\u00a8\u00062"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/core/ConfigStore;",
        "",
        "()V",
        "KEY_CONFIG_CONTENT",
        "",
        "KEY_LAST_UPDATE_TIME",
        "SDK_VERSION",
        "",
        "TAG",
        "computeValue",
        "",
        "getComputeValue",
        "()Z",
        "setComputeValue",
        "(Z)V",
        "configUpdateMinInterval",
        "",
        "getConfigUpdateMinInterval",
        "()J",
        "setConfigUpdateMinInterval",
        "(J)V",
        "globalAgentConfigs",
        "Ljava/util/HashMap;",
        "Lorg/json/JSONObject;",
        "Lkotlin/collections/HashMap;",
        "getGlobalAgentConfigs",
        "()Ljava/util/HashMap;",
        "setGlobalAgentConfigs",
        "(Ljava/util/HashMap;)V",
        "intervalCheck",
        "getIntervalCheck",
        "setIntervalCheck",
        "plugins",
        "getPlugins",
        "()Lorg/json/JSONObject;",
        "setPlugins",
        "(Lorg/json/JSONObject;)V",
        "sampleOnClient",
        "getSampleOnClient",
        "setSampleOnClient",
        "scenes",
        "",
        "Lorg/json/JSONArray;",
        "getScenes",
        "()Ljava/util/Map;",
        "setScenes",
        "(Ljava/util/Map;)V",
        "request",
        "Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;",
        "update",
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
.field public static final a:Lperfsight/pp/d;

.field private static final b:Ljava/lang/String; = "ConfigStore"

.field private static final c:Ljava/lang/String; = "key_config_last_update_time"

.field private static final d:Ljava/lang/String; = "key_config_content"

.field public static final e:I = 0x1

.field private static f:Z

.field private static g:Z

.field private static h:J

.field private static i:Z

.field private static j:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            ">;"
        }
    .end annotation
.end field

.field private static l:Lorg/json/JSONObject;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lperfsight/pp/d;

    invoke-direct {v0}, Lperfsight/pp/d;-><init>()V

    sput-object v0, Lperfsight/pp/d;->a:Lperfsight/pp/d;

    const/4 v0, 0x1

    sput-boolean v0, Lperfsight/pp/d;->f:Z

    sput-boolean v0, Lperfsight/pp/d;->g:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final h()Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;
    .locals 7

    sget-object v0, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {v0}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object v0

    invoke-virtual {v0}, Lperfsight/pp/i;->getConfig()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getConfigGet()Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;->request()Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;->checkValid()Z

    move-result v4

    if-ne v4, v3, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const-string v5, "ConfigStore"

    if-eqz v4, :cond_1

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string/jumbo v2, "update config success"

    filled-new-array {v5, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    sget-object v1, Lperfsight/pp/c;->a:Lperfsight/pp/c;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "key_config_content"

    invoke-virtual {v1, v3, v2}, Lperfsight/pp/c;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-string v4, "key_config_last_update_time"

    invoke-virtual {v1, v4, v2, v3}, Lperfsight/pp/c;->putLong(Ljava/lang/String;J)V

    return-object v0

    :cond_1
    sget-object v4, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    aput-object v5, v6, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "config not valid "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v3

    invoke-virtual {v4, v6}, Lcom/bytedance/ttgame/perfsight/core/Logger;->w([Ljava/lang/String;)V

    :cond_2
    return-object v1
.end method


# virtual methods
.method public final a(J)V
    .locals 0

    sput-wide p1, Lperfsight/pp/d;->h:J

    return-void
.end method

.method public final a(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lperfsight/pp/d;->j:Ljava/util/HashMap;

    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lperfsight/pp/d;->k:Ljava/util/Map;

    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
    .locals 0

    sput-object p1, Lperfsight/pp/d;->l:Lorg/json/JSONObject;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    sput-boolean p1, Lperfsight/pp/d;->f:Z

    return-void
.end method

.method public final a()Z
    .locals 1

    sget-boolean v0, Lperfsight/pp/d;->f:Z

    return v0
.end method

.method public final b()J
    .locals 2

    sget-wide v0, Lperfsight/pp/d;->h:J

    return-wide v0
.end method

.method public final b(Z)V
    .locals 0

    sput-boolean p1, Lperfsight/pp/d;->g:Z

    return-void
.end method

.method public final c()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    sget-object v0, Lperfsight/pp/d;->j:Ljava/util/HashMap;

    return-object v0
.end method

.method public final c(Z)V
    .locals 0

    sput-boolean p1, Lperfsight/pp/d;->i:Z

    return-void
.end method

.method public final d()Z
    .locals 1

    sget-boolean v0, Lperfsight/pp/d;->g:Z

    return v0
.end method

.method public final e()Lorg/json/JSONObject;
    .locals 1

    sget-object v0, Lperfsight/pp/d;->l:Lorg/json/JSONObject;

    return-object v0
.end method

.method public final f()Z
    .locals 1

    sget-boolean v0, Lperfsight/pp/d;->i:Z

    return v0
.end method

.method public final g()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONArray;",
            ">;"
        }
    .end annotation

    sget-object v0, Lperfsight/pp/d;->k:Ljava/util/Map;

    return-object v0
.end method

.method public final i()Z
    .locals 18

    const-string v0, "key_config_last_update_time"

    const-string v1, "ConfigStore"

    const-string/jumbo v2, "sdk version is 1 but min_version is "

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const/4 v6, 0x1

    const/4 v7, 0x0

    :try_start_0
    sget-object v8, Lperfsight/pp/c;->a:Lperfsight/pp/c;

    const-wide/16 v9, 0x0

    invoke-virtual {v8, v0, v9, v10}, Lperfsight/pp/c;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    cmp-long v14, v11, v9

    if-nez v14, :cond_0

    invoke-direct/range {p0 .. p0}, Lperfsight/pp/d;->h()Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;

    move-result-object v15

    sget-object v13, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v5, "request config first time"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v13, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    const/4 v15, 0x0

    :goto_0
    if-nez v15, :cond_4

    const-string v13, "key_config_content"

    const-string v15, ""

    invoke-virtual {v8, v13, v15}, Lperfsight/pp/c;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_1

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v3, "can not get local config"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {v8, v0, v9, v10}, Lperfsight/pp/c;->putLong(Ljava/lang/String;J)V

    return v7

    :cond_1
    if-eqz v13, :cond_2

    new-instance v0, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;

    invoke-direct {v0, v13}, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;-><init>(Ljava/lang/String;)V

    move-object v15, v0

    goto :goto_1

    :cond_2
    const/4 v15, 0x0

    :goto_1
    if-eqz v15, :cond_3

    invoke-virtual {v15}, Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v8, "load config local success"

    filled-new-array {v1, v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v2, "config str not empty but error"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    return v7

    :cond_4
    :goto_2
    const-string v0, "min_version"

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-le v0, v6, :cond_5

    sget-object v3, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    aput-object v1, v5, v7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v6

    invoke-virtual {v3, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    return v7

    :cond_5
    const-string v0, "preference"

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_6

    const-string v2, "compute_value"

    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lperfsight/pp/d;->f:Z

    const-string v2, "interval_check"

    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lperfsight/pp/d;->g:Z

    const-string v2, "config_update_min_interval"

    invoke-virtual {v0, v2, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    sput-wide v16, Lperfsight/pp/d;->h:J

    const-string/jumbo v2, "sample_on_client"

    invoke-virtual {v0, v2, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Lperfsight/pp/d;->i:Z

    :cond_6
    if-eqz v14, :cond_7

    sget-wide v13, Lperfsight/pp/d;->h:J

    cmp-long v2, v13, v9

    if-lez v2, :cond_7

    sub-long v11, v3, v11

    const v2, 0x36ee80

    int-to-long v6, v2

    div-long/2addr v11, v6

    cmp-long v2, v11, v13

    if-lez v2, :cond_7

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v6, "request config scheduled"

    filled-new-array {v1, v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lperfsight/pp/d;->h()Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;

    move-result-object v2

    if-eqz v2, :cond_7

    move-object v15, v2

    :cond_7
    if-nez v5, :cond_8

    sget-wide v5, Lperfsight/pp/d;->h:J

    cmp-long v2, v5, v9

    if-nez v2, :cond_8

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v5, "request config immediately"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lperfsight/pp/d;->h()Lcom/bytedance/ttgame/perfsight/adapter/ConfigProtocol;

    move-result-object v2

    if-eqz v2, :cond_8

    move-object v15, v2

    :cond_8
    const-string v2, "agent"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_b

    sget-object v5, Lperfsight/pp/d;->j:Ljava/util/HashMap;

    if-nez v5, :cond_9

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    sput-object v5, Lperfsight/pp/d;->j:Ljava/util/HashMap;

    :cond_9
    sget-object v5, Lperfsight/pp/i;->a:Lperfsight/pp/i$a;

    invoke-virtual {v5}, Lperfsight/pp/i$a;->a()Lperfsight/pp/i;

    move-result-object v5

    invoke-virtual {v5}, Lperfsight/pp/i;->getConfig()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-virtual {v5}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->getAgents()Ljava/util/Map;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_a
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_a

    sget-object v9, Lperfsight/pp/d;->j:Ljava/util/HashMap;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v7, Lorg/json/JSONObject;

    invoke-interface {v9, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_b
    const-string/jumbo v2, "scene"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    sput-object v5, Lperfsight/pp/d;->k:Ljava/util/Map;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    if-eqz v5, :cond_e

    :cond_c
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_c

    sget-object v9, Lperfsight/pp/d;->k:Ljava/util/Map;

    if-eqz v9, :cond_d

    check-cast v9, Ljava/util/HashMap;

    const-string v10, "it"

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "null cannot be cast to non-null type java.util.HashMap<kotlin.String, org.json.JSONArray>{ kotlin.collections.TypeAliasesKt.HashMap<kotlin.String, org.json.JSONArray> }"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    if-eqz v0, :cond_f

    const-string v2, "plugin"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    goto :goto_5

    :cond_f
    const/4 v13, 0x0

    :goto_5
    sput-object v13, Lperfsight/pp/d;->l:Lorg/json/JSONObject;

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v2, 0x2

    new-array v5, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v5, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cost "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v5, v3

    invoke-virtual {v0, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    move-exception v0

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "exception when update config "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x1

    aput-object v1, v3, v5

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return v4
.end method
