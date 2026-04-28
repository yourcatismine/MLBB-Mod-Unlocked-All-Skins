.class public Lcom/moba/unityplugin/SDKCommonReport;
.super Ljava/lang/Object;
.source "SDKCommonReport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;,
        Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;,
        Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;,
        Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SDKCommonReport"

.field private static _diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

.field private static mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

.field private static mNewSendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private static mSendCount:Ljava/util/concurrent/atomic/AtomicLong;

.field private static mSendReportThread:Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;

.field private static mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static mWaitSendList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method static bridge synthetic -$$Nest$sfget_diskSpaceInfo()Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmAddCount()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmNewSendList()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendList:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmNewSendLock()Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmSendCount()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mSendCount:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmThreadIsRunning()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmWaitSendList()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendList:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmWaitSendLock()Ljava/util/concurrent/locks/ReentrantLock;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mSendReportThread:Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendList:Ljava/util/List;

    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v1, Lcom/moba/unityplugin/SDKCommonReport;->mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendList:Ljava/util/List;

    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v1, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v1, Lcom/moba/unityplugin/SDKCommonReport;->mSendCount:Ljava/util/concurrent/atomic/AtomicLong;

    sput-object v0, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static CheckSendReportThread()V
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;-><init>(Lcom/moba/unityplugin/SDKCommonReport$SendReportThread-IA;)V

    sput-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mSendReportThread:Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;->setPriority(I)V

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mSendReportThread:Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;

    invoke-virtual {v0}, Lcom/moba/unityplugin/SDKCommonReport$SendReportThread;->start()V

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CheckSendReportThread, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SDKCommonReport"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private static GetDiskInfo(Landroid/app/Activity;)V
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    if-nez v0, :cond_0

    new-instance p0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    invoke-direct {p0}, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;-><init>()V

    sput-object p0, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    goto :goto_0

    :cond_0
    iget-boolean v0, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mGetInfo:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentDataPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentDataPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;-><init>(Landroid/app/Activity;)V

    const/4 p0, 0x1

    new-array p0, p0, [Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    const/4 v1, 0x0

    sget-object v2, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    aput-object v2, p0, v1

    invoke-virtual {v0, p0}, Lcom/moba/unityplugin/SDKCommonReport$QueryPackageSizeTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_1
    :goto_0
    return-void
.end method

.method public static IsRunning()Z
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mThreadIsRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget-object v3, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->CheckSendReportThread()V

    return v1

    :cond_2
    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mNewSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v1
.end method

.method public static SendColdStartReport(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 13

    const-string v0, "&"

    const-string/jumbo v1, "|"

    sget-object v2, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->GetMaxCpusFreq()I

    move-result v2

    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->GetTotalMemory(Landroid/app/Activity;)J

    move-result-wide v3

    long-to-int v4, v3

    invoke-static {p0}, Lcom/moba/unityplugin/AndroidUtile;->GetFreeMemory(Landroid/app/Activity;)J

    move-result-wide v5

    long-to-int v3, v5

    const-string v5, "mac_md5"

    invoke-static {v5}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->getMACMD5(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    :cond_1
    const-string v6, "android_id"

    invoke-static {v6}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    :cond_2
    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    :cond_3
    const-string v7, "device_name"

    invoke-static {v7}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    :cond_4
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getDeviceModel()Ljava/lang/String;

    move-result-object v7

    :cond_5
    const-string v8, "device_manufacturer"

    invoke-static {v8}, Lcom/moonton/sdk/DeviceInformation;->GetParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getManufacturer()Ljava/lang/String;

    move-result-object v8

    :cond_7
    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->getCPUType(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p0}, Lcom/moba/unityplugin/SDKCommonReport;->GetDiskInfo(Landroid/app/Activity;)V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAPKVersionCode()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getClientVersion()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v11, p3

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object v12, p2

    invoke-virtual {v11, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getGPSAdId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getChannel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/moba/unityplugin/AppInfo;->getInstallUUID(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getOSVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getEngineInnerVersion()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/moba/unityplugin/AppInfo;->getExtractAll(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "1"

    goto :goto_0

    :cond_8
    const-string v0, "0"

    :goto_0
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getInstallLaunchCount()J

    move-result-wide v2

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, p4

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, p5

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, p6

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, p7

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    iget v0, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mTotalDiskspace:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->_diskSpaceInfo:Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;

    iget v0, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportDiskSpaceInfo;->mFreeDiskspace:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getLaunchCount()J

    move-result-wide v2

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v0, p8

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, p9

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v0, p11

    invoke-virtual {v11, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v2, p1

    invoke-static {v0, p1, v1}, Lcom/moba/unityplugin/SDKCommonReport;->SendReport(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method

.method public static SendReport(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_0
    new-instance v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;

    invoke-direct {v0}, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;-><init>()V

    iput-object p0, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mBasicInfo:Ljava/lang/String;

    iput-object p1, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mReportName:Ljava/lang/String;

    iput-object p2, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mContent:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    invoke-static {}, Lcom/moba/unityplugin/AppInfo;->getAppBeginTime()J

    move-result-wide v1

    sub-long/2addr p0, v1

    iput-wide p0, v0, Lcom/moba/unityplugin/SDKCommonReport$SDKCommonReportInfo;->mCurrentTime:J

    sget-object p0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendList:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object p0, Lcom/moba/unityplugin/SDKCommonReport;->mAddCount:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 p1, 0x1

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    invoke-static {}, Lcom/moba/unityplugin/SDKCommonReport;->CheckSendReportThread()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    sget-object p0, Lcom/moba/unityplugin/SDKCommonReport;->mWaitSendLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method
