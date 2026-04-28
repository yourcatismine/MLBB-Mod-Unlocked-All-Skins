.class public final Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
.super Ljava/lang/Object;
.source "PerfSightConfig.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/perfsight/PerfSightConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J \u0010\'\u001a\u00020\u00002\u0006\u0010(\u001a\u00020\u00072\u0010\u0010\'\u001a\u000c\u0012\u0006\u0008\u0001\u0012\u00020\r\u0018\u00010\u000cJ\u000e\u0010\u0003\u001a\u00020\u00002\u0006\u0010\u0003\u001a\u00020\u0004J\u000e\u0010\u000e\u001a\u00020\u00002\u0006\u0010\u000e\u001a\u00020\u0007J\u000e\u0010\u000f\u001a\u00020\u00002\u0006\u0010\u000f\u001a\u00020\u0007J\u0006\u0010)\u001a\u00020*J\u0010\u0010\u0010\u001a\u00020\u00002\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011J\u000e\u0010\u0012\u001a\u00020\u00002\u0006\u0010\u0012\u001a\u00020\u0007J\u0008\u0010+\u001a\u00020,H\u0002J\u000e\u0010\u0013\u001a\u00020\u00002\u0006\u0010-\u001a\u00020\u0014J\u000e\u0010\u0015\u001a\u00020\u00002\u0006\u0010\u0015\u001a\u00020\u0016J\u000e\u0010\u0017\u001a\u00020\u00002\u0006\u0010.\u001a\u00020\u0018J\u000e\u0010\u0019\u001a\u00020\u00002\u0006\u0010\u0019\u001a\u00020\u0007J\u000e\u0010\u001a\u001a\u00020\u00002\u0006\u0010\u001a\u001a\u00020\u001bJ\u000e\u0010\u001d\u001a\u00020\u00002\u0006\u0010\u001d\u001a\u00020\u001eJ\u000e\u0010\u001f\u001a\u00020\u00002\u0006\u0010\u001f\u001a\u00020\u0018J\u000e\u0010 \u001a\u00020\u00002\u0006\u0010 \u001a\u00020!J\u000e\u0010\"\u001a\u00020\u00002\u0006\u0010\"\u001a\u00020\u0018J\u000e\u0010#\u001a\u00020\u00002\u0006\u0010#\u001a\u00020$J\u0016\u0010/\u001a\u00020\u00002\u0006\u0010\'\u001a\u00020\u00072\u0006\u0010/\u001a\u00020\tJ\u000e\u0010%\u001a\u00020\u00002\u0006\u0010%\u001a\u00020\u001bJ\u000e\u0010&\u001a\u00020\u00002\u0006\u00100\u001a\u00020\u0007R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R,\u0010\u0005\u001a \u0012\u0004\u0012\u00020\u0007\u0012\u0014\u0012\u0012\u0012\u0004\u0012\u00020\t0\u0008j\u0008\u0012\u0004\u0012\u00020\t`\n\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010\u000b\u001a\u0018\u0012\u0004\u0012\u00020\u0007\u0012\u000c\u0012\n\u0012\u0006\u0008\u0001\u0012\u00020\r0\u000c\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u001cR\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010#\u001a\u0016\u0012\u0004\u0012\u00020$\u0018\u00010\u0008j\n\u0012\u0004\u0012\u00020$\u0018\u0001`\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010%\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u001cR\u000e\u0010&\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00061"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;",
        "",
        "()V",
        "agentConfigHandler",
        "Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;",
        "agentPlugins",
        "",
        "",
        "Ljava/util/ArrayList;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;",
        "Lkotlin/collections/ArrayList;",
        "agents",
        "Ljava/lang/Class;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
        "appId",
        "appName",
        "cache",
        "Lcom/bytedance/ttgame/perfsight/adapter/ICache;",
        "channel",
        "configGet",
        "Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;",
        "context",
        "Landroid/content/Context;",
        "delayUpload",
        "",
        "deviceId",
        "graphicLevel",
        "",
        "Ljava/lang/Integer;",
        "headers",
        "Lorg/json/JSONObject;",
        "isEmulator",
        "logger",
        "Lcom/bytedance/ttgame/perfsight/adapter/ILogger;",
        "mainProcess",
        "monitor",
        "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
        "serverRegion",
        "updateVersion",
        "agent",
        "name",
        "build",
        "Lcom/bytedance/ttgame/perfsight/PerfSightConfig;",
        "checkValid",
        "",
        "impl",
        "delay",
        "plugin",
        "version",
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


# instance fields
.field private agentConfigHandler:Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

.field private agentPlugins:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;",
            ">;>;"
        }
    .end annotation
.end field

.field private agents:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
            ">;>;"
        }
    .end annotation
.end field

.field private appId:Ljava/lang/String;

.field private appName:Ljava/lang/String;

.field private cache:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

.field private channel:Ljava/lang/String;

.field private configGet:Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

.field private context:Landroid/content/Context;

