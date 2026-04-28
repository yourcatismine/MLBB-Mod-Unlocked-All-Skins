.class Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;
.super Ljava/lang/Object;
.source "SDKPerfsightThermal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ThermalTask"
.end annotation


# static fields
.field private static final CPU_FILTER:Ljava/io/FileFilter;


# instance fields
.field final _activity:Landroid/app/Activity;

.field private _cpuCoreNum:I

.field final _criticalTemp:Ljava/lang/Double;

.field final _gameObject:Ljava/lang/String;

.field private _lastStatus:I

.field final _lightTemp:Ljava/lang/Double;

.field final _moderateTemp:Ljava/lang/Double;

.field final _sandbox:Z

.field final _severeTemp:Ljava/lang/Double;

.field final _statData:I

.field final _updateDuration:I

.field private mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

.field tempAgent:Lcom/bytedance/ttgame/perfsight/TemperatureAgent;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask$1;

    invoke-direct {v0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask$1;-><init>()V

    sput-object v0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->CPU_FILTER:Ljava/io/FileFilter;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;ZILjava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;ILjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->tempAgent:Lcom/bytedance/ttgame/perfsight/TemperatureAgent;

    iput-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

    const/4 v0, -0x1

    iput v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_lastStatus:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_cpuCoreNum:I

    iput-object p1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_sandbox:Z

    iput p3, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_updateDuration:I

    iput-object p4, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_lightTemp:Ljava/lang/Double;

    iput-object p5, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_moderateTemp:Ljava/lang/Double;

    iput-object p6, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_severeTemp:Ljava/lang/Double;

    iput-object p7, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_criticalTemp:Ljava/lang/Double;

    iput p8, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_statData:I

    iput-object p9, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_gameObject:Ljava/lang/String;

    return-void
.end method

.method private sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_sandbox:Z

    const-string v1, "SDKPerfsightThermal"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sendMessage, gameObject:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", method:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", msg:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    if-nez p3, :cond_3

    return-void

    :cond_3
    :try_start_0
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "UnitySendMessage"

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-class v5, Ljava/lang/String;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const-class v5, Ljava/lang/String;

    const/4 v8, 0x2

    aput-object v5, v4, v8

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v6

    aput-object p2, v3, v7

    aput-object p3, v3, v8

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    iget-boolean p2, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_sandbox:Z

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "sendMessage, Throwable: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public GetBatteryTemp()Ljava/lang/Double;
    .locals 5

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

    if-nez v1, :cond_0

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

    :cond_0
    iget-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    const-string/jumbo v2, "temperature"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-double v1, v1

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "GetBatteryTemp, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SDKPerfsightThermal"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-object v0
.end method

.method public GetMaxCpusFreq()J
    .locals 10

    const-string v0, "SDKPerfsightThermal"

    const-wide/32 v1, 0xf4240

    const/4 v3, 0x0

    :goto_0
    iget v4, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_cpuCoreNum:I

    if-ge v3, v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/sys/devices/system/cpu/cpu"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/cpufreq/cpuinfo_max_freq"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v5, 0x0

    :try_start_0
    new-instance v6, Ljava/io/FileReader;

    invoke-direct {v6, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v4, Ljava/io/BufferedReader;

    invoke-direct {v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    cmp-long v5, v7, v1

    if-lez v5, :cond_1

    move-wide v1, v7

    goto/16 :goto_4

    :catchall_0
    move-exception v5

    goto :goto_1

    :catch_0
    move-exception v5

    goto :goto_2

    :catch_1
    move-exception v5

    goto/16 :goto_3

    :catchall_1
    move-exception v4

    move-object v9, v5

    move-object v5, v4

    move-object v4, v9

    goto :goto_1

    :catch_2
    move-exception v4

    move-object v9, v5

    move-object v5, v4

    move-object v4, v9

    goto :goto_2

    :catch_3
    move-exception v4

    move-object v9, v5

    move-object v5, v4

    move-object v4, v9

    goto :goto_3

    :catchall_2
    move-exception v4

    move-object v6, v5

    move-object v5, v4

    move-object v4, v6

    :goto_1
    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "GetMaxCpusFreq, Throwable: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :catch_4
    move-exception v4

    move-object v6, v5

    move-object v5, v4

    move-object v4, v6

    :goto_2
    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "GetMaxCpusFreq, IOException: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :catch_5
    move-exception v4

    move-object v6, v5

    move-object v5, v4

    move-object v4, v6

    :goto_3
    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v7

    if-eqz v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "GetMaxCpusFreq, FileNotFoundException: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/FileNotFoundException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_4
    if-eqz v4, :cond_2

    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_5

    :catchall_3
    nop

    :cond_2
    :goto_5
    if-eqz v6, :cond_3

    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catchall_4
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_4
    :goto_6
    return-wide v1
.end method

.method public getNumberOfCPUCores()I
    .locals 5

    const-string v0, "SDKPerfsightThermal"

    const/4 v1, 0x1

    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/devices/system/cpu/"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->CPU_FILTER:Ljava/io/FileFilter;

    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v2

    array-length v1, v2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getNumberOfCPUCores, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_0
    move-exception v2

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getNumberOfCPUCores, NullPointerException: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/NullPointerException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception v2

    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$000()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getNumberOfCPUCores, SecurityException: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/SecurityException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return v1
.end method

.method public run()V
    .locals 12

    :try_start_0
    iget-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_activity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;

    invoke-direct {v0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;-><init>()V

    iput-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->tempAgent:Lcom/bytedance/ttgame/perfsight/TemperatureAgent;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->onStart()V

    iget-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

    if-nez v0, :cond_1

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->mBatteryChangedIntentFilter:Landroid/content/IntentFilter;

    :cond_1
    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->getNumberOfCPUCores()I

    move-result v0

    iput v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_cpuCoreNum:I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$102(Z)Z

    :cond_2
    :goto_0
    invoke-static {}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal;->access$100()Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    iget v2, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_updateDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/TimeUnit;->sleep(J)V

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    iget-object v5, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->tempAgent:Lcom/bytedance/ttgame/perfsight/TemperatureAgent;

    invoke-virtual {v5, v0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->sampleData(I)Landroid/util/ArrayMap;

    move-result-object v5

    if-eqz v5, :cond_3

    const-string v3, "battery"

    invoke-virtual {v5, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    const-string v4, "cpu"

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    const-string v6, "gpu"

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->GetBatteryTemp()Ljava/lang/Double;

    move-result-object v5

    move-object v11, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v11

    :goto_1
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    cmpg-double v8, v6, v1

    if-gtz v8, :cond_4

    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->GetBatteryTemp()Ljava/lang/Double;

    move-result-object v3

    :cond_4
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    cmpg-double v8, v6, v1

    if-gtz v8, :cond_5

    goto :goto_0

    :cond_5
    iget v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_statData:I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "OnThermalCallback"

    const-string/jumbo v6, "|"

    if-ne v1, v0, :cond_6

    :try_start_1
    const-string v1, "0"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->GetMaxCpusFreq()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_gameObject:Ljava/lang/String;

    invoke-direct {p0, v3, v2, v1}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    iget-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_criticalTemp:Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v1, v7, v9

    if-lez v1, :cond_7

    const/4 v1, 0x4

    goto :goto_2

    :cond_7
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    iget-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_severeTemp:Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v1, v7, v9

    if-lez v1, :cond_8

    const/4 v1, 0x3

    goto :goto_2

    :cond_8
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    iget-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_moderateTemp:Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v1, v7, v9

    if-lez v1, :cond_9

    const/4 v1, 0x2

    goto :goto_2

    :cond_9
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    iget-object v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_lightTemp:Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpl-double v1, v7, v9

    if-lez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_2

    :cond_a
    const/4 v1, 0x0

    :goto_2
    iget v7, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_lastStatus:I

    if-eq v1, v7, :cond_2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "|0"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_gameObject:Ljava/lang/String;

    invoke-direct {p0, v4, v2, v3}, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_lastStatus:I

    goto/16 :goto_0

    :cond_b
    iget-object v0, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->tempAgent:Lcom/bytedance/ttgame/perfsight/TemperatureAgent;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->onStop(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    iget-boolean v1, p0, Lcom/muf/sdk/gsdk/perfsight/SDKPerfsightThermal$ThermalTask;->_sandbox:Z

    if-eqz v1, :cond_c

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "run, Exception : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKPerfsightThermal"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    :goto_3
    return-void
.end method
