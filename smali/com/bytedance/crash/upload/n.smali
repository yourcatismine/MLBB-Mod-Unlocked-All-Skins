.class public Lcom/bytedance/crash/upload/n;
.super Ljava/lang/Object;
.source "NpthConfigFetcher.java"


# static fields
.field private static final a:I = 0x2

.field private static final b:J = 0x927c0L

.field private static final c:J = 0x1499700L

.field private static d:Ljava/io/File;

.field private static e:Z

.field private static f:Z

.field private static g:Z

.field private static final h:Ljava/lang/Runnable;

.field private static i:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/upload/n$2;

    invoke-direct {v0}, Lcom/bytedance/crash/upload/n$2;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/n;->h:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/upload/n;->e:Z

    return v0
.end method

.method static a(Ljava/lang/String;)Z
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/upload/n;->f()Ljava/io/File;

    move-result-object v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readPropertiesFile(Ljava/io/File;)Ljava/util/Map;

    move-result-object v1

    :cond_0
    sput-object v1, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    invoke-static {v1, p0}, Lcom/bytedance/crash/runtime/e;->configInvalid(Ljava/util/Map;Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    const-string v0, "npth"

    const-string v1, "err"

    invoke-static {v0, v1, p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Throwable;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static afterUpdateConfig()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/n;->updateWhenInit()V

    invoke-static {}, Lcom/bytedance/crash/runtime/config/a;->getOriginConfig()Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->CONFIG_CRASH:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONArray;Z)V

    invoke-static {}, Lcom/bytedance/crash/upload/n;->f()Ljava/io/File;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/m;->writePropertiesFile(Ljava/io/File;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const-string v0, "success saveApmConfig"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void
.end method

.method static b()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/upload/n;->f:Z

    return v0
.end method

.method static c()V
    .locals 4

    sget-boolean v0, Lcom/bytedance/crash/upload/n;->e:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/upload/n;->f:Z

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->CONFIG_CRASH:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Lorg/json/JSONArray;

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v2}, Lcom/bytedance/crash/runtime/b;->updateConfig(Lorg/json/JSONArray;Z)V

    sput-boolean v0, Lcom/bytedance/crash/upload/n;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    invoke-static {v0, v2}, Lcom/bytedance/crash/runtime/b;->updateConfig(Lorg/json/JSONArray;Z)V

    :goto_0
    return-void
.end method

.method public static checkAndUpdateConfigAsync(J)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/upload/n;->h:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p0, p1}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic d()[B
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/n;->e()[B

    move-result-object v0

    return-object v0
.end method

.method private static e()[B
    .locals 14

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getApmConfigUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getParamsMapRaw()Ljava/util/Map;

    move-result-object v1

    const-string v2, "aid"

    const-string v3, "4444"

    const-string v4, "crash"

    const-string v5, "1"

    const-string v6, "os"

    const-string v7, "Android"

    const-string v8, "update_version_code"

    const-string v9, "000000"

    const-string v10, "channel"

    const-string v11, "unknown"

    const-string v12, "app_version"

    const-string v13, "0.0.0"

    filled-new-array/range {v2 .. v13}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/runtime/d;->getMapSelectKey(Ljava/util/Map;[Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/upload/g;->doGet(Ljava/lang/String;Ljava/util/Map;)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static f()Ljava/io/File;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/upload/n;->d:Ljava/io/File;

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/constants/a;->CONFIG_INVALID:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/upload/n;->d:Ljava/io/File;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/upload/n;->d:Ljava/io/File;

    return-object v0
.end method

.method public static getConfigDir()Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/constants/a;->CONFIG_DIR:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static onUpdateAidConfig(Ljava/lang/String;Z)V
    .locals 2

    sget-object v0, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/upload/n;->updateWhenInit()V

    if-nez p1, :cond_1

    sget-object p1, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    sget-object p1, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "udpate config time for aid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public static shouldUpdateInvalid()Z
    .locals 2

    sget-object v0, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/bytedance/crash/upload/n;->i:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-static {}, Lcom/bytedance/crash/entity/c;->getAidSize()I

    move-result v1

    if-ge v0, v1, :cond_0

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

.method public static updateWhenCrash(Z)V
    .locals 3

    if-eqz p0, :cond_1

    new-instance p0, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v0, Lcom/bytedance/crash/upload/n$1;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/upload/n$1;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_0

    :try_start_0
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/upload/n;->c()V

    :catchall_1
    :goto_0
    return-void
.end method

.method public static updateWhenInit()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/upload/n;->g:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/upload/n;->g:Z

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/crash/upload/n;->a(Ljava/lang/String;)Z

    move-result v0

    invoke-static {}, Lcom/bytedance/crash/upload/n;->c()V

    if-eqz v0, :cond_1

    const-string v0, "start fetch apmConfig"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/upload/a;->startFetch()V

    :cond_1
    return-void
.end method
