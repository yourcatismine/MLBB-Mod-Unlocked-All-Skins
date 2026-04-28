.class public Lcom/bytedance/apm6/hub/config/c;
.super Ljava/lang/Object;
.source "DiskConfigManager.java"

# interfaces
.implements Lcom/bytedance/apm6/disk/config/b;


# static fields
.field private static final a:I = 0x64

.field private static final b:I = 0x32

.field private static final c:I = 0x14

.field private static final d:I = 0x32


# instance fields
.field private e:Lcom/bytedance/apm6/disk/config/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm6/hub/config/internal/b;->init()V

    invoke-static {}, Lcom/bytedance/apm6/hub/config/internal/b;->getInstance()Lcom/bytedance/apm6/hub/config/internal/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm6/hub/config/c$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/c$1;-><init>(Lcom/bytedance/apm6/hub/config/c;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/hub/config/internal/b;->registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/c;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/c;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 6

    const-string p2, "performance_modules"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string p2, "disk"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    const-string v0, "parseConfig:"

    const-string v1, "APM-Disk"

    if-eqz p2, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    new-instance p2, Lcom/bytedance/apm6/disk/config/a;

    invoke-direct {p2}, Lcom/bytedance/apm6/disk/config/a;-><init>()V

    const-string v2, "enable_collect_apm6"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setEnable(Z)V

    const-string v2, "enable_upload"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_3

    const/4 v3, 0x1

    :cond_3
    invoke-virtual {p2, v3}, Lcom/bytedance/apm6/disk/config/a;->setSample(Z)V

    const-string v2, "dump_threshold"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-wide/16 v4, 0x400

    if-lez v3, :cond_4

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    mul-long v2, v2, v4

    mul-long v2, v2, v4

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm6/disk/config/a;->setDiskThresholdBytes(J)V

    :cond_4
    const-string v2, "abnormal_folder_size"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    mul-long v2, v2, v4

    mul-long v2, v2, v4

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm6/disk/config/a;->setFolderThresholdBytes(J)V

    :cond_5
    const-string v2, "abnormal_file_size"

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    int-to-long v2, v2

    mul-long v2, v2, v4

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm6/disk/config/a;->setFileThresholdBytes(J)V

    const-string v2, "dump_top_count"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_6

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setReportMaxCount(I)V

    :cond_6
    const-string v2, "dump_outdated_count"

    const/16 v3, 0x32

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setReportMaxOutdatedCount(I)V

    const-string v2, "dump_top_file_count"

    const/16 v4, 0x14

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setReportMaxTopCount(I)V

    const-string v2, "dump_exception_dir_count"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setReportExceptionDirMaxCount(I)V

    const-string v2, "outdated_days"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_7

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v2, v2

    const-wide/32 v4, 0x5265c00

    mul-long v2, v2, v4

    invoke-virtual {p2, v2, v3}, Lcom/bytedance/apm6/disk/config/a;->setOutdatedIntervalMs(J)V

    :cond_7
    const-string v2, "disk_customed_paths"

    invoke-static {p1, v2}, Lcom/bytedance/apm/util/w;->parseMapList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setCustomRelativePaths(Ljava/util/List;)V

    const-string v2, "ignored_relative_paths"

    invoke-static {p1, v2}, Lcom/bytedance/apm/util/w;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/bytedance/apm6/disk/config/a;->setIgnoredRelativePaths(Ljava/util/List;)V

    iput-object p2, p0, Lcom/bytedance/apm6/hub/config/c;->e:Lcom/bytedance/apm6/disk/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_8

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    invoke-static {}, Lcom/bytedance/apm6/disk/c;->getInstance()Lcom/bytedance/apm6/disk/c;

    move-result-object p1

    invoke-virtual {p0}, Lcom/bytedance/apm6/hub/config/c;->getConfig()Lcom/bytedance/apm6/disk/config/a;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/apm6/disk/c;->updateConfig(Lcom/bytedance/apm6/disk/config/a;)V

    return-void
.end method


# virtual methods
.method public getConfig()Lcom/bytedance/apm6/disk/config/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/c;->e:Lcom/bytedance/apm6/disk/config/a;

    return-object v0
.end method
