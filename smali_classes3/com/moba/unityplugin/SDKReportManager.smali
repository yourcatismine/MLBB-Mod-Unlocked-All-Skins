.class public Lcom/moba/unityplugin/SDKReportManager;
.super Ljava/lang/Object;
.source "SDKReportManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SDKReportManager"

.field private static mInstance:Lcom/moba/unityplugin/SDKReportManager;


# instance fields
.field private mIsReportColdStartEnable:I

.field private mPersistentAssetsDataPath:Ljava/lang/String;

.field private mTotalMemory:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    const-string v0, ""

    iput-object v0, p0, Lcom/moba/unityplugin/SDKReportManager;->mPersistentAssetsDataPath:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/moba/unityplugin/SDKReportManager;->mIsReportColdStartEnable:I

    return-void
.end method

.method public static getInstance()Lcom/moba/unityplugin/SDKReportManager;
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/SDKReportManager;->mInstance:Lcom/moba/unityplugin/SDKReportManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/moba/unityplugin/SDKReportManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/moba/unityplugin/SDKReportManager;->mInstance:Lcom/moba/unityplugin/SDKReportManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/moba/unityplugin/SDKReportManager;

    invoke-direct {v1}, Lcom/moba/unityplugin/SDKReportManager;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/SDKReportManager;->mInstance:Lcom/moba/unityplugin/SDKReportManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/moba/unityplugin/SDKReportManager;->mInstance:Lcom/moba/unityplugin/SDKReportManager;

    return-object v0
.end method


# virtual methods
.method public GetPersistentAssetsDataPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/moba/unityplugin/SDKReportManager;->mPersistentAssetsDataPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/SDKReportManager;->mPersistentAssetsDataPath:Ljava/lang/String;

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/SDKReportManager;->mPersistentAssetsDataPath:Ljava/lang/String;

    return-object v0
.end method

.method public SetPersistentAssetsDataPath(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/SDKReportManager;->mPersistentAssetsDataPath:Ljava/lang/String;

    return-void
.end method

.method public reportColdStartApp(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 16

    move-object/from16 v0, p0

    iget v1, v0, Lcom/moba/unityplugin/SDKReportManager;->mIsReportColdStartEnable:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const-string v1, "_REPORT_COLDSTART_"

    const-string v2, "1"

    move-object/from16 v3, p1

    invoke-static {v3, v1, v2}, Lcom/moba/unityplugin/Utile;->GetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/moba/unityplugin/SDKReportManager;->mIsReportColdStartEnable:I

    goto :goto_0

    :cond_0
    move-object/from16 v3, p1

    :goto_0
    iget v1, v0, Lcom/moba/unityplugin/SDKReportManager;->mIsReportColdStartEnable:I

    if-nez v1, :cond_1

    return-void

    :cond_1
    const-string/jumbo v4, "sdk_coldstartapp_elapsedtime_log"

    move-object/from16 v3, p1

    move-object/from16 v5, p2

    move/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    move-wide/from16 v12, p9

    move-wide/from16 v14, p11

    invoke-static/range {v3 .. v15}, Lcom/moba/unityplugin/SDKCommonReport;->SendColdStartReport(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public reportColdStartApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 13

    const/4 v3, 0x0

    const-string v8, ""

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-virtual/range {v0 .. v12}, Lcom/moba/unityplugin/SDKReportManager;->reportColdStartApp(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public reportColdStartAppVerify(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 13

    const/4 v3, 0x0

    const-string v4, ""

    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-wide/from16 v9, p6

    move-wide/from16 v11, p8

    invoke-virtual/range {v0 .. v12}, Lcom/moba/unityplugin/SDKReportManager;->reportColdStartApp(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V

    return-void
.end method

.method public reportExtract(Landroid/app/Activity;Ljava/lang/String;JLjava/lang/String;IIILjava/lang/String;)V
    .locals 12

    move-object v1, p0

    move-object v2, p1

    const-string v3, "SDKReportManager"

    const-string v0, "reportExtract, freeMemory: "

    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->GetMaxCpusFreq()I

    move-result v4

    iget v5, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    if-gtz v5, :cond_0

    invoke-static {p1}, Lcom/moba/unityplugin/AndroidUtile;->GetTotalMemory(Landroid/app/Activity;)J

    move-result-wide v5

    long-to-int v6, v5

    iput v6, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    :cond_0
    invoke-static {p1}, Lcom/moba/unityplugin/AndroidUtile;->GetFreeMemory(Landroid/app/Activity;)J

    move-result-wide v5

    long-to-int v6, v5

    iget v5, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    if-lez v5, :cond_1

    if-gtz v6, :cond_4

    :cond_1
    :try_start_0
    new-instance v5, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v5}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    const-string v7, "activity"

    invoke-virtual {p1, v7}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager;

    invoke-virtual {v7, v5}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget v7, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x44800000    # 1024.0f

    if-gtz v7, :cond_2

    iget-wide v10, v5, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    long-to-float v7, v10

    mul-float v7, v7, v8

    div-float/2addr v7, v9

    div-float/2addr v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    :cond_2
    if-gtz v6, :cond_3

    iget-wide v10, v5, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    long-to-float v5, v10

    mul-float v5, v5, v8

    div-float/2addr v5, v9

    div-float/2addr v5, v9

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " MB / "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " MB"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "reportExtract, MemoryInfo, Throwable: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    new-instance v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    invoke-direct {v0}, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;-><init>()V

    move-wide v7, p3

    iput-wide v7, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipTotalTimeMS:J

    move-object/from16 v3, p5

    iput-object v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipErrorFile:Ljava/lang/String;

    move-object/from16 v3, p9

    iput-object v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mUnzipVersion:Ljava/lang/String;

    iput v4, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mCPUMaxFreq:I

    iget v3, v1, Lcom/moba/unityplugin/SDKReportManager;->mTotalMemory:I

    iput v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mSystemMemory:I

    iput v6, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mAvailableMemory:I

    move/from16 v3, p6

    iput v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPSSBegin:I

    move/from16 v3, p7

    iput v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mPSSEnd:I

    move/from16 v3, p8

    iput v3, v0, Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;->mThreadCount:I

    new-instance v3, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;

    invoke-virtual {p0}, Lcom/moba/unityplugin/SDKReportManager;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v4

    move-object v5, p2

    invoke-direct {v3, p1, v4, p2}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/moba/unityplugin/SDKReportClientBridge$LogExtraInfo;

    const/4 v4, 0x0

    aput-object v0, v2, v4

    invoke-virtual {v3, v2}, Lcom/moba/unityplugin/SDKReportManager$QueryPackageSizeTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
