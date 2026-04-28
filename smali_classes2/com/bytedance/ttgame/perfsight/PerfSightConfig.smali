.class public final Lcom/bytedance/ttgame/perfsight/PerfSightConfig;
.super Ljava/lang/Object;
.source "PerfSightConfig.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/perfsight/PerfSightConfig$Builder;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000d\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u001f\u0008\u0007\u0018\u00002\u00020\u0001:\u0001@B\u00ed\u0001\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u001c\u0010\u000f\u001a\u0018\u0012\u0004\u0012\u00020\u0003\u0012\u000c\u0012\n\u0012\u0006\u0008\u0001\u0012\u00020\u00120\u0011\u0018\u00010\u0010\u0012\u001a\u0010\u0013\u001a\u0016\u0012\u0004\u0012\u00020\u0015\u0018\u00010\u0014j\n\u0012\u0004\u0012\u00020\u0015\u0018\u0001`\u0016\u0012\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018\u0012\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001a\u0012\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001a\u0012\u0006\u0010\u001c\u001a\u00020\u0003\u0012\u0006\u0010\u001d\u001a\u00020\n\u0012$\u0010\u001e\u001a \u0012\u0004\u0012\u00020\u0003\u0012\u0014\u0012\u0012\u0012\u0004\u0012\u00020\u001f0\u0014j\u0008\u0012\u0004\u0012\u00020\u001f`\u0016\u0018\u00010\u0010\u0012\u0006\u0010 \u001a\u00020\n\u0012\u0008\u0010!\u001a\u0004\u0018\u00010\"\u00a2\u0006\u0002\u0010#R\u0013\u0010!\u001a\u0004\u0018\u00010\"\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R/\u0010\u001e\u001a \u0012\u0004\u0012\u00020\u0003\u0012\u0014\u0012\u0012\u0012\u0004\u0012\u00020\u001f0\u0014j\u0008\u0012\u0004\u0012\u00020\u001f`\u0016\u0018\u00010\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\'R\'\u0010\u000f\u001a\u0018\u0012\u0004\u0012\u00020\u0003\u0012\u000c\u0012\n\u0012\u0006\u0008\u0001\u0012\u00020\u00120\u0011\u0018\u00010\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\'R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010*R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010*R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010-R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010*R\u0013\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008/\u00100R\u0011\u0010 \u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00081\u00102R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00083\u0010*R\u0015\u0010\u001b\u001a\u0004\u0018\u00010\u001a\u00a2\u0006\n\n\u0002\u00106\u001a\u0004\u00084\u00105R\u0013\u0010\u0017\u001a\u0004\u0018\u00010\u0018\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00087\u00108R\u0011\u0010\u001d\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u00102R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00089\u0010:R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008;\u00102R%\u0010\u0013\u001a\u0016\u0012\u0004\u0012\u00020\u0015\u0018\u00010\u0014j\n\u0012\u0004\u0012\u00020\u0015\u0018\u0001`\u0016\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008<\u0010=R\u0015\u0010\u0019\u001a\u0004\u0018\u00010\u001a\u00a2\u0006\n\n\u0002\u00106\u001a\u0004\u0008>\u00105R\u0011\u0010\u001c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008?\u0010*\u00a8\u0006A"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/PerfSightConfig;",
        "",
        "appId",
        "",
        "appName",
        "channel",
        "deviceId",
        "logger",
        "Lcom/bytedance/ttgame/perfsight/adapter/ILogger;",
        "mainProcess",
        "",
        "cache",
        "Lcom/bytedance/ttgame/perfsight/adapter/ICache;",
        "configGet",
        "Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;",
        "agents",
        "",
        "Ljava/lang/Class;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
        "monitor",
        "Ljava/util/ArrayList;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
        "Lkotlin/collections/ArrayList;",
        "headers",
        "Lorg/json/JSONObject;",
        "serverRegion",
        "",
        "graphicLevel",
        "updateVersion",
        "isEmulator",
        "agentPlugins",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;",
        "delayUpload",
        "agentConfigHandler",
        "Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/ILogger;ZLcom/bytedance/ttgame/perfsight/adapter/ICache;Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;Ljava/util/Map;Ljava/util/ArrayList;Lorg/json/JSONObject;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/Map;ZLcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;)V",
        "getAgentConfigHandler",
        "()Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;",
        "getAgentPlugins",
        "()Ljava/util/Map;",
        "getAgents",
        "getAppId",
        "()Ljava/lang/String;",
        "getAppName",
        "getCache",
        "()Lcom/bytedance/ttgame/perfsight/adapter/ICache;",
        "getChannel",
        "getConfigGet",
        "()Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;",
        "getDelayUpload",
        "()Z",
        "getDeviceId",
        "getGraphicLevel",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getHeaders",
        "()Lorg/json/JSONObject;",
        "getLogger",
        "()Lcom/bytedance/ttgame/perfsight/adapter/ILogger;",
        "getMainProcess",
        "getMonitor",
        "()Ljava/util/ArrayList;",
        "getServerRegion",
        "getUpdateVersion",
        "Builder",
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
.field private final agentConfigHandler:Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

