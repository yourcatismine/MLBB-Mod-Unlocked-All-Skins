.class public final Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;
.super Ljava/lang/Object;
.source "ThermalPluginV2.kt"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u000c\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\nH\u0002J\u0008\u0010\u001e\u001a\u00020\u0004H\u0016J\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0012\u0010\u001f\u001a\u00020\u001c2\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u001e\u0010 \u001a\u00020\u001c2\u0014\u0010!\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020#\u0018\u00010\"H\u0016J\u0008\u0010$\u001a\u00020\u001cH\u0016J\u0008\u0010%\u001a\u00020\u001cH\u0016J\u0010\u0010&\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020#H\u0002J\u0010\u0010(\u001a\u00020\u001c2\u0006\u0010)\u001a\u00020\nH\u0002J\u0010\u0010*\u001a\u00020\u001c2\u0006\u0010+\u001a\u00020\nH\u0002J\u000e\u0010,\u001a\u00020\u001c2\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010-\u001a\u00020\u001c2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0008\u0010.\u001a\u00020\u001cH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0011\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0012R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006/"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgentPlugin;",
        "()V",
        "TAG",
        "",
        "callback",
        "Lcom/bytedance/ttgame/perfsight/IThermalCallback;",
        "context",
        "Landroid/content/Context;",
        "eventInterval",
        "",
        "executor",
        "Ljava/util/concurrent/Executor;",
        "gameTurboCallback",
        "Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;",
        "isOpen",
        "",
        "lastEvent",
        "Ljava/lang/Integer;",
        "lastEventTime",
        "",
        "listener",
        "",
        "overHeatThreholdLimit",
        "overHeatThreholdModerate",
        "powerManager",
        "Landroid/os/PowerManager;",
        "callbackEvent",
        "",
        "event",
        "getDesc",
        "onInit",
        "onSampleData",
        "data",
        "Landroid/util/ArrayMap;",
        "",
        "onStart",
        "onStop",
        "scaleByCpuTemp",
        "temp",
        "scaleByGameTurbo",
        "frequency",
        "scaleByPm",
        "status",
        "setEventCallback",
        "setExecutor",
        "updateConfig",
        "perfsight_thermal_release"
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
.field private final TAG:Ljava/lang/String;

.field private callback:Lcom/bytedance/ttgame/perfsight/IThermalCallback;

.field private context:Landroid/content/Context;

.field private eventInterval:I

.field private executor:Ljava/util/concurrent/Executor;

.field private gameTurboCallback:Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;

.field private isOpen:Z

.field private lastEvent:Ljava/lang/Integer;

.field private lastEventTime:J

.field private listener:Ljava/lang/Object;

.field private overHeatThreholdLimit:I

.field private overHeatThreholdModerate:I

.field private powerManager:Landroid/os/PowerManager;


