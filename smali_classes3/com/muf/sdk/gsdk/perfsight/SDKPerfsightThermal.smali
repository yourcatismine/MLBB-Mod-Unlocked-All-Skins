.class public Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;
.super Ljava/lang/Object;
.source "SDKPerfsightThermal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SDKPerfsightThermal"

.field private static criticalTemp:Ljava/lang/Double; = null

.field private static executor:Ljava/util/concurrent/ExecutorService; = null

.field private static gameObject:Ljava/lang/String; = null

.field private static isInited:Z = false

.field private static isRunning:Z = false

.field private static lightTemp:Ljava/lang/Double; = null

.field private static mActivity:Landroid/app/Activity; = null

.field private static moderateTemp:Ljava/lang/Double; = null

.field private static sandbox:Z = false

.field private static severeTemp:Ljava/lang/Double; = null

.field private static statData:I = 0x0

.field private static updateDuration:I = 0x3c


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->lightTemp:Ljava/lang/Double;

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->moderateTemp:Ljava/lang/Double;

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->severeTemp:Ljava/lang/Double;

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->criticalTemp:Ljava/lang/Double;

    const/4 v0, 0x0

    sput v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->statData:I

    sput-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    sput-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->executor:Ljava/util/concurrent/ExecutorService;

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    const-string v0, "Init, parameters: "

    if-eqz p0, :cond_4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    sget-boolean v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    const-string v2, "SDKPerfsightThermal"

    if-eqz v1, :cond_2

    sget-boolean v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    if-eqz v1, :cond_2

    sget-boolean p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Init, isInited : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean p1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", isRunning : "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean p1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void

    :cond_2
    :try_start_0
    sput-object p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->mActivity:Landroid/app/Activity;

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string/jumbo v1, "sandbox"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    const-string v1, "gameObject"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->gameObject:Ljava/lang/String;

    const-string/jumbo v1, "updateDuration"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->updateDuration:I

    const-string v1, "lightTemp"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    sput-object v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->lightTemp:Ljava/lang/Double;

    const-string v1, "moderateTemp"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    sput-object v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->moderateTemp:Ljava/lang/Double;

    const-string/jumbo v1, "severeTemp"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    sput-object v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->severeTemp:Ljava/lang/Double;

    const-string v1, "criticalTemp"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    sput-object v1, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->criticalTemp:Ljava/lang/Double;

    const-string/jumbo v1, "statData"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    sput p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->statData:I

    sget-boolean p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    if-eqz p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const/4 p0, 0x0

    sput-boolean p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    const/4 p0, 0x1

    sput-boolean p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_0
    return-void
.end method

.method public static Start()V
    .locals 12

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    const-string v1, "SDKPerfsightThermal"

    if-eqz v0, :cond_0

    const-string v0, "Start,"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    :try_start_0
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v11, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;

    sget-object v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->mActivity:Landroid/app/Activity;

    sget-boolean v3, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    sget v4, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->updateDuration:I

    sget-object v5, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->lightTemp:Ljava/lang/Double;

    sget-object v6, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->moderateTemp:Ljava/lang/Double;

    sget-object v7, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->severeTemp:Ljava/lang/Double;

    sget-object v8, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->criticalTemp:Ljava/lang/Double;

    sget v9, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->statData:I

    sget-object v10, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->gameObject:Ljava/lang/String;

    move-object v1, v11

    invoke-direct/range {v1 .. v10}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;-><init>(Landroid/app/Activity;ZILjava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;ILjava/lang/String;)V

    invoke-interface {v0, v11}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void

    :cond_2
    :goto_1
    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Start, isInited : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isRunning : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method public static Stop()V
    .locals 3

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    const-string v1, "SDKPerfsightThermal"

    if-eqz v0, :cond_0

    const-string v0, "Stop,"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :try_start_0
    sput-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    sget-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    sget-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    move-result v0

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    if-eqz v0, :cond_2

    const-string v0, "Stop, cancel non-finished tasks"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    if-eqz v0, :cond_3

    const-string v0, "Stop, shutdown finished"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_0
    return-void

    :cond_4
    :goto_1
    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Stop, isInited : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isInited:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isRunning : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->sandbox:Z

    return v0
.end method

.method static synthetic access$100()Z
    .locals 1

    sget-boolean v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    sput-boolean p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->isRunning:Z

    return p0
.end method
