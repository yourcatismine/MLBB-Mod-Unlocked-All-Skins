.class public Lcom/bytedance/crash/runtime/ConfigManager;
.super Ljava/lang/Object;
.source "ConfigManager.java"


# static fields
.field private static final BLOCK_MONITOR_INTERVAL:J = 0x3e8L

.field private static final BLOCK_MONITOR_MIN_INTERVAL:J = 0xaL

.field private static final LAUNCH_CRASH_INTERVAL:J = 0x1f40L

.field public static final LOG_TYPE_ALL_STACK:Ljava/lang/String; = "npth_enable_all_thread_stack"

.field private static sApmExists:Z = true

.field private static sConfigManager:Lcom/bytedance/services/slardar/config/IConfigManager;


# instance fields
.field private mAlogUploadUrl:Ljava/lang/String;

.field private volatile mAnrCheckInterval:J

.field private mApmConfigUrl:Ljava/lang/String;

.field private mAsanReportUploadUrl:Ljava/lang/String;

.field private mBlockMonitorEnable:Z

.field private mBlockMonitorInterval:J

.field private mCoreDumpUrl:Ljava/lang/String;

.field private mDelayTime:J

.field private mEnableCorefile:Z

.field private mEncryptImpl:Lcom/bytedance/crash/IEncrypt;

.field private mEnsureEnable:Z

.field private mEnsureWithLogcat:Z

.field private final mEventUploadUrl:Ljava/lang/String;

.field private mExceptionUploadUrl:Ljava/lang/String;

.field private mExceptionZipUploadUrl:Ljava/lang/String;

.field private mIsDebugMode:Z

.field private mIsEngMode:Z

.field private mJavaCrashUploadUrl:Ljava/lang/String;

.field private mLaunchCrashInterval:J

.field private mLaunchCrashUploadUrl:Ljava/lang/String;

.field private mLogcatDumpCount:I

.field private mLogcatLevel:I

.field private final mNativeCrashMiniDump:Z

.field private mNativeCrashUploadUrl:Ljava/lang/String;

.field private mNativeMemUrl:Ljava/lang/String;

.field private final mQuotaStateUrl:Ljava/lang/String;

.field private mThreadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private mUploadCheckCoreDumpUrl:Ljava/lang/String;

.field private reportErrorEnable:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->reportErrorEnable:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mNativeMemUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mCoreDumpUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mUploadCheckCoreDumpUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mJavaCrashUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionZipUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEventUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mNativeCrashUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAlogUploadUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mApmConfigUrl:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAsanReportUploadUrl:Ljava/lang/String;

    const-string v1, "/monitor/collect/quota_status"

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mQuotaStateUrl:Ljava/lang/String;

    const-wide/16 v1, 0x1f40

    iput-wide v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashInterval:J

    new-instance v1, Lcom/bytedance/crash/runtime/ConfigManager$1;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/runtime/ConfigManager$1;-><init>(Lcom/bytedance/crash/runtime/ConfigManager;)V

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEncryptImpl:Lcom/bytedance/crash/IEncrypt;

    const/16 v1, 0x200

    iput v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLogcatDumpCount:I

    const-wide/16 v1, 0x1f4

    iput-wide v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAnrCheckInterval:J

    iput v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLogcatLevel:I

    iput-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mNativeCrashMiniDump:Z

    iput-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnsureEnable:Z

    const-wide/16 v0, 0x3e8

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mBlockMonitorInterval:J

    return-void
.end method

.method private getUrlSuffix()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/MonitorCrashHandler;->getAppCrash()Lcom/bytedance/crash/MonitorCrash;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "?aid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/MonitorCrashHandler;->getAppCrash()Lcom/bytedance/crash/MonitorCrash;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/MonitorCrash;->config()Lcom/bytedance/crash/MonitorCrash$Config;

    move-result-object v1

    iget-object v1, v1, Lcom/bytedance/crash/MonitorCrash$Config;->mAid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&device_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method public getAlogUploadUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAlogUploadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAlogUploadUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/logcollect"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getApmConfigManager()Lcom/bytedance/services/slardar/config/IConfigManager;
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/runtime/ConfigManager;->sApmExists:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/crash/runtime/ConfigManager;->sConfigManager:Lcom/bytedance/services/slardar/config/IConfigManager;

    if-nez v0, :cond_0

    :try_start_0
    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    sput-object v0, Lcom/bytedance/crash/runtime/ConfigManager;->sConfigManager:Lcom/bytedance/services/slardar/config/IConfigManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/runtime/ConfigManager;->sApmExists:Z

    :cond_0
    :goto_0
    sget-boolean v0, Lcom/bytedance/crash/runtime/ConfigManager;->sApmExists:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/crash/runtime/ConfigManager;->sConfigManager:Lcom/bytedance/services/slardar/config/IConfigManager;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getApmConfigUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mApmConfigUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mApmConfigUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/appmonitor/v3/settings"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAsanReportUploadUrl()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/native_bin_crash"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBlockInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mBlockMonitorInterval:J

    return-wide v0
.end method

.method public getCoreDumpUrl()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/core_dump_collect"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDefaultAnrCheckInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAnrCheckInterval:J

    return-wide v0
.end method

.method public getDelayTime()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mDelayTime:J

    return-wide v0
.end method

.method public getEncryptImpl()Lcom/bytedance/crash/IEncrypt;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEncryptImpl:Lcom/bytedance/crash/IEncrypt;

    return-object v0
.end method