.field private delayUpload:Z

.field private deviceId:Ljava/lang/String;

.field private graphicLevel:Ljava/lang/Integer;

.field private headers:Lorg/json/JSONObject;

.field private isEmulator:Z

.field private logger:Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

.field private mainProcess:Z

.field private monitor:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
            ">;"
        }
    .end annotation
.end field

.field private serverRegion:Ljava/lang/Integer;

.field private updateVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appId:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appName:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->channel:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->deviceId:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->mainProcess:Z

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->serverRegion:Ljava/lang/Integer;

    iput-object v1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->graphicLevel:Ljava/lang/Integer;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->updateVersion:Ljava/lang/String;

    return-void
.end method

.method private final checkValid()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appId:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->deviceId:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must has a deviceId"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must has a appId"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final agent(Ljava/lang/String;Ljava/lang/Class;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
            ">;)",
            "Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agents:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agents:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agents:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    :cond_1
    return-object p0
.end method

.method public final agentConfigHandler(Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "agentConfigHandler"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentConfigHandler:Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

    return-object p0
.end method

.method public final appId(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "appId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appId:Ljava/lang/String;

    return-object p0
.end method

.method public final appName(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "appName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appName:Ljava/lang/String;

    return-object p0
.end method

.method public final build()Lcom/bytedance/ttgame/perfsight/PerfSightConfig;
    .locals 23

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->checkValid()V

    iget-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->context:Landroid/content/Context;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v2, v1}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->set(Landroid/content/Context;)V

    :cond_0
    new-instance v1, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;

    move-object v3, v1

    iget-object v4, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appId:Ljava/lang/String;

    iget-object v5, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->appName:Ljava/lang/String;

    iget-object v6, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->channel:Ljava/lang/String;

    iget-object v7, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->deviceId:Ljava/lang/String;

    iget-object v8, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->logger:Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

    iget-boolean v9, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->mainProcess:Z

    iget-object v10, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->cache:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    iget-object v11, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->configGet:Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

    iget-object v12, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agents:Ljava/util/Map;

    iget-object v13, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->monitor:Ljava/util/ArrayList;

    iget-object v14, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->headers:Lorg/json/JSONObject;

    iget-object v15, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->serverRegion:Ljava/lang/Integer;

    iget-object v2, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->graphicLevel:Ljava/lang/Integer;

    move-object/from16 v16, v2

    iget-object v2, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->updateVersion:Ljava/lang/String;

    move-object/from16 v17, v2

    iget-boolean v2, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->isEmulator:Z

    move/from16 v18, v2

    iget-object v2, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentPlugins:Ljava/util/Map;

    move-object/from16 v19, v2

    iget-boolean v2, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->delayUpload:Z

    move/from16 v20, v2

    iget-object v2, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentConfigHandler:Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

    move-object/from16 v21, v2

    const/16 v22, 0x0

    invoke-direct/range {v3 .. v22}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/ILogger;ZLcom/bytedance/ttgame/perfsight/adapter/ICache;Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;Ljava/util/Map;Ljava/util/ArrayList;Lorg/json/JSONObject;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/Map;ZLcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public final cache(Lcom/bytedance/ttgame/perfsight/adapter/ICache;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->cache:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    return-object p0
.end method

.method public final channel(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->channel:Ljava/lang/String;

    return-object p0
.end method

.method public final configGet(Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "impl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->configGet:Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

    return-object p0
.end method

.method public final context(Landroid/content/Context;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final delayUpload(Z)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->delayUpload:Z

    return-object p0
.end method

.method public final deviceId(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "deviceId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->deviceId:Ljava/lang/String;

    return-object p0
.end method

.method public final graphicLevel(I)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->graphicLevel:Ljava/lang/Integer;

    return-object p0
.end method

.method public final headers(Lorg/json/JSONObject;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "headers"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->headers:Lorg/json/JSONObject;

    return-object p0
.end method

.method public final isEmulator(Z)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->isEmulator:Z

    return-object p0
.end method

.method public final logger(Lcom/bytedance/ttgame/perfsight/adapter/ILogger;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "logger"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->logger:Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

    return-object p0
.end method

.method public final mainProcess(Z)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->mainProcess:Z

    return-object p0
.end method

.method public final monitor(Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "monitor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->monitor:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->monitor:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->monitor:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object p0
.end method

.method public final plugin(Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 3

    const-string v0, "agent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "plugin"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentPlugins:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentPlugins:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentPlugins:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentPlugins:Ljava/util/Map;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->agentPlugins:Ljava/util/Map;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "PerfSight"

    aput-object v2, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set plugin failed, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    invoke-virtual {p2, v0}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :goto_1
    return-object p0
.end method

.method public final serverRegion(I)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->serverRegion:Ljava/lang/Integer;

    return-object p0
.end method

.method public final updateVersion(Ljava/lang/String;)Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    .locals 1

    const-string v0, "version"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;->updateVersion:Ljava/lang/String;

    return-object p0
.end method
