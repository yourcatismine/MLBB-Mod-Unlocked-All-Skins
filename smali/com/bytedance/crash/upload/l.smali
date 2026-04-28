.class public final Lcom/bytedance/crash/upload/l;
.super Ljava/lang/Object;
.source "LaunchScanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/upload/l;->a:Landroid/content/Context;

    return-void
.end method

.method private static a(Landroid/content/Context;I)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/upload/l;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/upload/l;-><init>(Landroid/content/Context;)V

    int-to-long p0, p1

    invoke-virtual {v0, v1, p0, p1}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static endLaunchScan()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/upload/d;->getInst()Lcom/bytedance/crash/upload/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/d;->isUploadEnd()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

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

.method public static start(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/bytedance/crash/upload/l;->a(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/anr/k;->checkSignalFileExist()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/upload/d;->getInst()Lcom/bytedance/crash/upload/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/d;->doCleanFirst()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    iget-object v0, p0, Lcom/bytedance/crash/upload/l;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/upload/d;->getInst()Lcom/bytedance/crash/upload/d;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/crash/upload/l;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/crash/util/x;->isNetworkAvailable(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/upload/d;->collect(Z)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->setUploadEnd()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/runtime/q;->getInstance()Lcom/bytedance/crash/runtime/q;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getParamsMapRaw()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/entity/c;->getAllData()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/runtime/q;->update(Ljava/util/Map;Lorg/json/JSONArray;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/upload/l;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v7, Lcom/bytedance/crash/runtime/task/c;

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v2

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x1388

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/runtime/task/c;-><init>(Landroid/os/Handler;JJ)V

    goto :goto_1

    :catchall_2
    move-exception v0

    :try_start_3
    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    invoke-static {}, Lcom/bytedance/crash/runtime/q;->getInstance()Lcom/bytedance/crash/runtime/q;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/d;->getParamsMapRaw()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/entity/c;->getAllData()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/runtime/q;->update(Ljava/util/Map;Lorg/json/JSONArray;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/upload/l;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v7, Lcom/bytedance/crash/runtime/task/c;

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v2

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x1388

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/runtime/task/c;-><init>(Landroid/os/Handler;JJ)V

    :goto_1
    invoke-virtual {v0, v7}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void

    :catchall_3
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/runtime/q;->getInstance()Lcom/bytedance/crash/runtime/q;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/d;->getParamsMapRaw()Ljava/util/Map;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/crash/entity/c;->getAllData()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/bytedance/crash/runtime/q;->update(Ljava/util/Map;Lorg/json/JSONArray;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/bytedance/crash/upload/l;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    new-instance v8, Lcom/bytedance/crash/runtime/task/c;

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/s;->getHandler()Landroid/os/Handler;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x1388

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/crash/runtime/task/c;-><init>(Landroid/os/Handler;JJ)V

    invoke-virtual {v1, v8}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    :cond_2
    throw v0
.end method