.field private final agentPlugins:Ljava/util/Map;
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

.field private final agents:Ljava/util/Map;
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

.field private final appId:Ljava/lang/String;

.field private final appName:Ljava/lang/String;

.field private final cache:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

.field private final channel:Ljava/lang/String;

.field private final configGet:Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

.field private final delayUpload:Z

.field private final deviceId:Ljava/lang/String;

.field private final graphicLevel:Ljava/lang/Integer;

.field private final headers:Lorg/json/JSONObject;

.field private final isEmulator:Z

.field private final logger:Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

.field private final mainProcess:Z

.field private final monitor:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
            ">;"
        }
    .end annotation
.end field

.field private final serverRegion:Ljava/lang/Integer;

.field private final updateVersion:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/ILogger;ZLcom/bytedance/ttgame/perfsight/adapter/ICache;Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;Ljava/util/Map;Ljava/util/ArrayList;Lorg/json/JSONObject;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/Map;ZLcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/bytedance/ttgame/perfsight/adapter/ILogger;",
            "Z",
            "Lcom/bytedance/ttgame/perfsight/adapter/ICache;",
            "Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
            ">;>;",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
            ">;",
            "Lorg/json/JSONObject;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;",
            ">;>;Z",
            "Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->appId:Ljava/lang/String;

    move-object v1, p2

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->appName:Ljava/lang/String;

    move-object v1, p3

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->channel:Ljava/lang/String;

    move-object v1, p4

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->deviceId:Ljava/lang/String;

    move-object v1, p5

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->logger:Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

    move v1, p6

    iput-boolean v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->mainProcess:Z

    move-object v1, p7

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->cache:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    move-object v1, p8

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->configGet:Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

    move-object v1, p9

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->agents:Ljava/util/Map;

    move-object v1, p10

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->monitor:Ljava/util/ArrayList;

    move-object v1, p11

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->headers:Lorg/json/JSONObject;

    move-object v1, p12

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->serverRegion:Ljava/lang/Integer;

    move-object v1, p13

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->graphicLevel:Ljava/lang/Integer;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->updateVersion:Ljava/lang/String;

    move/from16 v1, p15

    iput-boolean v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->isEmulator:Z

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->agentPlugins:Ljava/util/Map;

    move/from16 v1, p17

    iput-boolean v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->delayUpload:Z

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->agentConfigHandler:Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/ILogger;ZLcom/bytedance/ttgame/perfsight/adapter/ICache;Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;Ljava/util/Map;Ljava/util/ArrayList;Lorg/json/JSONObject;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/Map;ZLcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p18}, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/ttgame/perfsight/adapter/ILogger;ZLcom/bytedance/ttgame/perfsight/adapter/ICache;Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;Ljava/util/Map;Ljava/util/ArrayList;Lorg/json/JSONObject;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;ZLjava/util/Map;ZLcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;)V

    return-void
.end method


# virtual methods
.method public final getAgentConfigHandler()Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->agentConfigHandler:Lcom/bytedance/ttgame/perfsight/core/IAgentConfigHandler;

    return-object v0
.end method

.method public final getAgentPlugins()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->agentPlugins:Ljava/util/Map;

    return-object v0
.end method

.method public final getAgents()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->agents:Ljava/util/Map;

    return-object v0
.end method

.method public final getAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->appId:Ljava/lang/String;

    return-object v0
.end method

.method public final getAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public final getCache()Lcom/bytedance/ttgame/perfsight/adapter/ICache;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->cache:Lcom/bytedance/ttgame/perfsight/adapter/ICache;

    return-object v0
.end method

.method public final getChannel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->channel:Ljava/lang/String;

    return-object v0
.end method

.method public final getConfigGet()Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->configGet:Lcom/bytedance/ttgame/perfsight/adapter/IConfigGet;

    return-object v0
.end method

.method public final getDelayUpload()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->delayUpload:Z

    return v0
.end method

.method public final getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public final getGraphicLevel()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->graphicLevel:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getHeaders()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->headers:Lorg/json/JSONObject;

    return-object v0
.end method

.method public final getLogger()Lcom/bytedance/ttgame/perfsight/adapter/ILogger;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->logger:Lcom/bytedance/ttgame/perfsight/adapter/ILogger;

    return-object v0
.end method

.method public final getMainProcess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->mainProcess:Z

    return v0
.end method

.method public final getMonitor()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/ttgame/perfsight/adapter/IMonitor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->monitor:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final getServerRegion()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->serverRegion:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getUpdateVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->updateVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final isEmulator()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/PerfSightConfig;->isEmulator:Z

    return v0
.end method
