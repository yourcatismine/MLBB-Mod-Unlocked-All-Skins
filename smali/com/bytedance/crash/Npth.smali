.class public final Lcom/bytedance/crash/Npth;
.super Ljava/lang/Object;
.source "Npth.java"


# static fields
.field private static final DEBUG:Z = true

.field private static sInit:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAttachLongUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/AppDataCenter;->a(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    :cond_0
    return-void
.end method

.method public static addAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/AppDataCenter;->a(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    :cond_0
    return-void
.end method

.method public static addTag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/AppDataCenter;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addTags(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/AppDataCenter;->a(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public static customActivityName(Lcom/bytedance/crash/outer/a;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/assembly/a;->setCustomActivity(Lcom/bytedance/crash/outer/a;)V

    return-void
.end method

.method public static dumpHprof(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->dumpHprof(Ljava/lang/String;)V

    return-void
.end method

.method public static enableALogCollector(Ljava/lang/String;Lcom/bytedance/crash/alog/d;Lcom/bytedance/crash/alog/e;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/crash/NpthCore;->enableALogCollector(Ljava/lang/String;Lcom/bytedance/crash/alog/d;Lcom/bytedance/crash/alog/e;)V

    return-void
.end method

.method public static enableGwpAsan(Z)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "[XAsan]is 32 app."

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-gt v0, v1, :cond_2

    if-nez p0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->isLocalTest()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/entity/e;->getBytestGwpAsanFlag()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableNativeHeapTrack()Z

    move-result p0

    if-nez p0, :cond_2

    const/4 p0, 0x1

    invoke-static {p0}, Lcom/bytedance/crash/Npth;->startGwpAsan(Z)V

    :cond_2
    return-void
.end method

.method public static getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    return-object v0
.end method

.method public static getFileSize(Ljava/lang/String;)J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/NativeTools;->getFileSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getFolderSize(Ljava/lang/String;)J
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/NativeTools;->getFolderSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static hasCrash()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result v0

    return v0
.end method

.method public static hasCrashWhenJavaCrash()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrashWhenJavaCrash()Z

    move-result v0

    return v0
.end method

.method public static hasCrashWhenNativeCrash()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrashWhenNativeCrash()Z

    move-result v0

    return v0
.end method

.method public static declared-synchronized init(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
    .locals 10

    const-class v1, Lcom/bytedance/crash/Npth;

    monitor-enter v1

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    sget-boolean v0, Lcom/bytedance/crash/Npth;->sInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit v1

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    sput-boolean v0, Lcom/bytedance/crash/Npth;->sInit:Z

    invoke-static {p0, p1, p2}, Lcom/bytedance/crash/NpthBus;->a(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;)V

    new-instance v0, Lcom/bytedance/crash/Npth$1;

    invoke-direct {v0}, Lcom/bytedance/crash/Npth$1;-><init>()V

    move-object v2, p0

    move-object v3, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    invoke-static/range {v2 .. v9}, Lcom/bytedance/crash/NpthCore;->init(Landroid/app/Application;Landroid/content/Context;ZZZZJ)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v2, Lcom/bytedance/crash/Npth$2;

    move-object v3, p1

    invoke-direct {v2, p1}, Lcom/bytedance/crash/Npth$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    new-instance v0, Lcom/bytedance/crash/Npth$3;

    invoke-direct {v0}, Lcom/bytedance/crash/Npth$3;-><init>()V

    invoke-static {v0}, Lcom/bytedance/crash/NpthCore;->setNativeHeapTrackImpl(Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;)V

    new-instance v0, Lcom/bytedance/crash/Npth$4;

    invoke-direct {v0}, Lcom/bytedance/crash/Npth$4;-><init>()V

    invoke-static {v0}, Lcom/bytedance/crash/NpthCore;->setGwpAsanImpl(Lcom/bytedance/crash/NpthCore$GwpAsanImpl;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;)V
    .locals 3

    const-class v0, Lcom/bytedance/crash/Npth;

    monitor-enter v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    invoke-static {p0, p1, v1, v2, v2}, Lcom/bytedance/crash/Npth;->init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZ)V
    .locals 7

    const-class v0, Lcom/bytedance/crash/Npth;

    monitor-enter v0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p2

    move v5, p3

    move v6, p4

    :try_start_0
    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/Npth;->init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZ)V
    .locals 9

    const-class v0, Lcom/bytedance/crash/Npth;

    monitor-enter v0

    const-wide/16 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    :try_start_0
    invoke-static/range {v1 .. v8}, Lcom/bytedance/crash/Npth;->init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
    .locals 12

    move-object v0, p0

    const-class v1, Lcom/bytedance/crash/Npth;

    monitor-enter v1

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplication()Landroid/app/Application;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplication()Landroid/app/Application;

    move-result-object v2

    :cond_0
    :goto_0
    move-object v4, v0

    move-object v3, v2

    goto :goto_1

    :cond_1
    instance-of v2, v0, Landroid/app/Application;

    if-eqz v2, :cond_3

    move-object v2, v0

    check-cast v2, Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Param \'application\' have not called \'super.attachBaseContext()\', please using \'baseContext\' param and invoking \'Npth.setApplication(Application)\' before init"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_3
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Landroid/app/Application;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_4

    :try_start_2
    invoke-virtual {v2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :goto_1
    move-object v5, p1

    move v6, p2

    move v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move-wide/from16 v10, p6

    invoke-static/range {v3 .. v11}, Lcom/bytedance/crash/Npth;->init(Landroid/app/Application;Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v1

    return-void

    :cond_4
    :try_start_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Couldn\'t obtain Application instance before \'super.attachBaseContext()\', please invoking \'Npth.setApplication(Application)\' before init."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Couldn\'t obtain Application instance before \'super.attachBaseContext()\', please invoking \'Npth.setApplication(Application)\' before init."

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit v1

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public static declared-synchronized initMiniApp(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;)V
    .locals 8

    const-class v0, Lcom/bytedance/crash/Npth;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/bytedance/crash/NpthBus;->a(Z)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v2 .. v7}, Lcom/bytedance/crash/Npth;->init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized initMiniApp(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ILjava/lang/String;)V
    .locals 8

    const-class v0, Lcom/bytedance/crash/Npth;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/bytedance/crash/NpthBus;->a(Z)V

    invoke-static {p2, p3}, Lcom/bytedance/crash/NpthBus;->b(ILjava/lang/String;)V

    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v2 .. v7}, Lcom/bytedance/crash/Npth;->init(Landroid/content/Context;Lcom/bytedance/crash/ICommonParams;ZZZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isANREnable()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isANREnable()Z

    move-result v0

    return v0
.end method

.method public static isInit()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/Npth;->sInit:Z

    return v0
.end method

.method public static isJavaCrashEnable()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isJavaCrashEnable()Z

    move-result v0

    return v0
.end method

.method public static isNativeCrashEnable()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isNativeCrashEnable()Z

    move-result v0

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isRunning()Z

    move-result v0

    return v0
.end method

.method public static isStopUpload()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    return v0
.end method

.method public static openANRMonitor()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->openANRMonitor()V

    return-void
.end method

.method public static openJavaCrashMonitor()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->openJavaCrashMonitor()V

    return-void
.end method

.method public static openNativeCrashMonitor()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->openNativeCrashMonitor()Z

    move-result v0

    return v0
.end method

.method public static registerCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->registerCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static registerCrashCallbackEx(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->b(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static registerCrashCallbackOnDrop(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->a(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static registerCrashInfoCallback(Lcom/bytedance/crash/CrashInfoCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->registerCrashInfoCallback(Lcom/bytedance/crash/CrashInfoCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static registerHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->registerHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method

.method public static registerLibUuid(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/util/NativeTools;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static registerOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->registerOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method

.method public static registerSdk(ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthBus;->a(ILjava/lang/String;)V

    return-void
.end method

.method public static registerSdk(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthBus;->registerSdk(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static removeAttachLongUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/AppDataCenter;->a(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/AttachUserData;)V

    :cond_0
    return-void
.end method

.method public static removeAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/AppDataCenter;->a(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/AttachUserData;)V

    :cond_0
    return-void
.end method

.method public static removeTag(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/bytedance/crash/AppDataCenter;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static reportDartError(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->reportDartError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportDartError(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/bytedance/crash/IUploadCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/crash/IUploadCallback;",
            ")V"
        }
    .end annotation

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/crash/NpthCore;->reportDartError(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/bytedance/crash/IUploadCallback;)V

    return-void
.end method

.method public static reportError(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->reportError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportError(Ljava/lang/Throwable;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->reportError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static reportGameException(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/crash/game/a;->reportError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static scanNativeCrash(Landroid/content/Context;Lcom/bytedance/crash/CrashCallbackEx;[Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/crash/upload/d;->a(Landroid/content/Context;Lcom/bytedance/crash/CrashCallbackEx;[Ljava/lang/String;)V

    return-void
.end method

.method public static setANRCheckEnable(Z)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthBus;->c(Z)V

    return-void
.end method

.method public static setAlogFlushAddr(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->setAlogFlushAddr(J)V

    return-void
.end method

.method public static setAlogFlushV2Addr(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->setAlogFlushV2Addr(J)V

    return-void
.end method

.method public static setAlogLogDirAddr(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->setAlogLogDirAddr(J)V

    return-void
.end method

.method public static setAlogWriteAddr(J)V
    .locals 0

    return-void
.end method

.method public static setAnrInfoFileObserver(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->setAnrInfoFileObserver(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V

    return-void
.end method

.method public static setApplication(Landroid/app/Application;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthBus;->setApplication(Landroid/app/Application;)V

    return-void
.end method

.method public static setAttachUserData(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/AppDataCenter;->a(Lcom/bytedance/crash/AttachUserData;Lcom/bytedance/crash/CrashType;)V

    :cond_0
    return-void
.end method

.method public static setBusiness(Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/bytedance/crash/NpthBus;->a(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static setCrashFilter(Lcom/bytedance/crash/ICrashFilter;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/AppDataCenter;->a(Lcom/bytedance/crash/ICrashFilter;)V

    return-void
.end method

.method public static setCurProcessName(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/util/b;->setCurProcessName(Ljava/lang/String;)V

    return-void
.end method

.method public static setEncryptImpl(Lcom/bytedance/crash/IEncrypt;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->setEncryptImpl(Lcom/bytedance/crash/IEncrypt;)V

    return-void
.end method

.method public static setLogcatImpl(Lcom/bytedance/crash/runtime/i;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->setLogcatImpl(Lcom/bytedance/crash/runtime/i;)V

    return-void
.end method

.method public static setNativeLibraryDir(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->a(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/NativeTools;->setAppLibDir(Ljava/lang/String;)V

    return-void
.end method

.method public static setNpthStartEventDelayTime(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthBus;->a(J)V

    return-void
.end method

.method public static setOpenNewAnrMonitor(Z)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthBus;->b(Z)V

    return-void
.end method

.method public static setRequestIntercept(Lcom/bytedance/crash/upload/k;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->setRequestIntercept(Lcom/bytedance/crash/upload/k;)V

    return-void
.end method

.method public static setRequestPermission(Lcom/bytedance/crash/upload/r;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->a(Lcom/bytedance/crash/upload/r;)V

    return-void
.end method

.method public static setScriptStackCallback(Lcom/bytedance/crash/IScriptCallback;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->setScriptStackCallback(Lcom/bytedance/crash/IScriptCallback;)V

    return-void
.end method

.method public static startGwpAsan(Z)V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/gwpasan/GwpAsan;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getGwpAsanLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getGwpAsanInitParam()Lorg/json/JSONArray;

    move-result-object v3

    invoke-direct {v1, p0, v0, v2, v3}, Lcom/bytedance/crash/gwpasan/GwpAsan;-><init>(ZLandroid/content/Context;Ljava/io/File;Lorg/json/JSONArray;)V

    invoke-virtual {v1}, Lcom/bytedance/crash/gwpasan/GwpAsan;->gwpAsanExecute()V

    return-void
.end method

.method public static startNativeHeapTracker(Lorg/json/JSONArray;)V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/heaptracker/b;

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getNativeHeapTrackerPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v1, p0, v2, v3, v0}, Lcom/bytedance/crash/heaptracker/b;-><init>(Lorg/json/JSONArray;Ljava/lang/String;Ljava/io/File;Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/bytedance/crash/heaptracker/b;->execute()V

    return-void
.end method

.method public static stopAnr()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->stopAnr()V

    return-void
.end method

.method public static stopEnsure()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->stopEnsure()V

    return-void
.end method

.method public static stopUpload()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->stopUpload()V

    return-void
.end method

.method public static unregisterCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->unregisterCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static unregisterHprofCallback(Lcom/bytedance/crash/IOOMCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->removeHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method

.method public static unregisterOOMCallback(Lcom/bytedance/crash/IOOMCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthCore;->unregisterOOMCallback(Lcom/bytedance/crash/IOOMCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method
