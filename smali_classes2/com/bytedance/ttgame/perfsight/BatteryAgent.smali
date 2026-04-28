.class public final Lcom/bytedance/ttgame/perfsight/BatteryAgent;
.super Ljava/lang/Object;
.source "BatteryAgent.kt"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/adapter/IAgent;
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;,
        Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBatteryAgent.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BatteryAgent.kt\ncom/bytedance/ttgame/perfsight/BatteryAgent\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,516:1\n1#2:517\n1849#3,2:518\n*S KotlinDebug\n*F\n+ 1 BatteryAgent.kt\ncom/bytedance/ttgame/perfsight/BatteryAgent\n*L\n291#1:518,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009e\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0007\u0018\u00002\u00020\u00012\u00020\u0002:\u0002KLB\u0005\u00a2\u0006\u0002\u0010\u0003J\u0010\u0010\'\u001a\u00020\"2\u0006\u0010(\u001a\u00020\u0011H\u0002J\u0010\u0010)\u001a\u00020\"2\u0006\u0010(\u001a\u00020\u0011H\u0002J\n\u0010*\u001a\u0004\u0018\u00010\tH\u0003J\u001e\u0010+\u001a\u00020,2\u0014\u0010-\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\"\u0018\u00010.H\u0016J\u0008\u0010/\u001a\u00020\u0011H\u0002J\u0008\u00100\u001a\u00020\"H\u0002J\u0008\u00101\u001a\u00020\u0011H\u0002J\u0008\u00102\u001a\u00020\"H\u0002J\n\u00103\u001a\u0004\u0018\u000104H\u0016J\u0008\u00105\u001a\u00020\u0005H\u0016J\u0012\u00106\u001a\u00020\"2\u0008\u00107\u001a\u0004\u0018\u000108H\u0002J\u0012\u00109\u001a\u00020\u000f2\u0008\u0010:\u001a\u0004\u0018\u00010;H\u0002J\u001a\u0010<\u001a\u00020,2\u0008\u0010=\u001a\u0004\u0018\u00010\u001c2\u0006\u0010>\u001a\u00020?H\u0016J\u0012\u0010@\u001a\u00020,2\u0008\u0010A\u001a\u0004\u0018\u00010BH\u0016J\u0008\u0010C\u001a\u00020,H\u0016J\u0010\u0010D\u001a\u00020,2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010E\u001a\u00020,H\u0002J\u001e\u0010F\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\"\u0018\u00010.2\u0006\u0010G\u001a\u00020?H\u0016J\u0008\u0010H\u001a\u00020,H\u0002J\u0012\u0010I\u001a\u00020,2\u0008\u00107\u001a\u0004\u0018\u000108H\u0002J\u0008\u0010J\u001a\u00020,H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u0008\u0018\u00010\u000bR\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00050\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u0008\u0018\u00010\u0018R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010 R\u000e\u0010!\u001a\u00020\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020%X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006M"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/BatteryAgent;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
        "Landroid/hardware/SensorEventListener;",
        "()V",
        "TAG",
        "",
        "batteryFile",
        "Ljava/io/File;",
        "batteryManager",
        "Landroid/os/BatteryManager;",
        "batteryReceiver",
        "Lcom/bytedance/ttgame/perfsight/BatteryAgent$BatteryReceiver;",
        "batteryTempPaths",
        "",
        "cannotFindFileFromSys",
        "",
        "cost",
        "",
        "dataInvalid",
        "isCharged",
        "isDozeMode",
        "isPowerSave",
        "log",
        "powerReceiver",
        "Lcom/bytedance/ttgame/perfsight/BatteryAgent$PowerReceiver;",
        "sensorManager",
        "Landroid/hardware/SensorManager;",
        "sensorTemperature",
        "Landroid/hardware/Sensor;",
        "startCapacity",
        "temperature",
        "",
        "Ljava/lang/Float;",
        "totalConsumption",
        "",
        "totalConsumption2",
        "unregistered",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "unregisteredSensor",
        "formatCurrent",
        "current",
        "formatCurrent2",
        "getBatterManager",
        "getCacheData",
        "",
        "cache",
        "Landroid/util/ArrayMap;",
        "getCapacity",
        "getCurrent",
        "getCurrentFromFile",
        "getCurrentV2",
        "getDataBeforeEnd",
        "Lorg/json/JSONObject;",
        "getName",
        "getVoltage",
        "context",
        "Landroid/content/Context;",
        "ifCharged",
        "intent",
        "Landroid/content/Intent;",
        "onAccuracyChanged",
        "sensor",
        "accuracy",
        "",
        "onSensorChanged",
        "event",
        "Landroid/hardware/SensorEvent;",
        "onStart",
        "onStop",
        "registerSensorTemp",
        "sampleData",
        "interval",
        "tryFindCurrentFile",
        "unregister",
        "unregisterSensorTemp",
        "BatteryReceiver",
        "PowerReceiver",
        "perfsight_battery_release"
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

