.class public Lcom/bytedance/crash/upload/a;
.super Ljava/lang/Object;
.source "ApmConfigFetcher.java"


# static fields
.field private static a:Ljava/lang/Runnable;

.field private static b:I

.field private static c:Z

.field private static d:Lcom/bytedance/services/slardar/config/IConfigManager;

.field private static e:Z

.field private static f:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/bytedance/crash/upload/a$1;

    invoke-direct {v0}, Lcom/bytedance/crash/upload/a$1;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/a;->a:Ljava/lang/Runnable;

    const/4 v0, 0x0

    sput v0, Lcom/bytedance/crash/upload/a;->b:I

    sput-boolean v0, Lcom/bytedance/crash/upload/a;->c:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/bytedance/crash/upload/a;->d:Lcom/bytedance/services/slardar/config/IConfigManager;

    sput-boolean v0, Lcom/bytedance/crash/upload/a;->e:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/upload/a;->f:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/upload/a;->f()V

    return-void
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/upload/a;->c:Z

    return p0
.end method

.method private static a(Ljava/lang/Object;)[B
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getApmConfigUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getHeaderByToken(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const/16 v1, 0xe

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "aid"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "4444"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "crash"

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "npth"

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const-string v2, "os"

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const-string v2, "Android"

    const/4 v3, 0x5

    aput-object v2, v1, v3

    const-string v2, "update_version_code"

    const/4 v3, 0x6

    aput-object v2, v1, v3

    const-string v2, "000000"

    const/4 v3, 0x7

    aput-object v2, v1, v3

    const-string v2, "channel"

    const/16 v3, 0x8

    aput-object v2, v1, v3

    const-string v2, "unknown"

    const/16 v3, 0x9

    aput-object v2, v1, v3

    const-string v2, "app_version"

    const/16 v3, 0xa

    aput-object v2, v1, v3

    const-string v2, "0.0.0"

    const/16 v3, 0xb

    aput-object v2, v1, v3

    const-string v2, "device_id"

    const/16 v3, 0xc

    aput-object v2, v1, v3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xd

    aput-object v2, v1, v3

    invoke-static {p0, v1}, Lcom/bytedance/crash/runtime/d;->getMapSelectKey(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/bytedance/crash/upload/g;->doGet(Ljava/lang/String;Ljava/util/Map;)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic b()I
    .locals 1

    sget v0, Lcom/bytedance/crash/upload/a;->b:I

    return v0
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/upload/a;->e:Z

    return p0
.end method

.method static synthetic c()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/upload/a;->a:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic d()[B
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/a;->e()[B

    move-result-object v0

    return-object v0
.end method

.method private static e()[B
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getUploadCheckCoreDumpUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getCommonParams()Lcom/bytedance/crash/ICommonParams;

    move-result-object v1

    invoke-interface {v1}, Lcom/bytedance/crash/ICommonParams;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    const/16 v2, 0xe

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "aid"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "4444"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "crash"

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const-string v3, "1"

    const/4 v4, 0x3

    aput-object v3, v2, v4

    const-string v3, "os"

    const/4 v4, 0x4

    aput-object v3, v2, v4

    const-string v3, "Android"

    const/4 v4, 0x5

    aput-object v3, v2, v4

    const-string v3, "update_version_code"

    const/4 v4, 0x6

    aput-object v3, v2, v4

    const-string v3, "000000"

    const/4 v4, 0x7

    aput-object v3, v2, v4

    const-string v3, "channel"

    const/16 v4, 0x8

    aput-object v3, v2, v4

    const-string v3, "unknown"

    const/16 v4, 0x9

    aput-object v3, v2, v4

    const-string v3, "app_version"

    const/16 v4, 0xa

    aput-object v3, v2, v4

    const-string v3, "0.0.0"

    const/16 v4, 0xb

    aput-object v3, v2, v4

    const-string v3, "device_id"

    const/16 v4, 0xc

    aput-object v3, v2, v4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getSettingManager()Lcom/bytedance/crash/runtime/r;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/r;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xd

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Lcom/bytedance/crash/runtime/d;->getMapSelectKey(Ljava/util/Map;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/g;->doGet(Ljava/lang/String;Ljava/util/Map;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static f()V
    .locals 4

    sget v0, Lcom/bytedance/crash/upload/a;->b:I

    if-gtz v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    sub-int/2addr v0, v1

    sput v0, Lcom/bytedance/crash/upload/a;->b:I

    const-string v0, "try fetchApmConfig"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/a;->getApmConfigManager()Lcom/bytedance/services/slardar/config/IConfigManager;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v3, Lorg/json/JSONObject;

    invoke-interface {v0}, Lcom/bytedance/services/slardar/config/IConfigManager;->queryConfig()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput v2, Lcom/bytedance/crash/upload/a;->b:I

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/bytedance/crash/upload/a;->wrapWithAid(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/b;->updateConfig(Lorg/json/JSONArray;Z)V

    const-string v0, "success fetchApmConfig"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    sput v2, Lcom/bytedance/crash/upload/a;->b:I

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/upload/n;->c()V

    invoke-static {}, Lcom/bytedance/crash/upload/n;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    sput v2, Lcom/bytedance/crash/upload/a;->b:I

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method public static fetchAidSync(Ljava/lang/Object;)V
    .locals 3

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/upload/n;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/bytedance/crash/upload/a;->a(Ljava/lang/Object;)[B

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "ret"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0}, Lcom/bytedance/crash/entity/c;->getAidByToken(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/bytedance/crash/upload/a;->wrapWithAid(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->updateConfig(Lorg/json/JSONArray;Z)V

    const-string p0, "success fetchAidConfig net"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public static fetchSync()V
    .locals 0

    return-void
.end method

.method public static getApmConfigManager()Lcom/bytedance/services/slardar/config/IConfigManager;
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/upload/a;->f:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/crash/upload/a;->d:Lcom/bytedance/services/slardar/config/IConfigManager;

    if-nez v0, :cond_0

    :try_start_0
    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    sput-object v0, Lcom/bytedance/crash/upload/a;->d:Lcom/bytedance/services/slardar/config/IConfigManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/upload/a;->f:Z

    :goto_0
    sget-object v0, Lcom/bytedance/crash/upload/a;->d:Lcom/bytedance/services/slardar/config/IConfigManager;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/bytedance/crash/upload/a$3;

    invoke-direct {v1}, Lcom/bytedance/crash/upload/a$3;-><init>()V

    invoke-interface {v0, v1}, Lcom/bytedance/services/slardar/config/IConfigManager;->registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V

    :cond_0
    sget-boolean v0, Lcom/bytedance/crash/upload/a;->f:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/bytedance/crash/upload/a;->e:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/crash/upload/a;->d:Lcom/bytedance/services/slardar/config/IConfigManager;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isApmExists()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/upload/a;->f:Z

    return v0
.end method

.method public static startFetch()V
    .locals 2

    const/16 v0, 0x28

    sput v0, Lcom/bytedance/crash/upload/a;->b:I

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/upload/a;->a:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static updateWhenCrash()V
    .locals 1

    const-string v0, "try updateWhenCrash"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bytedance/crash/upload/n;->updateWhenCrash(Z)V

    return-void
.end method

.method public static uploadCheckCoredump()Z
    .locals 4

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v1, Lcom/bytedance/crash/upload/a$2;

    invoke-direct {v1, v0}, Lcom/bytedance/crash/upload/a$2;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v2, v3, :cond_0

    :try_start_0
    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :catchall_1
    :goto_0
    sget-boolean v0, Lcom/bytedance/crash/upload/a;->c:Z

    return v0
.end method

.method public static wrapWithAid(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONArray;
    .locals 2

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method