.method public getEventUploadUrl()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExceptionUploadUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionUploadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionUploadUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/exception"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExceptionZipUploadUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionZipUploadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionZipUploadUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/custom_exception/zip"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getFilterThreadSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/util/n;->getFilterThreadSet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getJavaCrashUploadUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mJavaCrashUploadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mJavaCrashUploadUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/crash"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLaunchCrashInterval()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashInterval:J

    return-wide v0
.end method

.method public getLaunchCrashUploadUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashUploadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashUploadUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/exception/dump_collection"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLogcatDumpCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLogcatDumpCount:I

    return v0
.end method

.method public getLogcatLevel()I
    .locals 1

    iget v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLogcatLevel:I

    return v0
.end method

.method public getNativeCrashUploadUrl()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mNativeCrashUploadUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mNativeCrashUploadUrl:Ljava/lang/String;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/native_bin_crash"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNativeMemUrl()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/c/rapheal_file_collect"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getQuotaStateUrl()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/monitor/collect/quota_status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getThreadPoolExecutor()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mThreadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method public getUploadCheckCoreDumpUrl()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/bytedance/crash/runtime/a;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isApmExists()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/a;->isApmExists()Z

    move-result v0

    return v0
.end method

.method public isBlockMonitorEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mBlockMonitorEnable:Z

    return v0
.end method

.method public isCrashIgnored(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "java_crash_ignore"

    :try_start_0
    new-instance v1, Lcom/bytedance/crash/runtime/ConfigManager$2;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/crash/runtime/ConfigManager$2;-><init>(Lcom/bytedance/crash/runtime/ConfigManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/config/c;->configEnable(Ljava/lang/String;Lcom/bytedance/crash/runtime/config/b;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/upload/a;->updateWhenCrash()V

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/config/c;->configEnable(Ljava/lang/String;Lcom/bytedance/crash/runtime/config/b;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public isDebugMode()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mIsDebugMode:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/entity/e;->isBytest()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isEnableCorefile()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnableCorefile:Z

    return v0
.end method

.method public isEngMode()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mIsEngMode:Z

    return v0
.end method

.method public isEnsureEnable()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->isInited()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->ensureEnable()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnsureEnable:Z

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEnsureWithLogcat()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnsureWithLogcat:Z

    return v0
.end method

.method public isNativeCrashMiniDump()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isReportErrorEnable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->reportErrorEnable:Z

    return v0
.end method

.method public setAlogUploadUrl(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAlogUploadUrl:Ljava/lang/String;

    return-void
.end method

.method public setBlockMonitorEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mBlockMonitorEnable:Z

    return-void
.end method

.method public setBlockMonitorInterval(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mBlockMonitorInterval:J

    return-void
.end method

.method public setConfigGetUrl(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mApmConfigUrl:Ljava/lang/String;

    return-void
.end method

.method public setCurrentProcessName(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/crash/util/b;->setCurProcessName(Ljava/lang/String;)V

    return-void
.end method

.method public setDebugMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mIsDebugMode:Z

    return-void
.end method

.method public setDefaultAnrCheckInterval(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mAnrCheckInterval:J

    return-void
.end method

.method public setEncryptImpl(Lcom/bytedance/crash/IEncrypt;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEncryptImpl:Lcom/bytedance/crash/IEncrypt;

    :cond_0
    return-void
.end method

.method public setEngMode(Landroid/content/Context;ZZJ)V
    .locals 0

    iput-boolean p2, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mIsEngMode:Z

    iput-boolean p3, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnableCorefile:Z

    invoke-virtual {p0, p2}, Lcom/bytedance/crash/runtime/ConfigManager;->setDebugMode(Z)V

    if-eqz p2, :cond_0

    iput-wide p4, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mDelayTime:J

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->loadLibrary()Z

    invoke-static {p4, p5}, Lcom/bytedance/crash/nativecrash/NativeImpl;->b(J)V

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->c(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public setEnsureEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnsureEnable:Z

    return-void
.end method

.method public setEnsureWithLogcat(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mEnsureWithLogcat:Z

    return-void
.end method

.method public setJavaCrashUploadUrl(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mJavaCrashUploadUrl:Ljava/lang/String;

    return-void
.end method

.method public setLaunchCrashInterval(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    iput-wide p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashInterval:J

    :cond_0
    return-void
.end method

.method public setLaunchCrashUrl(Ljava/lang/String;)V
    .locals 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionUploadUrl:Ljava/lang/String;

    const-string v0, "//"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    const-string v2, "monitor/collect/c/custom_exception/zip"

    const-string v3, "monitor/collect/c/exception/dump_collection"

    const-string v4, "/"

    const/4 v5, 0x0

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashUploadUrl:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionZipUploadUrl:Ljava/lang/String;

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLaunchCrashUploadUrl:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mExceptionZipUploadUrl:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public setLogcatDumpCount(I)V
    .locals 0

    if-lez p1, :cond_0

    iput p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLogcatDumpCount:I

    :cond_0
    return-void
.end method

.method public setLogcatLevel(I)V
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x4

    if-gt p1, v0, :cond_0

    iput p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mLogcatLevel:I

    :cond_0
    return-void
.end method

.method public setNativeCrashUrl(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mNativeCrashUploadUrl:Ljava/lang/String;

    return-void
.end method

.method public setReportErrorEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->reportErrorEnable:Z

    return-void
.end method

.method public setThreadPoolExecutor(Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/ConfigManager;->mThreadPoolExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method