# direct methods
.method public static synthetic $r8$lambda$BIT99anjYLYBOlUFAoBv04UpuA4(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent$lambda-3(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$GrkPRDzw-pVOLqod-u_HRAMlrmw(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->onStart$lambda-2(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ThermalPlugin"

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    const/16 v0, 0x2710

    iput v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->eventInterval:I

    const/16 v0, 0x32

    iput v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdModerate:I

    const/16 v0, 0x41

    iput v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdLimit:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen:Z

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->lastEvent:Ljava/lang/Integer;

    return-void
.end method

.method public static final synthetic access$scaleByGameTurbo(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->scaleByGameTurbo(I)V

    return-void
.end method

.method private final callbackEvent(I)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->executor:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$$ExternalSyntheticLambda0;-><init>(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private static final callbackEvent$lambda-3(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V
    .locals 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->lastEventTime:J

    sub-long v2, v0, v2

    iget v4, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->eventInterval:I

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    iget-object v2, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->lastEvent:Ljava/lang/Integer;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq p1, v2, :cond_2

    :goto_0
    iget-object v2, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callback:Lcom/bytedance/ttgame/perfsight/IThermalCallback;

    if-eqz v2, :cond_1

    invoke-interface {v2, p1}, Lcom/bytedance/ttgame/perfsight/IThermalCallback;->onEvent(I)V

    :cond_1
    iput-wide v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->lastEventTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-object p0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    aput-object p0, v1, v2

    const/4 p0, 0x1

    const-string v2, "callback error"

    aput-object v2, v1, p0

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method private static final onStart$lambda-2(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;I)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->scaleByPm(I)V

    return-void
.end method

.method private final scaleByCpuTemp(D)V
    .locals 3

    iget v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdLimit:I

    int-to-double v0, v0

    cmpl-double v2, p1, v0

    if-lez v2, :cond_0

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdModerate:I

    int-to-double v0, v0

    cmpl-double v2, p1, v0

    if-lez v2, :cond_1

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    :goto_0
    return-void
.end method

.method private final scaleByGameTurbo(I)V
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    :goto_0
    return-void
.end method

.method private final scaleByPm(I)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0, v2}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v2}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, v2}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0, v0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0, v0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :pswitch_5
    invoke-direct {p0, v1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    goto :goto_0

    :pswitch_6
    invoke-direct {p0, v1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callbackEvent(I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final updateConfig()V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    :try_start_0
    sget-object v3, Lcom/bytedance/ttgame/perfsight/PerfSight;->Companion:Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;

    invoke-virtual {v3}, Lcom/bytedance/ttgame/perfsight/PerfSight$Companion;->instance()Lcom/bytedance/ttgame/perfsight/PerfSight;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/ttgame/perfsight/PerfSight;->getPlugins()Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->getDesc()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_0

    const-string v4, "event_interval"

    iget v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->eventInterval:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->eventInterval:I

    const-string v4, "over_heat_moderate"

    iget v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdModerate:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdModerate:I

    const-string v4, "over_heat_limit"

    iget v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdLimit:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->overHeatThreholdLimit:I

    const-string v4, "open"

    iget-boolean v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen:Z

    sget-object v4, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v5, v2, [Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    aput-object v6, v5, v1

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "json.toString()"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object v3, v5, v0

    invoke-virtual {v4, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    sget-object v4, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v2, v2, [Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    aput-object v5, v2, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "get config failed "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    invoke-virtual {v4, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public getDesc()Ljava/lang/String;
    .locals 1

    const-string v0, "thermal"

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen:Z

    return v0
.end method

.method public onInit(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->context:Landroid/content/Context;

    iget-object p1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->executor:Ljava/util/concurrent/Executor;

    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Executor;

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->executor:Ljava/util/concurrent/Executor;

    :cond_0
    return-void
.end method

.method public onSampleData(Landroid/util/ArrayMap;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "cpu"

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_1

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->scaleByCpuTemp(D)V

    :cond_1
    return-void
.end method

.method public onStart()V
    .locals 7

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->updateConfig()V

    invoke-virtual {p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-lt v0, v1, :cond_3

    :try_start_0
    new-instance v0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$$ExternalSyntheticLambda1;-><init>(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;)V

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->listener:Ljava/lang/Object;

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->context:Landroid/content/Context;

    if-eqz v0, :cond_1

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Landroid/os/PowerManager;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->powerManager:Landroid/os/PowerManager;

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->executor:Ljava/util/concurrent/Executor;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->listener:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v5, Landroid/os/PowerManager$OnThermalStatusChangedListener;

    invoke-virtual {v0, v1, v5}, Landroid/os/PowerManager;->addThermalStatusListener(Ljava/util/concurrent/Executor;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->listener:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Landroid/os/PowerManager$OnThermalStatusChangedListener;

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->addThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    aput-object v6, v5, v3

    const-string v6, "register thermal class failed"

    aput-object v6, v5, v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v4

    invoke-virtual {v1, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :cond_3
    :goto_1
    :try_start_1
    new-instance v0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$onStart$2;

    invoke-direct {v0, p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2$onStart$2;-><init>(Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;)V

    check-cast v0, Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->gameTurboCallback:Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;

    invoke-static {}, Lcom/bytedance/frameworks/gpm/gameturbo/GameTurbo;->getInstance()Lcom/bytedance/frameworks/gpm/gameturbo/IGameTurbo;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->gameTurboCallback:Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;

    invoke-interface {v0, v1}, Lcom/bytedance/frameworks/gpm/gameturbo/IGameTurbo;->registerCallback(Lcom/bytedance/frameworks/gpm/gameturbo/GameTurboCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v4, v4, [Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    aput-object v5, v4, v3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "register callback failed for game turbo, "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v2

    invoke-virtual {v1, v4}, Lcom/bytedance/ttgame/perfsight/core/Logger;->w([Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public onStop()V
    .locals 5

    invoke-virtual {p0}, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->listener:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->powerManager:Landroid/os/PowerManager;

    if-eqz v1, :cond_1

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Landroid/os/PowerManager$OnThermalStatusChangedListener;

    invoke-virtual {v1, v0}, Landroid/os/PowerManager;->removeThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->TAG:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "unregister thermal class failed"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setEventCallback(Lcom/bytedance/ttgame/perfsight/IThermalCallback;)V
    .locals 1

    const-string v0, "callback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->callback:Lcom/bytedance/ttgame/perfsight/IThermalCallback;

    return-void
.end method

.method public final setExecutor(Ljava/util/concurrent/Executor;)V
    .locals 1

    const-string v0, "executor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/ThermalPluginV2;->executor:Ljava/util/concurrent/Executor;

    return-void
.end method
