.class public Lcom/ss/android/common/applog/TeaConfigBuilder;
.super Ljava/lang/Object;
.source "TeaConfigBuilder.java"


# instance fields
.field private anonymous:Z

.field private appContext:Lcom/ss/android/common/a;

.field appTraitCallback:Lcom/bytedance/bdinstall/intf/a;

.field private autoActiveUser:Z

.field private childMode:Z

.field private context:Landroid/content/Context;

.field private customerHeader:Landroid/os/Bundle;

.field private encryptConfig:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

.field gaidMonitor:Lcom/ss/android/deviceregister/base/g;

.field private globalConfig:Lcom/ss/android/common/applog/GlobalConfig;

.field ignoreMigration:Z

.field isTouristMode:Z

.field private mActiveOnce:Z

.field mGaidTimeOut:J

.field private mLogTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

.field private mPreInstallChannelCallback:Lcom/ss/android/deviceregister/o;

.field private needAntiCheating:Z

.field private releaseBuild:Ljava/lang/String;

.field retryCount:I

.field private storageConfig:Lcom/ss/android/common/applog/TeaStorageConfig;

.field private taskCallback:Lcom/ss/android/common/applog/task/a;

.field private urlConfig:Lcom/ss/android/common/applog/UrlConfig;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->needAntiCheating:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->retryCount:I

    return-void
.end method

.method public static create(Landroid/content/Context;ZLcom/ss/android/common/applog/UrlConfig;Lcom/ss/android/common/a;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 1

    new-instance v0, Lcom/ss/android/common/applog/TeaConfigBuilder;

    invoke-direct {v0}, Lcom/ss/android/common/applog/TeaConfigBuilder;-><init>()V

    iput-object p0, v0, Lcom/ss/android/common/applog/TeaConfigBuilder;->context:Landroid/content/Context;

    iput-object p2, v0, Lcom/ss/android/common/applog/TeaConfigBuilder;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iput-boolean p1, v0, Lcom/ss/android/common/applog/TeaConfigBuilder;->autoActiveUser:Z

    iput-object p3, v0, Lcom/ss/android/common/applog/TeaConfigBuilder;->appContext:Lcom/ss/android/common/a;

    return-object v0
.end method


# virtual methods
.method public build()Lcom/ss/android/common/applog/TeaConfig;
    .locals 21

    move-object/from16 v15, p0

    move-object/from16 v17, p0

    iget-object v0, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->context:Landroid/content/Context;

    const-string v1, "context"

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/TeaUtils;->ensureNonNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    const-string/jumbo v1, "urlConfig"

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/TeaUtils;->ensureNonNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->appContext:Lcom/ss/android/common/a;

    const-string v1, "appContext"

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/TeaUtils;->ensureNonNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v18, Lcom/ss/android/common/applog/TeaConfig;

    move-object/from16 v0, v18

    iget-object v1, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->appContext:Lcom/ss/android/common/a;

    iget-object v2, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->storageConfig:Lcom/ss/android/common/applog/TeaStorageConfig;

    iget-object v3, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->releaseBuild:Ljava/lang/String;

    iget-object v4, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->customerHeader:Landroid/os/Bundle;

    iget-object v5, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->encryptConfig:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    iget-boolean v6, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->needAntiCheating:Z

    iget-object v7, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->context:Landroid/content/Context;

    iget-boolean v8, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->autoActiveUser:Z

    iget-object v9, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v10, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->globalConfig:Lcom/ss/android/common/applog/GlobalConfig;

    iget-object v11, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->mLogTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    iget-object v12, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->taskCallback:Lcom/ss/android/common/applog/task/a;

    iget-boolean v13, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->anonymous:Z

    iget-object v14, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->mPreInstallChannelCallback:Lcom/ss/android/deviceregister/o;

    move-object/from16 v19, v0

    iget-boolean v0, v15, Lcom/ss/android/common/applog/TeaConfigBuilder;->childMode:Z

    move-object/from16 v20, v1

    move-object v1, v15

    move v15, v0

    iget-boolean v0, v1, Lcom/ss/android/common/applog/TeaConfigBuilder;->mActiveOnce:Z

    move/from16 v16, v0

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    invoke-direct/range {v0 .. v17}, Lcom/ss/android/common/applog/TeaConfig;-><init>(Lcom/ss/android/common/a;Lcom/ss/android/common/applog/TeaStorageConfig;Ljava/lang/String;Landroid/os/Bundle;Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;ZLandroid/content/Context;ZLcom/ss/android/common/applog/UrlConfig;Lcom/ss/android/common/applog/GlobalConfig;Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;Lcom/ss/android/common/applog/task/a;ZLcom/ss/android/deviceregister/o;ZZLcom/ss/android/common/applog/TeaConfigBuilder;)V

    return-object v18
.end method

.method public setActiveOnce(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->mActiveOnce:Z

    return-object p0
.end method

.method public setAnonymous(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->anonymous:Z

    return-object p0
.end method

.method public setAppTraitCallback(Lcom/bytedance/bdinstall/intf/a;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->appTraitCallback:Lcom/bytedance/bdinstall/intf/a;

    return-object p0
.end method

.method public setChildMode(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->childMode:Z

    return-object p0
.end method

.method public setCustomerHeader(Landroid/os/Bundle;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->customerHeader:Landroid/os/Bundle;

    return-object p0
.end method

.method public setEncryptConfig(Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->encryptConfig:Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    return-object p0
.end method

.method public setGaidMonitor(Lcom/ss/android/deviceregister/base/g;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->gaidMonitor:Lcom/ss/android/deviceregister/base/g;

    return-object p0
.end method

.method public setGaidTimeOut(J)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-wide p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->mGaidTimeOut:J

    return-object p0
.end method

.method public setGlobalConfig(Lcom/ss/android/common/applog/GlobalConfig;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->globalConfig:Lcom/ss/android/common/applog/GlobalConfig;

    return-object p0
.end method

.method public setIgnoreMigration(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->ignoreMigration:Z

    return-object p0
.end method

.method public setLogRequestTraceCallback(Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->mLogTraceCallback:Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    return-object p0
.end method

.method public setNeedAntiCheating(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->needAntiCheating:Z

    return-object p0
.end method

.method public setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->mPreInstallChannelCallback:Lcom/ss/android/deviceregister/o;

    return-object p0
.end method

.method public setReleaseBuild(Ljava/lang/String;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->releaseBuild:Ljava/lang/String;

    return-object p0
.end method

.method public setRetryCount(I)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->retryCount:I

    return-object p0
.end method

.method public setStorageConfig(Lcom/ss/android/common/applog/TeaStorageConfig;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->storageConfig:Lcom/ss/android/common/applog/TeaStorageConfig;

    return-object p0
.end method

.method public setTaskCallback(Lcom/ss/android/common/applog/task/a;)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->taskCallback:Lcom/ss/android/common/applog/task/a;

    return-object p0
.end method

.method public setTouristMode(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/TeaConfigBuilder;->isTouristMode:Z

    return-object p0
.end method