.field private batteryFile:Ljava/io/File;

.field private volatile batteryManager:Landroid/os/BatteryManager;

.field private batteryReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

.field private final batteryTempPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cannotFindFileFromSys:Z

.field private cost:J

.field private dataInvalid:Z

.field private isCharged:Z

.field private isDozeMode:Z

.field private isPowerSave:Z

.field private log:Z

.field private powerReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

.field private sensorManager:Landroid/hardware/SensorManager;

.field private sensorTemperature:Landroid/hardware/Sensor;

.field private startCapacity:J

.field private temperature:Ljava/lang/Float;

.field private totalConsumption:D

.field private totalConsumption2:D

.field private unregistered:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private unregisteredSensor:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "BatteryAgent"

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregistered:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregisteredSensor:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->startCapacity:J

    const-string v0, "/sys/class/power_supply/battery/batt_current_now"

    const-string v1, "/sys/class/power_supply/battery/batt_power_meter"

    const-string v2, "/sys/class/power_supply/battery/batt_current"

    const-string v3, "/sys/class/power_supply/battery/current_now"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryTempPaths:Ljava/util/List;

    :try_start_0
    const-string v0, "log.tag.perfsight.battery.log"

    const-string v1, "0"

    invoke-static {v0, v1}, Lcom/bytedance/ttgame/perfsight/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v1, "log on"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->tryFindCurrentFile()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static final synthetic access$getTAG$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$ifCharged(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Landroid/content/Intent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->ifCharged(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isCharged$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isCharged:Z

    return p0
.end method

.method public static final synthetic access$setCharged$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isCharged:Z

    return-void
.end method

.method public static final synthetic access$setDozeMode$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isDozeMode:Z

    return-void
.end method

.method public static final synthetic access$setPowerSave$p(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isPowerSave:Z

    return-void
.end method

.method public static final synthetic access$unregister(Lcom/bytedance/ttgame/perfsight/BatteryAgent;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregister(Landroid/content/Context;)V

    return-void
.end method

.method private final formatCurrent(J)D
    .locals 7

    const-wide/32 v0, -0x989680

    cmp-long v2, p1, v0

    if-ltz v2, :cond_8

    const-wide/32 v0, 0x989680

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lperfsight/ab/a;->a:Lperfsight/ab/a;

    invoke-virtual {v0}, Lperfsight/ab/a;->c()Z

    move-result v1

    const-wide/16 v2, -0x2710

    const/16 v4, 0x3e8

    if-nez v1, :cond_6

    invoke-virtual {v0}, Lperfsight/ab/a;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lperfsight/ab/a;->a()Z

    move-result v0

    const-wide/16 v5, 0x2710

    if-eqz v0, :cond_3

    cmp-long v0, p1, v5

    if-lez v0, :cond_2

    int-to-long v0, v4

    div-long/2addr p1, v0

    :cond_2
    long-to-double p1, p1

    return-wide p1

    :cond_3
    cmp-long v0, p1, v2

    if-gez v0, :cond_4

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    :cond_4
    cmp-long v0, p1, v5

    if-lez v0, :cond_5

    int-to-long v0, v4

    div-long/2addr p1, v0

    :cond_5
    long-to-double p1, p1

    return-wide p1

    :cond_6
    :goto_0
    cmp-long v0, p1, v2

    if-gez v0, :cond_7

    int-to-long v0, v4

    div-long/2addr p1, v0

    :cond_7
    neg-long p1, p1

    long-to-double p1, p1

    return-wide p1

    :cond_8
    :goto_1
    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    return-wide p1
.end method

.method private final formatCurrent2(J)D
    .locals 7

    const-wide/32 v0, -0x989680

    cmp-long v2, p1, v0

    if-ltz v2, :cond_8

    const-wide/32 v0, 0x989680

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lperfsight/ab/a;->a:Lperfsight/ab/a;

    invoke-virtual {v0}, Lperfsight/ab/a;->c()Z

    move-result v1

    const-wide/16 v2, -0x2710

    const/16 v4, 0x3e8

    if-nez v1, :cond_6

    invoke-virtual {v0}, Lperfsight/ab/a;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lperfsight/ab/a;->a()Z

    move-result v0

    const-wide/16 v5, 0x2710

    if-eqz v0, :cond_3

    cmp-long v0, p1, v5

    if-lez v0, :cond_2

    int-to-long v0, v4

    div-long/2addr p1, v0

    :cond_2
    long-to-double p1, p1

    return-wide p1

    :cond_3
    cmp-long v0, p1, v2

    if-gez v0, :cond_4

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    :cond_4
    cmp-long v0, p1, v5

    if-lez v0, :cond_5

    int-to-long v0, v4

    div-long/2addr p1, v0

    :cond_5
    long-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    return-wide p1

    :cond_6
    :goto_0
    cmp-long v0, p1, v2

    if-gez v0, :cond_7

    int-to-long v0, v4

    div-long/2addr p1, v0

    :cond_7
    neg-long p1, p1

    long-to-double p1, p1

    return-wide p1

    :cond_8
    :goto_1
    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    return-wide p1
.end method

.method private final getBatterManager()Landroid/os/BatteryManager;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryManager:Landroid/os/BatteryManager;

    if-nez v0, :cond_2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryManager:Landroid/os/BatteryManager;

    if-nez v0, :cond_1

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "batterymanager"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Landroid/os/BatteryManager;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryManager:Landroid/os/BatteryManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryManager:Landroid/os/BatteryManager;

    return-object v0
.end method

.method private final getCapacity()J
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const-wide/16 v2, -0x1

    if-ge v0, v1, :cond_0

    return-wide v2

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getBatterManager()Landroid/os/BatteryManager;

    move-result-object v0

    if-nez v0, :cond_1

    return-wide v2

    :cond_1
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private final getCurrent()D
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    if-ge v0, v1, :cond_0

    return-wide v2

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getBatterManager()Landroid/os/BatteryManager;

    move-result-object v0

    if-nez v0, :cond_1

    return-wide v2

    :cond_1
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v0

    iget-boolean v2, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    if-eqz v2, :cond_2

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "raw current(service) "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V

    :cond_2
    invoke-direct {p0, v0, v1}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->formatCurrent(J)D

    move-result-wide v0

    return-wide v0
.end method

.method private final getCurrentFromFile()J
    .locals 10

    const-string v0, "getCurrentFromFile failed "

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileReader;

    iget-object v4, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryFile:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    const-string v5, "line"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v1

    if-eqz v5, :cond_0

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    return-wide v0

    :cond_0
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_1

    :catchall_0
    move-exception v2

    move-object v9, v3

    move-object v3, v2

    move-object v2, v9

    goto :goto_0

    :catchall_1
    move-exception v4

    move-object v9, v4

    move-object v4, v2

    move-object v2, v3

    move-object v3, v9

    goto :goto_0

    :catchall_2
    move-exception v3

    move-object v4, v2

    :goto_0
    :try_start_3
    sget-object v5, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    iget-object v7, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->TAG:Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v1

    invoke-virtual {v5, v6}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    :cond_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_2
    :goto_1
    const-wide/16 v0, -0x1

    return-wide v0

    :catchall_3
    move-exception v0

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    :cond_3
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_4
    throw v0
.end method

.method private final getCurrentV2()D
    .locals 9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->cannotFindFileFromSys:Z

    const/4 v1, 0x2

    const-wide/16 v2, -0x1

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getBatterManager()Landroid/os/BatteryManager;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryFile:Ljava/io/File;

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getCurrentFromFile()J

    move-result-wide v4

    iget-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "raw current(file) "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v0, v6}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V

    :cond_2
    cmp-long v0, v4, v2

    if-eqz v0, :cond_3

    move-wide v2, v4

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getBatterManager()Landroid/os/BatteryManager;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0, v1}, Landroid/os/BatteryManager;->getLongProperty(I)J

    move-result-wide v2

    goto :goto_0

    :cond_4
    const-wide/16 v2, 0x0

    :cond_5
    :goto_0
    invoke-direct {p0, v2, v3}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->formatCurrent2(J)D

    move-result-wide v0

    return-wide v0
.end method

.method private final getVoltage(Landroid/content/Context;)D
    .locals 6

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    if-nez p1, :cond_0

    return-wide v0

    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    const/4 v4, 0x0

    const-string v5, "android.intent.action.BATTERY_CHANGED"

    if-lt v2, v3, :cond_1

    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {p1, v4, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    move-result-object p1

    goto :goto_0

    :cond_1
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_2

    return-wide v0

    :cond_2
    const-string v0, "voltage"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    int-to-double v0, p1

    const-wide v2, 0x406b800000000000L    # 220.0

    cmpg-double p1, v0, v2

    if-gez p1, :cond_3

    goto :goto_1

    :cond_3
    const/16 p1, 0x3e8

    int-to-double v2, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    :goto_1
    return-wide v0
.end method

.method private final ifCharged(Landroid/content/Intent;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    const-string v1, "status"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "plugged"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    const/4 v4, 0x5

    if-ne v1, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eq p1, v3, :cond_3

    if-eq p1, v2, :cond_3

    const/4 v2, 0x4

    if-ne p1, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 p1, 0x1

    :goto_3
    if-eqz v1, :cond_4

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0
.end method

.method private final registerSensorTemp()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorTemperature:Landroid/hardware/Sensor;

    const/4 v2, 0x3

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_0
    return-void
.end method

.method private final tryFindCurrentFile()V
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryTempPaths:Ljava/util/List;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-object v4, v1

    :catchall_0
    :goto_0
    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/io/FileReader;

    invoke-direct {v7, v6}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    const-string v8, "br!!.readLine()"

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    xor-int/2addr v8, v0

    if-eqz v8, :cond_1

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmpl-double v1, v8, v10

    if-lez v1, :cond_1

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v8, v0, [Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "find current file "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v8, v2

    invoke-virtual {v1, v8}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V

    :cond_0
    iput-object v6, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryFile:Ljava/io/File;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v1, v4

    move-object v4, v7

    const/4 v3, 0x1

    goto :goto_1

    :catchall_1
    :cond_1
    move-object v1, v4

    :catchall_2
    move-object v4, v7

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_3

    :try_start_5
    iput-boolean v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->cannotFindFileFromSys:Z

    iget-boolean v3, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    if-eqz v3, :cond_3

    sget-object v3, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const-string v5, "can not find current file"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v3

    goto :goto_3

    :cond_3
    :goto_2
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/io/FileReader;->close()V

    :cond_4
    if-eqz v1, :cond_6

    goto :goto_4

    :catchall_4
    move-exception v3

    move-object v4, v1

    :goto_3
    :try_start_6
    sget-object v5, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    iget-object v7, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->TAG:Ljava/lang/String;

    aput-object v7, v6, v2

    const-string v2, "find battery file error"

    aput-object v2, v6, v0

    invoke-virtual {v5, v6}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/io/FileReader;->close()V

    :cond_5
    if-eqz v1, :cond_6

    :goto_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_6
    return-void

    :catchall_5
    move-exception v0

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/io/FileReader;->close()V

    :cond_7
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_8
    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method

.method private final unregister(Landroid/content/Context;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregistered:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

    :cond_1
    return-void
.end method

.method private final unregisterSensorTemp()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregisteredSensor:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorTemperature:Landroid/hardware/Sensor;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorTemperature:Landroid/hardware/Sensor;

    :cond_1
    return-void
.end method


# virtual methods
.method public getCacheData(Landroid/util/ArrayMap;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_5

    const-string v0, "current"

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :cond_0
    const-string v3, "{\n                it[\"cu\u2026nt\"] ?: 0.0\n            }"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-string v0, "current2"

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    if-nez v0, :cond_1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :cond_1
    const-string v5, "{\n                it[\"cu\u2026t2\"] ?: 0.0\n            }"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-string v0, "voltage"

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    if-nez p1, :cond_2

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    :cond_2
    const-string v0, "{\n                it[\"vo\u2026ge\"] ?: 0.0\n            }"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    const/4 p1, 0x1

    cmpl-double v0, v3, v1

    if-lez v0, :cond_3

    cmpl-double v0, v7, v1

    if-lez v0, :cond_3

    iget-wide v9, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption:D

    mul-double v11, v3, v7

    add-double/2addr v9, v11

    iput-wide v9, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption:D

    goto :goto_0

    :cond_3
    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->dataInvalid:Z

    :goto_0
    cmpl-double v0, v5, v1

    if-lez v0, :cond_4

    cmpl-double v0, v7, v1

    if-lez v0, :cond_4

    iget-wide v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption2:D

    mul-double v3, v3, v7

    add-double/2addr v0, v3

    iput-wide v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption2:D

    goto :goto_1

    :cond_4
    iput-boolean p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->dataInvalid:Z

    :cond_5
    :goto_1
    return-void
.end method

.method public getDataBeforeEnd()Lorg/json/JSONObject;
    .locals 10

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isCharged:Z

    const-string v2, "isCharged"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-wide v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->cost:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    const/16 v5, 0x3e8

    int-to-long v5, v5

    div-long/2addr v1, v5

    long-to-double v1, v1

    iget-wide v7, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v7

    const/16 v7, 0xe10

    int-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v7

    invoke-static {v1, v2}, Lcom/bytedance/ttgame/perfsight/core/UtilsKt;->twoDigit(D)D

    move-result-wide v1

    const-string v9, "totalEnergy"

    invoke-virtual {v0, v9, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-wide v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->cost:J

    div-long/2addr v1, v5

    long-to-double v1, v1

    iget-wide v5, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption2:D

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v5

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v7

    invoke-static {v1, v2}, Lcom/bytedance/ttgame/perfsight/core/UtilsKt;->twoDigit(D)D

    move-result-wide v1

    const-string v5, "totalEnergy2"

    invoke-virtual {v0, v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getCapacity()J

    move-result-wide v1

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    iget-wide v3, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->startCapacity:J

    sub-long/2addr v3, v1

    const-string v1, "capacity"

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_1
    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->dataInvalid:Z

    const-string v2, "invalid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isPowerSave:Z

    const-string v2, "lowPower"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->isDozeMode:Z

    const-string v2, "dozeMode"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->temperature:Ljava/lang/Float;

    if-eqz v1, :cond_2

    const-string v2, "temperature"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    sget-object v1, Lcom/bytedance/ttgame/perfsight/status/Display;->INSTANCE:Lcom/bytedance/ttgame/perfsight/status/Display;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/status/Display;->getRefreshRate()F

    move-result v1

    float-to-int v1, v1

    const-string v2, "refreshRate"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    if-eqz v1, :cond_3

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "json.toString()"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, v2}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V

    :cond_3
    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "battery"

    return-object v0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    aget p1, p1, v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->temperature:Ljava/lang/Float;

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregisterSensorTemp()V

    return-void
.end method

.method public onStart()V
    .locals 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x4

    const/16 v3, 0x21

    if-lt v0, v1, :cond_2

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    new-instance v4, Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

    invoke-direct {v4, p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;-><init>(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)V

    iput-object v4, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->powerReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

    const-string v4, "android.os.action.POWER_SAVE_MODE_CHANGED"

    invoke-virtual {v1, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/16 v4, 0x17

    if-lt v0, v4, :cond_0

    const-string v4, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {v1, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :cond_0
    if-lt v0, v3, :cond_1

    sget-object v4, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v4}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_2

    iget-object v5, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->powerReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

    invoke-virtual {v4, v5, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    sget-object v4, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v4}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_2

    iget-object v5, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->powerReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

    invoke-virtual {v4, v5, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_2
    :goto_0
    new-instance v1, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

    invoke-direct {v1, p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;-><init>(Lcom/bytedance/ttgame/perfsight/BatteryAgent;)V

    iput-object v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_6

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    if-lt v0, v3, :cond_3

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->batteryReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$a;

    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_1
    const-string v0, "sensor"

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_4

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->registerSensorTemp()V

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :goto_2
    iput-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->sensorTemperature:Landroid/hardware/Sensor;

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.hardware.SensorManager"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_3
    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getCapacity()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->startCapacity:J

    return-void
.end method

.method public onStop(J)V
    .locals 2

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregister(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->powerReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->powerReceiver:Lcom/bytedance/ttgame/perfsight/BatteryAgent$b;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    iput-wide p1, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->cost:J

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->unregisterSensorTemp()V

    return-void
.end method

.method public sampleData(I)Landroid/util/ArrayMap;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-ge p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getCurrent()D

    move-result-wide v0

    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v2}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getVoltage(Landroid/content/Context;)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const-string v5, "current"

    invoke-interface {p1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const-string v5, "voltage"

    invoke-interface {p1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->getCurrentV2()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    const-string v7, "current2"

    invoke-interface {p1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v6, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->log:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    sget-object v6, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    new-array v8, v7, [Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "format current "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v10, ", current2 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v10, ", voltage "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v8, v10

    invoke-virtual {v6, v8}, Lcom/bytedance/ttgame/perfsight/core/Logger;->v([Ljava/lang/String;)V

    :cond_1
    const-string v6, "energy"

    const-wide/16 v8, 0x0

    cmpl-double v10, v0, v8

    if-lez v10, :cond_2

    cmpl-double v10, v2, v8

    if-lez v10, :cond_2

    mul-double v0, v0, v2

    invoke-static {v0, v1}, Lcom/bytedance/ttgame/perfsight/core/UtilsKt;->twoDigit(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-interface {p1, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v10, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption:D

    add-double/2addr v10, v0

    iput-wide v10, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption:D

    goto :goto_0

    :cond_2
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v7, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->dataInvalid:Z

    :goto_0
    const-string v0, "energy2"

    cmpl-double v1, v4, v8

    if-lez v1, :cond_3

    cmpl-double v1, v2, v8

    if-lez v1, :cond_3

    mul-double v4, v4, v2

    invoke-static {v4, v5}, Lcom/bytedance/ttgame/perfsight/core/UtilsKt;->twoDigit(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v3, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption2:D

    add-double/2addr v3, v1

    iput-wide v3, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->totalConsumption2:D

    goto :goto_1

    :cond_3
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v7, p0, Lcom/bytedance/ttgame/perfsight/BatteryAgent;->dataInvalid:Z

    :goto_1
    return-object p1
.end method
