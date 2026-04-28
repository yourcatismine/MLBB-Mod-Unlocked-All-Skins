.class public final Lcom/bytedance/ttgame/perfsight/TemperatureAgent;
.super Ljava/lang/Object;
.source "TemperatureAgent.kt"

# interfaces
.implements Lcom/bytedance/ttgame/perfsight/adapter/IAgent;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTemperatureAgent.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TemperatureAgent.kt\ncom/bytedance/ttgame/perfsight/TemperatureAgent\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,281:1\n13536#2,2:282\n1849#3,2:284\n1849#3,2:286\n*S KotlinDebug\n*F\n+ 1 TemperatureAgent.kt\ncom/bytedance/ttgame/perfsight/TemperatureAgent\n*L\n191#1:282,2\n235#1:284,2\n261#1:286,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\t\n\u0002\u0008\u0006\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0011\u001a\u00020\u0012H\u0002J\u0010\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0014H\u0002J\u0008\u0010\u0016\u001a\u00020\u0014H\u0002J\u001e\u0010\u0017\u001a\u00020\u00122\u0014\u0010\u0018\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u0019H\u0016J\u0008\u0010\u001a\u001a\u00020\u0014H\u0002J\n\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0016J\u0008\u0010\u001d\u001a\u00020\u0014H\u0002J\u0008\u0010\u001e\u001a\u00020\u0004H\u0016J\u0010\u0010\u001f\u001a\u00020\u00062\u0006\u0010\u0015\u001a\u00020\u0014H\u0002J\u0008\u0010 \u001a\u00020\u0012H\u0016J\u0010\u0010!\u001a\u00020\u00122\u0006\u0010\"\u001a\u00020#H\u0016J\u001e\u0010$\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u00192\u0006\u0010%\u001a\u00020\rH\u0017J\u001e\u0010&\u001a\u00020\u00062\u0006\u0010\'\u001a\u00020\u00042\u000c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0008H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006)"
    }
    d2 = {
        "Lcom/bytedance/ttgame/perfsight/TemperatureAgent;",
        "Lcom/bytedance/ttgame/perfsight/adapter/IAgent;",
        "()V",
        "TAG",
        "",
        "cpuDataInvalid",
        "",
        "cpuOtherPaths",
        "",
        "cpuTempFile",
        "Ljava/io/File;",
        "cpuTypes",
        "find",
        "",
        "gpuDataInvalid",
        "gpuTempFile",
        "gpuTypes",
        "findTemperatureFile",
        "",
        "formatTemperature",
        "",
        "temp",
        "getBatteryTemperature",
        "getCacheData",
        "cache",
        "Landroid/util/ArrayMap;",
        "getCpuTemperature",
        "getDataBeforeEnd",
        "Lorg/json/JSONObject;",
        "getGpuTemperature",
        "getName",
        "isTemperatureValid",
        "onStart",
        "onStop",
        "cost",
        "",
        "sampleData",
        "interval",
        "typeMatch",
        "text",
        "list",
        "perfsight_temperature_release"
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

.field private cpuDataInvalid:Z

.field private final cpuOtherPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cpuTempFile:Ljava/io/File;

.field private final cpuTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private find:I

.field private gpuDataInvalid:Z

.field private gpuTempFile:Ljava/io/File;

.field private final gpuTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 28

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, "TemperatureAgent"

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->TAG:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    const-string v2, "cpu-0-0-usr"

    const-string v3, "cpuss-0-usr"

    const-string v4, "cpu0-gold-usr"

    const-string v5, "cpu-thermal"

    const-string v6, "cpu0-thermal"

    filled-new-array {v4, v5, v6, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTypes:Ljava/util/List;

    iput-boolean v1, v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuDataInvalid:Z

    const-string v1, "gpu-usr"

    const-string v2, "gpuss-0-usr"

    const-string v3, "gpu0-usr"

    const-string v4, "gpu-thermal"

    const-string v5, "gpu"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuTypes:Ljava/util/List;

    const-string v2, "/sys/kernel/debug/tegra_thermal/temp_tj"

    const-string v3, "/sys/devices/platform/s5p-tmu/curr_temp"

    const-string v4, "/sys/devices/platform/s5p-tmu/temperature"

    const-string v5, "/sys/devices/platform/coretemp.0/temp2_input"

    const-string v6, "/sys/devices/platform/omap/omap_temp_sensor.0/temperature"

    const-string v7, "/sys/devices/virtual/thermal/thermal_zone7/temp"

    const-string v8, "/sys/devices/virtual/thermal/thermal_zone1/temp"

    const-string v9, "/sys/devices/virtual/thermal/thermal_zone0/temp"

    const-string v10, "/sys/devices/virtual/hwmon/hwmon2/temp1_input"

    const-string v11, "/sys/devices/system/cpu/cpu0/cpufreq/cpu_temp"

    const-string v12, "/sys/devices/system/cpu/cpufreq/cput_attributes/cur_temp"

    const-string v13, "/sys/devices/w1 bus master/w1_master_attempts"

    const-string v14, "/sys/class/hwmon/hwmonX/temp1_input"

    const-string v15, "/sys/devices/system/cpu/cpu0/cpufreq/FakeShmoo_cpu_temp"

    const-string v16, "/sys/class/i2c-adapter/i2c-4/4-004c/temperature"

    const-string v17, "/sys/devices/platform/tegra-i2c.3/i2c-4/4-004c/temperature"

    const-string v18, "/sys/devices/platform/tegra_tmon/temp1_input"

    const-string v19, "/sys/class/hwmon/hwmon0/device/temp1_input"

    const-string v20, "/proc/acpi/thermal_zone/THRM/temperature"

    const-string v21, "/proc/acpi/thermal_zone/THM0/temperature"

    const-string v22, "/sys/class/hwmon/hwmon0/temp1_input"

    const-string v23, "/sys/class/hwmon/hwmon1/temp1_input"

    const-string v24, "/sys/devices/platform/coretemp.0/temp1_input"

    const-string v25, "/sys/htc/cpu_temp"

    const-string v26, "/sys/devices/platform/tegra-i2c.3/i2c-4/4-004c/ext_temperature"

    const-string v27, "sys/devices/platform/tegra-tsensor/tsensor_temperature"

    filled-new-array/range {v2 .. v27}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuOtherPaths:Ljava/util/List;

    return-void
.end method

.method private final findTemperatureFile()V
    .locals 17

    move-object/from16 v1, p0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v6, "/sys/class/thermal/"

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v6, Lcom/bytedance/ttgame/perfsight/TemperatureAgent$a;

    invoke-direct {v6}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent$a;-><init>()V

    invoke-virtual {v0, v6}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_a

    array-length v6, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    move-object v7, v5

    const/4 v8, 0x0

    :goto_0
    const-wide/16 v9, 0x0

    const-string v11, "br!!.readLine()"

    if-ge v8, v6, :cond_6

    :try_start_1
    aget-object v12, v0, v8

    new-instance v13, Ljava/io/FileReader;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v15, "/type"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    new-instance v7, Ljava/io/BufferedReader;

    invoke-direct {v7, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    xor-int/2addr v14, v4

    if-eqz v14, :cond_4

    iget-boolean v14, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const-string v15, "/temp"

    if-eqz v14, :cond_2

    :try_start_4
    iget-object v14, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTypes:Ljava/util/List;

    invoke-direct {v1, v5, v14}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->typeMatch(Ljava/lang/String;Ljava/util/List;)Z

    move-result v14

    if-eqz v14, :cond_2

    new-instance v14, Ljava/io/FileReader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v14, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :try_start_5
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v14}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    xor-int/2addr v7, v4

    if-eqz v7, :cond_0

    move-object/from16 v16, v5

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-direct {v1, v4, v5}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->formatTemperature(D)D

    move-result-wide v3

    cmpl-double v5, v3, v9

    if-lez v5, :cond_1

    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTempFile:Ljava/io/File;

    iget v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->find:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->find:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    move-object v5, v2

    move-object v7, v14

    goto/16 :goto_5

    :cond_0
    move-object/from16 v16, v5

    :cond_1
    move-object v5, v2

    move-object v13, v14

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v5, v2

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v5, v7

    :goto_1
    move-object v13, v14

    goto/16 :goto_a

    :cond_2
    move-object/from16 v16, v5

    move-object v5, v7

    :goto_2
    :try_start_7
    iget-boolean v2, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuDataInvalid:Z

    if-eqz v2, :cond_5

    iget-object v2, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuTypes:Ljava/util/List;

    move-object/from16 v3, v16

    invoke-direct {v1, v3, v2}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->typeMatch(Ljava/lang/String;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v7, Ljava/io/FileReader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :try_start_8
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    :try_start_9
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    xor-int/2addr v4, v5

    if-eqz v4, :cond_3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-direct {v1, v3, v4}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->formatTemperature(D)D

    move-result-wide v3

    cmpl-double v5, v3, v9

    if-lez v5, :cond_3

    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuDataInvalid:Z

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuTempFile:Ljava/io/File;

    iget v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->find:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->find:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    move-object v5, v2

    goto :goto_5

    :cond_3
    move-object v5, v2

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v5, v2

    :goto_3
    move-object v13, v7

    goto/16 :goto_a

    :catchall_3
    move-exception v0

    goto/16 :goto_a

    :cond_4
    move-object v5, v7

    :cond_5
    move-object v7, v13

    :goto_4
    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x1

    goto/16 :goto_0

    :catchall_4
    move-exception v0

    move-object v5, v7

    goto/16 :goto_a

    :catchall_5
    move-exception v0

    move-object v2, v5

    move-object v5, v7

    goto :goto_8

    :cond_6
    :goto_5
    :try_start_a
    iget-boolean v0, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    if-eqz v0, :cond_8

    iget-object v0, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuOtherPaths:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v13, Ljava/io/FileReader;

    invoke-direct {v13, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    :try_start_b
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :try_start_c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    if-eqz v5, :cond_7

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-direct {v1, v4, v5}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->formatTemperature(D)D

    move-result-wide v4

    cmpl-double v6, v4, v9

    if-lez v6, :cond_7

    const/4 v4, 0x0

    iput-boolean v4, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    iput-object v3, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTempFile:Ljava/io/File;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_7

    :cond_7
    move-object v5, v2

    move-object v7, v13

    goto :goto_6

    :catchall_6
    move-exception v0

    goto :goto_9

    :cond_8
    move-object v2, v5

    move-object v13, v7

    :goto_7
    if-eqz v13, :cond_9

    invoke-virtual {v13}, Ljava/io/FileReader;->close()V

    :cond_9
    if-eqz v2, :cond_c

    goto :goto_b

    :catchall_7
    move-exception v0

    goto :goto_3

    :cond_a
    :try_start_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "null cannot be cast to non-null type kotlin.Array<java.io.File>"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    :catchall_8
    move-exception v0

    move-object v2, v5

    :goto_8
    move-object v13, v5

    :goto_9
    move-object v5, v2

    :goto_a
    :try_start_e
    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    iget-object v4, v1, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->TAG:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v4, v3, v6

    const-string v4, "findCpuTempFilePath error"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v2, v3}, Lcom/bytedance/ttgame/perfsight/core/Logger;->e([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    if-eqz v13, :cond_b

    invoke-virtual {v13}, Ljava/io/FileReader;->close()V

    :cond_b
    if-eqz v5, :cond_c

    move-object v2, v5

    :goto_b
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_c
    return-void

    :catchall_9
    move-exception v0

    if-eqz v13, :cond_d

    invoke-virtual {v13}, Ljava/io/FileReader;->close()V

    :cond_d
    if-eqz v5, :cond_e

    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    :cond_e
    goto :goto_d

    :goto_c
    throw v0

    :goto_d
    goto :goto_c
.end method

.method private final formatTemperature(D)D
    .locals 5

    const-wide/16 v0, 0x0

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpg-double v4, p1, v0

    if-gez v4, :cond_0

    return-wide v2

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->isTemperatureValid(D)Z

    move-result v0

    if-eqz v0, :cond_1

    return-wide p1

    :cond_1
    const/16 v0, 0x3e8

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double v0, p1, v0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->isTemperatureValid(D)Z

    move-result v4

    if-eqz v4, :cond_2

    return-wide v0

    :cond_2
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    cmpl-double v4, p1, v0

    if-lez v4, :cond_3

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    div-double/2addr p1, v0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->isTemperatureValid(D)Z

    move-result v0

    if-eqz v0, :cond_3

    return-wide p1

    :cond_3
    return-wide v2
.end method

.method private final getBatteryTemperature()D
    .locals 4

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/bytedance/ttgame/perfsight/core/ContextProvider;->Companion:Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/perfsight/core/ContextProvider$Companion;->get()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v2

    :cond_0
    const/4 v0, 0x0

    if-eqz v2, :cond_1

    const-string v1, "temperature"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    :cond_1
    int-to-double v0, v0

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    return-wide v0
.end method

.method private final getCpuTemperature()D
    .locals 10

    const-string v0, "getCpuTemperature failed "

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    if-nez v1, :cond_4

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileReader;

    iget-object v4, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTempFile:Ljava/io/File;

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

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-direct {p0, v5, v6}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->formatTemperature(D)D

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

    iget-object v7, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->TAG:Ljava/lang/String;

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
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_1

    :catchall_3
    move-exception v0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    :cond_2
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_3
    throw v0

    :cond_4
    :goto_1
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method private final getGpuTemperature()D
    .locals 10

    const-string v0, "getGpuTemperature failed "

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuDataInvalid:Z

    if-nez v1, :cond_4

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileReader;

    iget-object v4, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuTempFile:Ljava/io/File;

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

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-direct {p0, v5, v6}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->formatTemperature(D)D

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

    iget-object v7, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->TAG:Ljava/lang/String;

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
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_1

    :catchall_3
    move-exception v0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/io/FileReader;->close()V

    :cond_2
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :cond_3
    throw v0

    :cond_4
    :goto_1
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0
.end method

.method private final isTemperatureValid(D)Z
    .locals 3

    const-wide/high16 v0, -0x3fc2000000000000L    # -30.0

    cmpg-double v2, v0, p1

    if-gtz v2, :cond_0

    const-wide v0, 0x406f400000000000L    # 250.0

    cmpg-double v2, p1, v0

    if-gtz v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private final typeMatch(Ljava/lang/String;Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getCacheData(Landroid/util/ArrayMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public getDataBeforeEnd()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    const-string v2, "cpuTempInvalid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuDataInvalid:Z

    const-string v2, "gpuTempInvalid"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "temperature"

    return-object v0
.end method

.method public onStart()V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->findTemperatureFile()V

    iget-object v2, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTempFile:Ljava/io/File;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    :cond_1
    iput-boolean v4, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    :cond_2
    iget-object v2, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuTempFile:Ljava/io/File;

    if-eqz v2, :cond_4

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_5

    :cond_4
    iput-boolean v4, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    :cond_5
    sget-object v2, Lcom/bytedance/ttgame/perfsight/core/Logger;->INSTANCE:Lcom/bytedance/ttgame/perfsight/core/Logger;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->TAG:Ljava/lang/String;

    aput-object v6, v5, v3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "find cpu temp file "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuTempFile:Ljava/io/File;

    const/4 v7, 0x0

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v6

    goto :goto_2

    :cond_6
    move-object v6, v7

    :goto_2
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->cpuDataInvalid:Z

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuTempFile:Ljava/io/File;

    if-eqz v8, :cond_7

    invoke-virtual {v8}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v7

    :cond_7
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->gpuDataInvalid:Z

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", cost "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v4

    invoke-virtual {v2, v5}, Lcom/bytedance/ttgame/perfsight/core/Logger;->d([Ljava/lang/String;)V

    return-void
.end method

.method public onStop(J)V
    .locals 0

    return-void
.end method

.method public sampleData(I)Landroid/util/ArrayMap;
    .locals 2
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

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->getCpuTemperature()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "cpu"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->getGpuTemperature()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "gpu"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/bytedance/ttgame/perfsight/TemperatureAgent;->getBatteryTemperature()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "battery"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method
