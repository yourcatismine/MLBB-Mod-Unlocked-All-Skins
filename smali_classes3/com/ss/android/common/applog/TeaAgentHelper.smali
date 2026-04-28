.class public Lcom/ss/android/common/applog/TeaAgentHelper;
.super Ljava/lang/Object;
.source "TeaAgentHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addCustomParamsWithLevel(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/bdinstall/a;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/NetUtil;->addCustomParamsWithLevel(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/bdinstall/a;)V

    return-void
.end method

.method public static addNetCommonParams(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/NetUtil;->addCommonParams(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addNetCommonParams(Ljava/lang/StringBuilder;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0, p1}, Lcom/ss/android/common/applog/NetUtil;->appendCommonParams(Ljava/lang/StringBuilder;Z)V

    return-void
.end method

.method public static addNetCommonParamsWithLevel(Ljava/lang/String;ZLcom/bytedance/bdinstall/a;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/NetUtil;->addCommonParamsWithLevel(Ljava/lang/String;ZLcom/bytedance/bdinstall/a;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addOnDeviceConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->addOnDeviceConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V

    return-void
.end method

.method public static appendCommonParamsWithLevel(Ljava/lang/StringBuilder;ZLcom/bytedance/bdinstall/a;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/NetUtil;->appendCommonParamsWithLevel(Ljava/lang/StringBuilder;ZLcom/bytedance/bdinstall/a;)V

    return-void
.end method

.method static init(Lcom/ss/android/common/applog/TeaConfig;)V
    .locals 2

    const-string v0, "config"

    invoke-static {p0, v0}, Lcom/ss/android/common/applog/TeaUtils;->ensureNonNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/common/utility/NetClientChecker;->isNetworkClientSet()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getAppContext()Lcom/ss/android/common/a;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setAppContext(Lcom/ss/android/common/a;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getStorageConfig()Lcom/ss/android/common/applog/TeaStorageConfig;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/TeaAgentHelper;->initStorageConfig(Lcom/ss/android/common/applog/TeaStorageConfig;Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getGlobalConfig()Lcom/ss/android/common/applog/GlobalConfig;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/TeaAgentHelper;->initGlobalConfig(Lcom/ss/android/common/applog/GlobalConfig;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getReleaseBuild()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setReleaseBuild(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getCustomerHeader()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setCustomerHeader(Landroid/os/Bundle;)V

    :cond_1
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getEncryptConfig()Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setLogEncryptConfig(Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;)V

    :cond_2
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getAppContext()Lcom/ss/android/common/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/ss/android/common/a;->getChannel()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setChannel(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getAppContext()Lcom/ss/android/common/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/ss/android/common/a;->getVersion()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->isNeedAntiCheating()Z

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setNeedAntiCheating(Z)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getLogRequestTraceCallback()Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->registerLogRequestCallback(Lcom/ss/android/common/applog/LogTrace$LogRequestTraceCallback;)V

    :cond_3
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->isTouristMode()Z

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setTouristMode(Z)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getGaidTimeOut()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLog;->setsGaidTimeOut(J)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->isAnonymous()Z

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setAnonymous(Z)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->activeOnce()Z

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setActiveOnce(Z)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getTaskCallback()Lcom/ss/android/common/applog/task/a;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->registerTaskCallback(Lcom/ss/android/common/applog/task/a;)V

    :cond_4
    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/task/c;->inst(Landroid/content/Context;)Lcom/ss/android/common/applog/task/c;

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getPreInstallChannelCallback()Lcom/ss/android/deviceregister/o;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setPreInstallChannelCallback(Lcom/ss/android/deviceregister/o;)V

    const-wide/16 v0, 0x7530

    invoke-static {v0, v1}, Lcom/ss/android/common/applog/AppLog;->setWaitDid(J)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getRetryCount()I

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setRetryCount(I)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->isChildMode()Z

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setChildModeBeforeInit(Z)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getAppTraitCallback()Lcom/bytedance/bdinstall/intf/a;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setAppTraitCallback(Lcom/bytedance/bdinstall/intf/a;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->isIgnoreMigration()Z

    move-result v0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setIgnoreMigration(Z)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getGaidMonitor()Lcom/ss/android/deviceregister/base/g;

    move-result-object v0

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->setGaidMonitor(Lcom/ss/android/deviceregister/base/g;)V

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->isAutoActiveUser()Z

    move-result v1

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfig;->getUrlConfig()Lcom/ss/android/common/applog/UrlConfig;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/ss/android/common/applog/AppLog;->init(Landroid/content/Context;ZLcom/ss/android/common/applog/UrlConfig;)V

    return-void

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "getVersion from appContext can not be empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "packageName from context can not be empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "channel in appContext can not be empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "net work client is not set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static initGlobalConfig(Lcom/ss/android/common/applog/GlobalConfig;)V
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/ss/android/common/applog/GlobalConfig;->getGoogleId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setGoogleAId(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/ss/android/common/applog/GlobalConfig;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/GlobalConfig;->getRegion()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/ss/android/common/applog/AppLog;->setAppLanguageAndRegion(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private static initStorageConfig(Lcom/ss/android/common/applog/TeaStorageConfig;Landroid/content/Context;)V
    .locals 2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaStorageConfig;->getSpName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setSPName(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaStorageConfig;->getDbName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Lcom/ss/android/common/applog/AppLog;->setDBNamme(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaStorageConfig;->getAccount()Landroid/accounts/Account;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {p1, v0}, Lcom/ss/android/common/applog/AppLog;->setAccount(Landroid/content/Context;Landroid/accounts/Account;)V

    :cond_2
    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaStorageConfig;->getEncryptCountSPName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {p0}, Lcom/ss/android/common/applog/AppLog;->setEncryptCountSPName(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public static putCommonParamsWithLevel(Ljava/util/Map;ZLcom/bytedance/bdinstall/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Lcom/bytedance/bdinstall/a;",
            ")V"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/ss/android/common/applog/NetUtil;->putCommonParamsWithLevel(Ljava/util/Map;ZLcom/bytedance/bdinstall/a;)V

    return-void
.end method

.method public static setExtraParams(Lcom/ss/android/common/applog/NetUtil$IExtraParams;)V
    .locals 0

    invoke-static {p0}, Lcom/ss/android/common/applog/NetUtil;->setExtraparams(Lcom/ss/android/common/applog/NetUtil$IExtraParams;)V

    return-void
.end method
