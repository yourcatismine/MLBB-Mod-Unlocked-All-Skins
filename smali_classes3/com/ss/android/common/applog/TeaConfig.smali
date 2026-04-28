.class public Lcom/ss/android/common/applog/TeaConfig;
.super Ljava/lang/Object;
.source "TeaConfig.java"


# instance fields
.field private final activeOnce:Z

.field private final anonymous:Z

.field private appContext:Lcom/ss/android/common/a;

.field private final appTraitCallback:Lcom/bytedance/bdinstall/intf/a;

.field private autoActiveUser:Z

.field private final childMode:Z

.field private context:Landroid/content/Context;

.field private customerHeader:Landroid/os/Bundle;

.field private encryptConfig:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

.field private final gaidMonitor:Lcom/ss/android/deviceregister/base/g;

.field private globalConfig:Lcom/ss/android/common/applog/GlobalConfig;

.field private ignoreMigration:Z

.field private isTouristMode:Z

.field private mGaidTimeOut:J

.field private mLogRequestTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

.field private needAntiCheating:Z

.field private final preInstallChannelCallback:Lcom/ss/android/deviceregister/o;

.field private releaseBuild:Ljava/lang/String;

.field private retryCount:I

.field private storageConfig:Lcom/ss/android/common/applog/TeaStorageConfig;

.field private final taskCallback:Lcom/ss/android/common/applog/task/a;

.field private urlConfig:Lcom/ss/android/common/applog/UrlConfig;


# direct methods
.method constructor <init>(Lcom/ss/android/common/a;Lcom/ss/android/common/applog/TeaStorageConfig;Ljava/lang/String;Landroid/os/Bundle;Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;ZLandroid/content/Context;ZLcom/ss/android/common/applog/UrlConfig;Lcom/ss/android/common/applog/GlobalConfig;Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;Lcom/ss/android/common/applog/task/a;ZLcom/ss/android/deviceregister/o;ZZLcom/ss/android/common/applog/TeaConfigBuilder;)V
    .locals 4

    move-object v0, p0

    move-object/from16 v1, p17

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v2, -0x1

    iput v2, v0, Lcom/ss/android/common/applog/TeaConfig;->retryCount:I

    move-object v2, p1

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->appContext:Lcom/ss/android/common/a;

    move-object v2, p2

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->storageConfig:Lcom/ss/android/common/applog/TeaStorageConfig;

    move-object v2, p3

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->releaseBuild:Ljava/lang/String;

    move-object v2, p4

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->customerHeader:Landroid/os/Bundle;

    move-object v2, p5

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->encryptConfig:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    move v2, p6

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->needAntiCheating:Z

    move-object v2, p7

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->context:Landroid/content/Context;

    move v2, p8

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->autoActiveUser:Z

    move-object v2, p9

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    move-object v2, p10

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->globalConfig:Lcom/ss/android/common/applog/GlobalConfig;

    move-object v2, p11

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->mLogRequestTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    move-object/from16 v2, p12

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->taskCallback:Lcom/ss/android/common/applog/task/a;

    move/from16 v2, p13

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->anonymous:Z

    move-object/from16 v2, p14

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->preInstallChannelCallback:Lcom/ss/android/deviceregister/o;

    move/from16 v2, p15

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->childMode:Z

    move/from16 v2, p16

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->activeOnce:Z

    iget-boolean v2, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->isTouristMode:Z

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->isTouristMode:Z

    iget-object v2, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->appTraitCallback:Lcom/bytedance/bdinstall/intf/a;

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->appTraitCallback:Lcom/bytedance/bdinstall/intf/a;

    iget-wide v2, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->mGaidTimeOut:J

    iput-wide v2, v0, Lcom/ss/android/common/applog/TeaConfig;->mGaidTimeOut:J

    iget-object v2, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->gaidMonitor:Lcom/ss/android/deviceregister/base/g;

    iput-object v2, v0, Lcom/ss/android/common/applog/TeaConfig;->gaidMonitor:Lcom/ss/android/deviceregister/base/g;

    iget-boolean v2, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->ignoreMigration:Z

    iput-boolean v2, v0, Lcom/ss/android/common/applog/TeaConfig;->ignoreMigration:Z

    iget v1, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->retryCount:I

    iput v1, v0, Lcom/ss/android/common/applog/TeaConfig;->retryCount:I

    return-void
.end method


# virtual methods
.method public activeOnce()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->activeOnce:Z

    return v0
.end method

.method public getAppContext()Lcom/ss/android/common/a;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->appContext:Lcom/ss/android/common/a;

    return-object v0
.end method

.method public getAppTraitCallback()Lcom/bytedance/bdinstall/intf/a;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->appTraitCallback:Lcom/bytedance/bdinstall/intf/a;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getCustomerHeader()Landroid/os/Bundle;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->customerHeader:Landroid/os/Bundle;

    return-object v0
.end method

.method public getEncryptConfig()Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->encryptConfig:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    return-object v0
.end method

.method public getGaidMonitor()Lcom/ss/android/deviceregister/base/g;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->gaidMonitor:Lcom/ss/android/deviceregister/base/g;

    return-object v0
.end method

.method public getGaidTimeOut()J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/TeaConfig;->mGaidTimeOut:J

    return-wide v0
.end method

.method public getGlobalConfig()Lcom/ss/android/common/applog/GlobalConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->globalConfig:Lcom/ss/android/common/applog/GlobalConfig;

    return-object v0
.end method

.method public getLogRequestTraceCallback()Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->mLogRequestTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    return-object v0
.end method

.method public getPreInstallChannelCallback()Lcom/ss/android/deviceregister/o;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->preInstallChannelCallback:Lcom/ss/android/deviceregister/o;

    return-object v0
.end method

.method public getReleaseBuild()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->releaseBuild:Ljava/lang/String;

    return-object v0
.end method

.method public getRetryCount()I
    .locals 1

    iget v0, p0, Lcom/ss/android/common/applog/TeaConfig;->retryCount:I

    return v0
.end method

.method public getStorageConfig()Lcom/ss/android/common/applog/TeaStorageConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->storageConfig:Lcom/ss/android/common/applog/TeaStorageConfig;

    return-object v0
.end method

.method public getTaskCallback()Lcom/ss/android/common/applog/task/a;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->taskCallback:Lcom/ss/android/common/applog/task/a;

    return-object v0
.end method

.method public getUrlConfig()Lcom/ss/android/common/applog/UrlConfig;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/TeaConfig;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    return-object v0
.end method

.method public isAnonymous()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->anonymous:Z

    return v0
.end method

.method public isAutoActiveUser()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->autoActiveUser:Z

    return v0
.end method

.method public isChildMode()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->childMode:Z

    return v0
.end method

.method public isIgnoreMigration()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->ignoreMigration:Z

    return v0
.end method

.method public isNeedAntiCheating()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->needAntiCheating:Z

    return v0
.end method

.method public isTouristMode()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfig;->isTouristMode:Z

    return v0
.end method
