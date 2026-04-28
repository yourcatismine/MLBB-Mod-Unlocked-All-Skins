.class public final Lcom/bytedance/ttgame/module/crash/CrashService;
.super Ljava/lang/Object;
.source "CrashService.java"


# static fields
.field private static final AMERICA_DOMAIN:Ljava/lang/String; = "https://gpm-mon-va.bytegsdk.com"

.field private static final API_JAVA_CRASH_UPLOAD_URL_CN:Ljava/lang/String; = "https://gpm-mon.dailygn.com/monitor/collect/c/crash"

.field private static final API_LAUNCH_CRASH_UPLOAD_URL_CN:Ljava/lang/String; = "https://gpm-mon.dailygn.com/monitor/collect/c/exception"

.field private static final API_NATIVE_CRASH_UPLOAD_URL_CN:Ljava/lang/String; = "https://gpm-mon.dailygn.com/monitor/collect/c/native_bin_crash"

.field private static final INSTANCE:Lcom/bytedance/ttgame/module/crash/CrashService;

.field public static final SCENE_TAG_KEY:Ljava/lang/String; = "scene"

.field private static final SINGAPORE_DOMAIN:Ljava/lang/String; = "https://gpm-mon-sg.bytegsdk.com"

.field public static final TAG:Ljava/lang/String; = "CrashService"


# instance fields
.field private application:Landroid/app/Application;

.field private config:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

.field private deviceId:Ljava/lang/String;

.field private final initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final npthAttachUserData:Lgsdk/impl/crash/isolate/d;

