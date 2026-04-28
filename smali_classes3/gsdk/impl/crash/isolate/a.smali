.class public Lgsdk/impl/crash/isolate/a;
.super Ljava/lang/Object;
.source "AppLogInitHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgsdk/impl/crash/isolate/a$a;
    }
.end annotation


# static fields
.field private static final a:Lcom/ss/android/common/applog/UrlConfig;

.field private static final b:Lcom/ss/android/common/applog/UrlConfig;

.field private static final c:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final d:Lcom/ss/android/deviceregister/DeviceRegisterManager$a;


# direct methods
.method static constructor <clinit>()V
    .locals 19

    new-instance v9, Lcom/ss/android/common/applog/UrlConfig;

    const-string v0, "https://log-va.bytegsdk.com/service/2/app_log/"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "https://rtlog-va.bytegsdk.com/service/2/app_log/"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "https://gsdk-quic-gcp-va.bytegsdk.com/service/2/device_register/"

    const-string v4, "https://gsdk19-va.bytegsdk.com/service/2/device_register/"

    const-string v5, "https://log-va.bytegsdk.com/service/2/device_register/"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://gsdk-quic-gcp-va.bytegsdk.com/service/2/app_alert_check/"

    const-string v5, "https://gsdk19-va.bytegsdk.com/service/2/app_alert_check/"

    const-string v6, "https://log-va.bytegsdk.com/service/2/app_alert_check/"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "https://log-va.bytegsdk.com/service/2/log_settings/"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "https://log-va.bytegsdk.com/service/2/log_settings/"

    const-string v8, "https://vaali-dpprofile.byteoversea.com"

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/ss/android/common/applog/UrlConfig;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lgsdk/impl/crash/isolate/a;->a:Lcom/ss/android/common/applog/UrlConfig;

    new-instance v0, Lcom/ss/android/common/applog/UrlConfig;

    const-string v1, "https://log-sg.bytegsdk.com/service/2/app_log/"

    const-string v2, "https://log15.byteoversea.com/service/2/app_log/"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v11

    const-string v3, "https://rtlog-sg.bytegsdk.com/service/2/app_log/"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v12

    const-string v3, "https://log-sg.bytegsdk.com/service/2/device_register/"

    const-string v4, "https://gsdk19-sg.bytegsdk.com/service/2/device_register/"

    const-string v5, "https://gsdk-quic-gcp-sg.bytegsdk.com/service/2/device_register/"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v13

    const-string v3, "https://log-sg.bytegsdk.com/service/2/app_alert_check/"

    const-string v4, "https://gsdk19-sg.bytegsdk.com/service/2/app_alert_check/"

    const-string v5, "https://gsdk-quic-gcp-sg.bytegsdk.com/service/2/app_alert_check/"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v14

    const-string v15, "https://log-sg.bytegsdk.com/service/2/log_settings/"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v16

    const-string v17, "https://log-sg.bytegsdk.com/service/2/log_settings/"

    const-string v18, "https://sgali-dpprofile.byteoversea.com"

    move-object v10, v0

    invoke-direct/range {v10 .. v18}, Lcom/ss/android/common/applog/UrlConfig;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lgsdk/impl/crash/isolate/a;->b:Lcom/ss/android/common/applog/UrlConfig;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lgsdk/impl/crash/isolate/a;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Lgsdk/impl/crash/isolate/a$1;

    invoke-direct {v0}, Lgsdk/impl/crash/isolate/a$1;-><init>()V

    sput-object v0, Lgsdk/impl/crash/isolate/a;->d:Lcom/ss/android/deviceregister/DeviceRegisterManager$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()V
    .locals 0

    invoke-static {}, Lgsdk/impl/crash/isolate/a;->b()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    sget-object v0, Lgsdk/impl/crash/isolate/a;->d:Lcom/ss/android/deviceregister/DeviceRegisterManager$a;

    invoke-static {v0}, Lcom/ss/android/deviceregister/DeviceRegisterManager;->addOnDeviceConfigUpdateListener(Lcom/ss/android/deviceregister/DeviceRegisterManager$a;)V

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getNetworkClient()Lcom/bytedance/ttgame/module/crash/INetworkClient;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getNetworkClient()Lcom/bytedance/ttgame/module/crash/INetworkClient;

    move-result-object v0

    new-instance v1, Lgsdk/impl/crash/isolate/a$3;

    invoke-direct {v1, v0}, Lgsdk/impl/crash/isolate/a$3;-><init>(Lcom/bytedance/ttgame/module/crash/INetworkClient;)V

    invoke-static {v1}, Lcom/bytedance/common/utility/k;->setDefault(Lcom/bytedance/common/utility/k;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lgsdk/impl/crash/isolate/b;

    invoke-direct {v0}, Lgsdk/impl/crash/isolate/b;-><init>()V

    invoke-static {v0}, Lcom/bytedance/common/utility/k;->setDefault(Lcom/bytedance/common/utility/k;)V

    :goto_0
    invoke-static {}, Lgsdk/impl/crash/isolate/a;->c()Lcom/ss/android/common/applog/UrlConfig;

    move-result-object v0

    new-instance v1, Lgsdk/impl/crash/isolate/a$a;

    invoke-direct {v1, p0}, Lgsdk/impl/crash/isolate/a$a;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-static {p0, v2, v0, v1}, Lcom/ss/android/common/applog/TeaConfigBuilder;->create(Landroid/content/Context;ZLcom/ss/android/common/applog/UrlConfig;Lcom/ss/android/common/a;)Lcom/ss/android/common/applog/TeaConfigBuilder;

    move-result-object p0

    new-instance v0, Lgsdk/impl/crash/isolate/a$4;

    invoke-direct {v0}, Lgsdk/impl/crash/isolate/a$4;-><init>()V

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/TeaConfigBuilder;->setEncryptConfig(Lcom/ss/android/common/applog/AppLog$ILogEncryptConfig;)Lcom/ss/android/common/applog/TeaConfigBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/ss/android/common/applog/TeaConfigBuilder;->setAnonymous(Z)Lcom/ss/android/common/applog/TeaConfigBuilder;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/ss/android/common/applog/TeaConfigBuilder;->setRetryCount(I)Lcom/ss/android/common/applog/TeaConfigBuilder;

    move-result-object p0

    const-wide/16 v0, 0x1f40

    invoke-virtual {p0, v0, v1}, Lcom/ss/android/common/applog/TeaConfigBuilder;->setGaidTimeOut(J)Lcom/ss/android/common/applog/TeaConfigBuilder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/TeaConfigBuilder;->build()Lcom/ss/android/common/applog/TeaConfig;

    move-result-object p0

    sput v2, Lcom/ss/android/common/applog/AppLog;->mLaunchFrom:I

    invoke-static {p0}, Lcom/ss/android/common/applog/TeaAgent;->init(Lcom/ss/android/common/applog/TeaConfig;)V

    return-void
.end method

.method static synthetic a(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lgsdk/impl/crash/isolate/a;->d(Ljava/lang/String;)V

    return-void
.end method

.method private static b()V
    .locals 5

    invoke-static {}, Lcom/ss/android/common/applog/TeaAgent;->getServerDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/ss/android/common/applog/TeaAgent;->getInstallId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    sget-object v2, Lgsdk/impl/crash/isolate/a;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "did = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", iid = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CrashService"

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lgsdk/impl/crash/isolate/a$2;

    invoke-direct {v3, v0}, Lgsdk/impl/crash/isolate/a$2;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getDeviceConfigListener()Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getDeviceConfigListener()Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;->onUpdate(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic b(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lgsdk/impl/crash/isolate/a;->c(Ljava/lang/String;)V

    return-void
.end method

.method private static c()Lcom/ss/android/common/applog/UrlConfig;
    .locals 1

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->isAmerica()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lgsdk/impl/crash/isolate/a;->a:Lcom/ss/android/common/applog/UrlConfig;

    goto :goto_0

    :cond_0
    sget-object v0, Lgsdk/impl/crash/isolate/a;->b:Lcom/ss/android/common/applog/UrlConfig;

    :goto_0
    return-object v0
.end method

.method private static c(Ljava/lang/String;)V
    .locals 19

    const-string/jumbo v0, "you must set a right aid ,current is "

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isDisableInternalAppMonitorInit()Z

    move-result v1

    const-string/jumbo v2, "use default anr graphic"

    const-string v3, "CrashService"

    if-nez v1, :cond_1

    :try_start_0
    const-string v1, "com.bytedance.ttgame.module.crash.AppMonitorInitHelper"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "init"

    const/16 v5, 0x9

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    const-class v7, Ljava/lang/String;

    const/4 v9, 0x1

    aput-object v7, v6, v9

    const-class v7, Ljava/lang/String;

    const/4 v10, 0x2

    aput-object v7, v6, v10

    const-class v7, Ljava/lang/String;

    const/4 v11, 0x3

    aput-object v7, v6, v11

    const-class v7, Ljava/lang/String;

    const/4 v12, 0x4

    aput-object v7, v6, v12

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v13, 0x5

    aput-object v7, v6, v13

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v14, 0x6

    aput-object v7, v6, v14

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v15, 0x7

    aput-object v7, v6, v15

    const-class v7, Ljava/util/Map;

    const/16 v16, 0x8

    aput-object v7, v6, v16

    invoke-virtual {v1, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/ttgame/module/crash/CrashService;->getApplication()Landroid/app/Application;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v4, :cond_2

    if-eqz v6, :cond_2

    :try_start_1
    invoke-virtual {v4}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getUserId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v17
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    const-wide/16 v17, 0x0

    :goto_0
    :try_start_2
    invoke-virtual {v4}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getAid()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x6f6

    :goto_1
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v6, v5, v8

    aput-object p0, v5, v9

    invoke-static {v6}, Lgsdk/impl/crash/isolate/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v10

    invoke-virtual {v4}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getChannel()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v11

    invoke-static {v6}, Lgsdk/impl/crash/isolate/f;->d(Landroid/content/Context;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v12

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v14

    invoke-virtual {v4}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getServerRegion()Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v15

    const/4 v0, 0x0

    aput-object v0, v5, v16

    invoke-virtual {v1, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    instance-of v1, v0, Ljava/lang/ClassNotFoundException;

    if-eqz v1, :cond_0

    const-string/jumbo v0, "you didn\'t integrate app monitor"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_0
    const-string v1, "init app monitor error "

    invoke-static {v3, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->onAppConfigUpdate()V

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->onAppConfigUpdate()V

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_3
    return-void
.end method

.method private static d(Ljava/lang/String;)V
    .locals 13

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isDisableInternalSdkMonitorInit()Z

    move-result v0

    if-nez v0, :cond_1

    :try_start_0
    const-string v0, "com.bytedance.ttgame.module.crash.SdkMonitorInitHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "init"

    const/16 v2, 0x8

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-class v4, Ljava/lang/String;

    const/4 v8, 0x3

    aput-object v4, v3, v8

    const-class v4, Ljava/lang/String;

    const/4 v9, 0x4

    aput-object v4, v3, v9

    const-class v4, Ljava/lang/String;

    const/4 v10, 0x5

    aput-object v4, v3, v10

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v11, 0x6

    aput-object v4, v3, v11

    const-class v4, Ljava/util/Map;

    const/4 v12, 0x7

    aput-object v4, v3, v12

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/ttgame/module/crash/CrashService;->getApplication()Landroid/app/Application;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v1, :cond_1

    if-eqz v3, :cond_1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v5

    aput-object p0, v2, v6

    invoke-static {v3}, Lgsdk/impl/crash/isolate/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v7

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getChannel()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v8

    invoke-static {v3}, Lgsdk/impl/crash/isolate/f;->d(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v9

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getAid()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v10

    invoke-virtual {v1}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->getServerRegion()Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v2, v11

    const/4 p0, 0x0

    aput-object p0, v2, v12

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    instance-of v0, p0, Ljava/lang/ClassNotFoundException;

    const-string v1, "CrashService"

    if-eqz v0, :cond_0

    const-string/jumbo p0, "you didn\'t integrate sdk monitor"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string v0, "init sdk monitor error "

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
