.class public Lcom/bytedance/crash/NpthCore;
.super Ljava/lang/Object;
.source "NpthCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/NpthCore$GwpAsanImpl;,
        Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;
    }
.end annotation


# static fields
.field private static a:Z

.field private static b:Z

.field private static c:Z

.field private static d:Z

.field private static e:Z

.field private static final f:Lcom/bytedance/crash/runtime/c;

.field private static g:Z

.field private static h:Z

.field private static i:Z

.field private static j:Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;

.field private static k:Lcom/bytedance/crash/NpthCore$GwpAsanImpl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/runtime/c;

    invoke-direct {v0}, Lcom/bytedance/crash/runtime/c;-><init>()V

    sput-object v0, Lcom/bytedance/crash/NpthCore;->f:Lcom/bytedance/crash/runtime/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GwpAsanUploadReport(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthCore;->k:Lcom/bytedance/crash/NpthCore$GwpAsanImpl;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/NpthCore$GwpAsanImpl;->a(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static a()V
    .locals 5

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    const-string v1, "malloc_info"

    const/4 v2, 0x1

    const-string v3, "libc.so"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/crash/util/NativeTools;->getSymbolAddress(Ljava/lang/String;Ljava/lang/String;Z)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/crash/util/NativeTools;->setMallocInfoFunc(J)V

    :cond_0
    return-void
.end method

.method public static a(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/runtime/c;->b(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static a(Lcom/bytedance/crash/upload/r;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/upload/g;->a(Lcom/bytedance/crash/upload/r;)V

    return-void
.end method

.method public static a(Lorg/json/JSONArray;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthCore;->j:Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;->a(Lorg/json/JSONArray;)V

    :cond_0
    return-void
.end method

.method static synthetic a(Z)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthCore;->c(Z)V

    return-void
.end method

.method public static b(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashCallbackEx;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method private static b(Z)V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/NpthCore$2;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/NpthCore$2;-><init>(Z)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static c(Z)V
    .locals 5

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->b()V

    invoke-static {}, Lcom/bytedance/crash/upload/n;->updateWhenInit()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    sget-boolean v1, Lcom/bytedance/crash/NpthCore;->g:Z

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doStartReRegisterNative()V

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/q;->getInstance()Lcom/bytedance/crash/runtime/q;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/q;->checkIsUpdateStartUp()V

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthApm;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/NpthAlog;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    invoke-static {}, Lcom/example/npth_morpheus/b;->init()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    :try_start_3
    invoke-static {}, Lcom/bytedance/crash/mira/b;->init()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :try_start_4
    invoke-static {}, Lcom/bytedance/crash/logcat/a;->init()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_0

    :catchall_4
    nop

    :goto_0
    const-string v1, "Npth.initAsync-createCallbackThread"

    invoke-static {v1}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->createCallbackThread()I

    move-result v1

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    sget-boolean v2, Lcom/bytedance/crash/NpthCore;->e:Z

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "NativeLibraryLoad faild "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "createCallbackThread faild "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V

    :cond_2
    :goto_1
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->setAlogLogFilePathToNative()V

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/i;->startMonitor(Landroid/content/Context;)V

    const-string v1, "Npth.initAsync-NpthDataManager"

    invoke-static {v1}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    const-string v1, "Npth.initAsync-KeyEventRecorder"

    invoke-static {v1}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/u;->a()V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    const-string v1, "Npth.initAsync-NetworkDisasterManager"

    invoke-static {v1}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/upload/t;->a()V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    const-string v1, "Npth.initAsync-LaunchScanner"

    invoke-static {v1}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/upload/l;->start(Landroid/content/Context;)V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    if-eqz p0, :cond_4

    const-string v1, "Npth.initAsync-CrashANRHandler"

    invoke-static {v1}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->d()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/bytedance/crash/anr/k;->a()V

    :cond_3
    invoke-static {v0}, Lcom/bytedance/crash/anr/l;->getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/anr/l;->startAnrMonitor()V

    new-instance v1, Lcom/bytedance/crash/NpthCore$3;

    invoke-direct {v1}, Lcom/bytedance/crash/NpthCore$3;-><init>()V

    const-string v2, "NPTH-AnrMonitor"

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/ag;->start(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/lang/Thread;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/bytedance/crash/NpthCore$4;

    invoke-direct {v2}, Lcom/bytedance/crash/NpthCore$4;-><init>()V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    sput-boolean p0, Lcom/bytedance/crash/NpthCore;->c:Z

    :cond_4
    const-string p0, "Npth.initAsync-EventUploadQueue"

    invoke-static {p0}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/upload/j;->getInstance()Lcom/bytedance/crash/upload/j;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/j;->start()V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    const-string p0, "Npth.initAsync-BlockMonitor"

    invoke-static {p0}, Lcom/bytedance/crash/NpthTraceUtil;->beginSection(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    invoke-static {}, Lcom/bytedance/crash/NpthTraceUtil;->endSection()V

    :try_start_5
    const-class p0, Lcom/bytedance/services/apm/api/IFdCheck;

    new-instance v1, Lcom/bytedance/crash/NpthCore$5;

    invoke-direct {v1}, Lcom/bytedance/crash/NpthCore$5;-><init>()V

    invoke-static {p0, v1}, Lcom/bytedance/news/common/service/manager/e;->registerService(Ljava/lang/Class;Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    :try_start_6
    const-string p0, "fastbot"

    invoke-virtual {v0, p0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/bytedance/crash/NpthCore$6;

    invoke-direct {v0}, Lcom/bytedance/crash/NpthCore$6;-><init>()V

    invoke-static {p0, v0}, Lcom/bytedance/crash/anr/f;->registerObserverAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_2

    :catchall_6
    nop

    :cond_5
    :goto_2
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->a()V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/util/NativeTools;->CheckCompatibility()V

    new-instance p0, Lcom/bytedance/crash/NpthCore$7;

    invoke-direct {p0}, Lcom/bytedance/crash/NpthCore$7;-><init>()V

    invoke-static {p0}, Lcom/bytedance/crash/NpthApi;->setRetraceData(Lcom/bytedance/crash/NpthApi$RetraceDataCallback;)V

    new-instance p0, Lcom/bytedance/crash/NpthCore$8;

    invoke-direct {p0}, Lcom/bytedance/crash/NpthCore$8;-><init>()V

    invoke-static {p0}, Lcom/bytedance/crash/mira/c;->registerMiraCallback(Lcom/bytedance/crash/mira/c$b;)V

    const-string p0, "afterNpthInit"

    const-string v0, "noValue"

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->b()J

    move-result-wide v0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "afterNpthInit delay:"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_6

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object p0

    new-instance v2, Lcom/bytedance/crash/NpthCore$9;

    invoke-direct {v2}, Lcom/bytedance/crash/NpthCore$9;-><init>()V

    invoke-virtual {p0, v2, v0, v1}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    :cond_6
    invoke-static {}, Lcom/bytedance/crash/runtime/l;->uploadStartEvent()V

    :goto_3
    return-void
.end method

.method public static dumpHprof(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/NativeTools;->dumpHprof(Ljava/lang/String;)I

    return-void
.end method

.method public static enableALogCollector(Ljava/lang/String;Lcom/bytedance/crash/alog/d;Lcom/bytedance/crash/alog/e;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/crash/alog/a;->setUploadContextInfo(Ljava/lang/String;Lcom/bytedance/crash/alog/d;Lcom/bytedance/crash/alog/e;)V

    :cond_0
    return-void
.end method

.method public static enableUnityResignal()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->g:Z

    return-void
.end method

.method public static getCallCenter()Lcom/bytedance/crash/runtime/c;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthCore;->f:Lcom/bytedance/crash/runtime/c;

    return-object v0
.end method

.method public static hasCrash()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/java/a;->hasCrash()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->duringNativeCrash()Z

    move-result v0

    if-eqz v0, :cond_0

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

.method public static hasCrashWhenJavaCrash()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/java/a;->hasCrashBefore()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->duringNativeCrash()Z

    move-result v0

    if-eqz v0, :cond_0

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

.method public static hasCrashWhenNativeCrash()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/java/a;->hasCrash()Z

    move-result v0

    return v0
.end method

.method public static declared-synchronized init(Landroid/app/Application;Landroid/content/Context;ZZZZJ)V
    .locals 1

    const-class p6, Lcom/bytedance/crash/NpthCore;

    monitor-enter p6

    :try_start_0
    sget-boolean p7, Lcom/bytedance/crash/NpthCore;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p7, :cond_0

    monitor-exit p6

    return-void

    :cond_0
    const/4 p7, 0x1

    :try_start_1
    sput-boolean p7, Lcom/bytedance/crash/NpthCore;->a:Z

    const-string v0, "start"

    invoke-static {v0}, Lcom/bytedance/crash/runtime/l;->onStartStep(Ljava/lang/String;)V

    if-eqz p1, :cond_6

    if-eqz p0, :cond_6

    invoke-static {p0, p1}, Lcom/bytedance/crash/NpthBus;->initGlobal(Landroid/app/Application;Landroid/content/Context;)V

    const-string p0, "NpthBus_initGlobal"

    invoke-static {p0}, Lcom/bytedance/crash/runtime/l;->onStartStep(Ljava/lang/String;)V

    if-nez p2, :cond_1

    if-eqz p3, :cond_4

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/java/a;->getInstance()Lcom/bytedance/crash/java/a;

    move-result-object p0

    if-eqz p3, :cond_2

    new-instance p3, Lcom/bytedance/crash/java/d;

    invoke-direct {p3, p1, p7}, Lcom/bytedance/crash/java/d;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {p0, p3}, Lcom/bytedance/crash/java/a;->setLaunchCrashDisposer(Lcom/bytedance/crash/java/c;)V

    :cond_2
    if-eqz p2, :cond_3

    new-instance p2, Lcom/bytedance/crash/java/d;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3}, Lcom/bytedance/crash/java/d;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {p0, p2}, Lcom/bytedance/crash/java/a;->setJavaCrashDisposer(Lcom/bytedance/crash/java/c;)V

    :cond_3
    sput-boolean p7, Lcom/bytedance/crash/NpthCore;->b:Z

    :cond_4
    const-string p0, "javaCrashInit"

    invoke-static {p0}, Lcom/bytedance/crash/runtime/l;->onStartStep(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->loadLibrary()Z

    const-string p0, "NativeImpl_loadLibrary"

    invoke-static {p0}, Lcom/bytedance/crash/runtime/l;->onStartStep(Ljava/lang/String;)V

    if-eqz p4, :cond_5

    invoke-static {p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->startMonitorNativeCrash(Landroid/content/Context;)Z

    move-result p0

    sput-boolean p0, Lcom/bytedance/crash/NpthCore;->d:Z

    const-string p0, "NativeImpl_startMonitorNativeCrash"

    invoke-static {p0}, Lcom/bytedance/crash/runtime/l;->onStartStep(Ljava/lang/String;)V

    sget-boolean p0, Lcom/bytedance/crash/NpthCore;->d:Z

    if-nez p0, :cond_5

    sput-boolean p7, Lcom/bytedance/crash/NpthCore;->e:Z

    :cond_5
    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    invoke-static {p5}, Lcom/bytedance/crash/NpthCore;->b(Z)V

    const-string p0, "startNpthDefaultThread"

    invoke-static {p0}, Lcom/bytedance/crash/runtime/l;->onStartStep(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/l;->onStartEnd()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p6

    return-void

    :cond_6
    :try_start_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context or Application must be not null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit p6

    throw p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;ZZZZJ)V
    .locals 9

    const-class v0, Lcom/bytedance/crash/NpthCore;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplication()Landroid/app/Application;

    move-result-object v1

    :cond_0
    :goto_0
    move-object v2, p0

    goto :goto_1

    :cond_1
    instance-of v1, p0, Landroid/app/Application;

    if-eqz v1, :cond_3

    move-object v1, p0

    check-cast v1, Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Please slardar oncall. Application not be attached, please init use the param from attachBaseContext, and invoke Npth.setApplication(Application) before init."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_3
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Application;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_4

    :try_start_2
    invoke-virtual {v1}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :goto_1
    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-wide v7, p5

    invoke-static/range {v1 .. v8}, Lcom/bytedance/crash/NpthCore;->init(Landroid/app/Application;Landroid/content/Context;ZZZZJ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-void

    :cond_4
    :try_start_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Please slardar oncall. Please invoke Npth.setApplication(Application) before init."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Please slardar oncall. Please invoke Npth.setApplication(Application) before init."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method public static isANREnable()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->c:Z

    return v0
.end method

.method public static isInit()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->a:Z

    return v0
.end method

.method public static isJavaCrashEnable()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->b:Z

    return v0
.end method

.method public static isNativeCrashEnable()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->d:Z

    return v0
.end method

.method public static isRunning()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/anr/e;->isRunning()Z

    move-result v0

    return v0
.end method

.method public static isStopEnsure()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->i:Z

    return v0
.end method

.method public static isStopUpload()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->h:Z

    return v0
.end method

.method public static nativeHeapUploadAll()V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthCore;->j:Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;

    invoke-virtual {v0}, Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;->a()V

    return-void
.end method

.method public static openANRMonitor()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->a:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/anr/l;->getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/l;->startAnrMonitor()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->c:Z

    :cond_0
    return-void
.end method

.method public static openJavaCrashMonitor()V
    .locals 4

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->a:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->b:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/java/a;->getInstance()Lcom/bytedance/crash/java/a;

    move-result-object v1

    new-instance v2, Lcom/bytedance/crash/java/d;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Lcom/bytedance/crash/java/d;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/java/a;->setLaunchCrashDisposer(Lcom/bytedance/crash/java/c;)V

    new-instance v2, Lcom/bytedance/crash/java/d;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/bytedance/crash/java/d;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/java/a;->setJavaCrashDisposer(Lcom/bytedance/crash/java/c;)V

    :cond_0
    return-void
.end method

.method public static openNativeCrashMonitor()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->a:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->d:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->startMonitorNativeCrash(Landroid/content/Context;)Z

    move-result v0

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->d:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->e:Z

    :cond_0
    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->d:Z

    return v0
.end method

.method public static registerCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/runtime/c;->addCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static registerCrashInfoCallback(Lcom/bytedance/crash/CrashInfoCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/runtime/c;->addCrashInfoCallback(Lcom/bytedance/crash/CrashInfoCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static registerHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/c;->addHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method

.method public static registerOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/c;->addOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method

.method public static removeHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/c;->removeHprofCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method

.method public static reportDartError(Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/crash/dart/a;->reportError(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static reportDartError(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/bytedance/crash/IUploadCallback;)V
    .locals 1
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

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/crash/dart/a;->reportError(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/bytedance/crash/IUploadCallback;)V

    :cond_0
    return-void
.end method

.method public static reportError(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isReportErrorEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/java/a;->reportError(Ljava/lang/String;)V

    return-void
.end method

.method public static reportError(Ljava/lang/Throwable;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isReportErrorEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/java/a;->reportError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static setAlogFlushAddr(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->setAlogFlushAddr(J)V

    return-void
.end method

.method public static setAlogFlushV2Addr(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->setAlogFlushV2Addr(J)V

    return-void
.end method

.method public static setAlogLogDirAddr(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->setAlogLogDirAddr(J)V

    return-void
.end method

.method public static setAlogWriteAddr(J)V
    .locals 0

    return-void
.end method

.method public static setAnrInfoFileObserver(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/NpthCore$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/crash/NpthCore$1;-><init>(Ljava/lang/String;Lcom/bytedance/crash/IFileContentGetter;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static setApplication(Landroid/app/Application;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/NpthBus;->setApplication(Landroid/app/Application;)V

    return-void
.end method

.method public static setCurProcessName(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/util/b;->setCurProcessName(Ljava/lang/String;)V

    return-void
.end method

.method public static setEncryptImpl(Lcom/bytedance/crash/IEncrypt;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/ConfigManager;->setEncryptImpl(Lcom/bytedance/crash/IEncrypt;)V

    return-void
.end method

.method public static setGwpAsanImpl(Lcom/bytedance/crash/NpthCore$GwpAsanImpl;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthCore;->k:Lcom/bytedance/crash/NpthCore$GwpAsanImpl;

    return-void
.end method

.method public static setLogcatImpl(Lcom/bytedance/crash/runtime/i;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/j;->setLogcatImpl(Lcom/bytedance/crash/runtime/i;)V

    return-void
.end method

.method public static setNativeHeapTrackImpl(Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/NpthCore;->j:Lcom/bytedance/crash/NpthCore$NativeHeapTrackerImpl;

    return-void
.end method

.method public static setRequestIntercept(Lcom/bytedance/crash/upload/k;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/upload/g;->setRequestIntercept(Lcom/bytedance/crash/upload/k;)V

    return-void
.end method

.method public static startGwpAsan(Z)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/NpthCore;->k:Lcom/bytedance/crash/NpthCore$GwpAsanImpl;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/NpthCore$GwpAsanImpl;->a(Z)V

    :cond_0
    return-void
.end method

.method public static stopAnr()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/NpthCore;->a:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/anr/l;->getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/l;->stopMonitorANR()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->c:Z

    :cond_0
    return-void
.end method

.method public static stopEnsure()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->i:Z

    return-void
.end method

.method public static stopUpload()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/NpthCore;->h:Z

    return-void
.end method

.method public static unregisterCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/runtime/c;->removeCrashCallback(Lcom/bytedance/crash/ICrashCallback;Lcom/bytedance/crash/CrashType;)V

    return-void
.end method

.method public static unregisterOOMCallback(Lcom/bytedance/crash/IOOMCallback;Lcom/bytedance/crash/CrashType;)V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/crash/runtime/c;->removeOOMCallback(Lcom/bytedance/crash/IOOMCallback;)V

    return-void
.end method