.field private params:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private userId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/module/crash/CrashService;

    invoke-direct {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;-><init>()V

    sput-object v0, Lcom/bytedance/ttgame/module/crash/CrashService;->INSTANCE:Lcom/bytedance/ttgame/module/crash/CrashService;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lgsdk/impl/crash/isolate/d;

    invoke-direct {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getSdkVersion()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lgsdk/impl/crash/isolate/d;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->npthAttachUserData:Lgsdk/impl/crash/isolate/d;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->deviceId:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->userId:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->params:Ljava/util/Map;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->application:Landroid/app/Application;

    return-void
.end method

.method public static getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;
    .locals 1

    sget-object v0, Lcom/bytedance/ttgame/module/crash/CrashService;->INSTANCE:Lcom/bytedance/ttgame/module/crash/CrashService;

    return-object v0
.end method

.method private getSdkVersion()Ljava/lang/String;
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->isI18n()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "3.14.2.9-rc7"

    return-object v0

    :cond_0
    const-string v0, "3.14.2.5-rc1"

    return-object v0
.end method

.method private isI18n()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$addSceneTag$0(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Ljava/util/Map;
    .locals 1

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v0, "scene"

    invoke-virtual {p1, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method


# virtual methods
.method public final addCustomParams(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->npthAttachUserData:Lgsdk/impl/crash/isolate/d;

    iget-object v0, v0, Lgsdk/impl/crash/isolate/d;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public final addSceneTag(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/module/crash/CrashService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/bytedance/ttgame/module/crash/CrashService$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    sget-object p1, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    invoke-static {v0, p1}, Lcom/bytedance/crash/Npth;->addAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public final addTags(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/bytedance/crash/Npth;->addTags(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public final addUserDataWhenCrash(Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/module/crash/CrashService$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/ttgame/module/crash/CrashService$1;-><init>(Lcom/bytedance/ttgame/module/crash/CrashService;Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;)V

    invoke-static {v0, p2}, Lcom/bytedance/crash/Npth;->addAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public getApplication()Landroid/app/Application;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->application:Landroid/app/Application;

    return-object v0
.end method

.method public getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->config:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    return-object v0
.end method

.method public getCrashServiceVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "4.8.41"

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getParams()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->params:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iget-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->config:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public getSoFileBuildId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "/data/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "soPath: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "---soName: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CrashService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "soName find buildId"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/crash/util/NativeTools;->getBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "soPath find buildId"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/util/NativeTools;->getBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p1

    :cond_1
    const-string p1, "Unknown"

    return-object p1
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public final init(Landroid/app/Activity;Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V
    .locals 0

    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/ttgame/module/crash/CrashService;->init(Landroid/app/Application;Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V

    return-void
.end method

.method public final init(Landroid/app/Application;Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V
    .locals 6

    if-eqz p2, :cond_7

    if-eqz p1, :cond_7

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->application:Landroid/app/Application;

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->initialized:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_6

    iput-object p2, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->config:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    new-instance v0, Lcom/bytedance/ttgame/module/crash/CrashService$4;

    invoke-direct {v0, p0}, Lcom/bytedance/ttgame/module/crash/CrashService$4;-><init>(Lcom/bytedance/ttgame/module/crash/CrashService;)V

    invoke-static {v0}, Lcom/bytedance/crash/Npth;->setCrashFilter(Lcom/bytedance/crash/ICrashFilter;)V

    invoke-static {}, Lcom/bytedance/crash/Npth;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->isAmerica()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "https://gpm-mon-va.bytegsdk.com/monitor/collect/c/crash"

    goto :goto_0

    :cond_0
    const-string v1, "https://gpm-mon-sg.bytegsdk.com/monitor/collect/c/crash"

    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->isAmerica()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "https://gpm-mon-va.bytegsdk.com/monitor/collect/c/exception"

    goto :goto_1

    :cond_1
    const-string v3, "https://gpm-mon-sg.bytegsdk.com/monitor/collect/c/exception"

    :goto_1
    invoke-virtual {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->isAmerica()Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "https://gpm-mon-va.bytegsdk.com/monitor/collect/c/native_bin_crash"

    goto :goto_2

    :cond_2
    const-string v4, "https://gpm-mon-sg.bytegsdk.com/monitor/collect/c/native_bin_crash"

    :goto_2
    invoke-direct {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->isI18n()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/ConfigManager;->setJavaCrashUploadUrl(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/bytedance/crash/runtime/ConfigManager;->setLaunchCrashUrl(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/bytedance/crash/runtime/ConfigManager;->setNativeCrashUrl(Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    const-string v1, "https://gpm-mon.dailygn.com/monitor/collect/c/crash"

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/ConfigManager;->setJavaCrashUploadUrl(Ljava/lang/String;)V

    const-string v1, "https://gpm-mon.dailygn.com/monitor/collect/c/exception"

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/ConfigManager;->setLaunchCrashUrl(Ljava/lang/String;)V

    const-string v1, "https://gpm-mon.dailygn.com/monitor/collect/c/native_bin_crash"

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/ConfigManager;->setNativeCrashUrl(Ljava/lang/String;)V

    :goto_3
    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getDebug()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/ConfigManager;->setDebugMode(Z)V

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->npthAttachUserData:Lgsdk/impl/crash/isolate/d;

    iget-object v0, v0, Lgsdk/impl/crash/isolate/d;->a:Ljava/util/HashMap;

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isEmulator()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v3, "is_emulator"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->npthAttachUserData:Lgsdk/impl/crash/isolate/d;

    iget-object v0, v0, Lgsdk/impl/crash/isolate/d;->a:Ljava/util/HashMap;

    const-string v1, "emulator_type"

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getEmulatorType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->npthAttachUserData:Lgsdk/impl/crash/isolate/d;

    iget-object v0, v0, Lgsdk/impl/crash/isolate/d;->a:Ljava/util/HashMap;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v3, "npthInitTime"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->npthAttachUserData:Lgsdk/impl/crash/isolate/d;

    sget-object v1, Lcom/bytedance/crash/CrashType;->ALL:Lcom/bytedance/crash/CrashType;

    invoke-static {v0, v1}, Lcom/bytedance/crash/Npth;->addAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getCrashUploadHandler()Lcom/bytedance/crash/upload/CrashUploadHandler;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getCrashUploadHandler()Lcom/bytedance/crash/upload/CrashUploadHandler;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/upload/CrashUploadHandler;->set(Lcom/bytedance/crash/upload/CrashUploadHandler;)V

    :cond_4
    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isAllowSubProcessSubmit()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->setCurProcessName(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess()Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isEnableNewAnrMonitor()Z

    move-result v1

    invoke-static {v1}, Lcom/bytedance/crash/Npth;->setOpenNewAnrMonitor(Z)V

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isEnableAnrCheck()Z

    move-result v1

    invoke-static {v1}, Lcom/bytedance/crash/Npth;->setANRCheckEnable(Z)V

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v3, Lgsdk/impl/crash/isolate/e;

    invoke-direct {v3, p2}, Lgsdk/impl/crash/isolate/e;-><init>(Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V

    invoke-static {v1, v3, v2, v0, v2}, Lcom/bytedance/crash/Npth;->init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZ)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "npth init, native = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CrashService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x8f4

    invoke-direct {p0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getSdkVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/Npth;->registerSdk(ILjava/lang/String;)V

    new-instance v0, Lgsdk/impl/crash/isolate/c;

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getGameActivityName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Lgsdk/impl/crash/isolate/c;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    invoke-virtual {p1}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lgsdk/impl/crash/isolate/a;->a(Landroid/content/Context;)V

    :cond_6
    return-void

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "you must set non null config or application"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final isAmerica()Z
    .locals 2

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->config:Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getServerRegion()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final reportCrash(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2, p3}, Lcom/bytedance/crash/Npth;->reportGameException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final reportCrash(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "CrashService"

    const-string p2, "report content null"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v8, Lcom/bytedance/ttgame/module/crash/CrashService$2;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/ttgame/module/crash/CrashService$2;-><init>(Lcom/bytedance/ttgame/module/crash/CrashService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    invoke-virtual {v0, v8}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public setGameNativeCrashCallback(J)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/crash/nativecrash/NativeImpl;->c(J)V

    return-void
.end method

.method public setParams(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->params:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->params:Ljava/util/Map;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->params:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public final setScriptStackCallback(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V
    .locals 1

    new-instance v0, Lcom/bytedance/ttgame/module/crash/CrashService$3;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/ttgame/module/crash/CrashService$3;-><init>(Lcom/bytedance/ttgame/module/crash/CrashService;Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V

    invoke-static {v0}, Lcom/bytedance/crash/Npth;->setScriptStackCallback(Lcom/bytedance/crash/IScriptCallback;)V

    return-void
.end method

.method public setSoFileBuildId(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/crash/Npth;->registerLibUuid(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService;->userId:Ljava/lang/String;

    return-void
.end method
