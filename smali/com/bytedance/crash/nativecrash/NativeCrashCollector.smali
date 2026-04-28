.class public Lcom/bytedance/crash/nativecrash/NativeCrashCollector;
.super Ljava/lang/Object;
.source "NativeCrashCollector.java"


# static fields
.field private static final a:I = 0x6

.field private static b:Z

.field private static c:Lcom/bytedance/crash/IScriptCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/bytedance/crash/IScriptCallback;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->c:Lcom/bytedance/crash/IScriptCallback;

    return-object v0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V
    .locals 17

    const-string v1, "NPTH_CATCH"

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p8 .. p8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p9 .. p9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/u;->getCoreDumpFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v14, p7

    move-object v15, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move-object v14, v0

    move-object v15, v14

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    const-string v2, "notifyNativeCrashEx: enter"

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/bytedance/crash/CrashCallbackEx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v0, "notifyNativeCrashEx: begin"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    const/4 v3, 0x0

    sget-object v5, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    move-object/from16 v4, p0

    move-wide/from16 v6, p1

    move-wide/from16 v8, p3

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move-object v12, v14

    move-object v13, v15

    invoke-virtual/range {v2 .. v13}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    const-string v0, "notifyNativeCrashEx: end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyNativeCrashEx: sleep time = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/ConfigManager;->getDelayTime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getDelayTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    const-string v0, "notifyNativeCrashEx: sleep end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/Thread;)V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/c;->getNativeCrashCallbackMap()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/ICrashCallback;

    :try_start_0
    sget-object v2, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-interface {v1, v2, p0, p1}, Lcom/bytedance/crash/ICrashCallback;->onCrash(Lcom/bytedance/crash/CrashType;Ljava/lang/String;Ljava/lang/Thread;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const-string v0, "main"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/ae;->getStackInfo([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v2

    div-int/lit8 v3, v2, 0x2

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/Thread;

    invoke-virtual {v0, v2}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_4

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_2
    aget-object p0, v2, v3

    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/ae;->getStackInfo([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method public static enableCallbackStack()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->b:Z

    return-void
.end method

.method public static onNativeCrash(Ljava/lang/String;)V
    .locals 12

    const-string v0, ""

    const-string v1, "[onNativeCrash] enter"

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v11, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory()Ljava/io/File;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v2, "custom_lib_uuid.txt"

    invoke-direct {v1, v11, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/i;->c(Ljava/io/File;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/i;->dumpGfxInfo(Ljava/io/File;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/i;->dumpViewTree(Ljava/io/File;)V

    new-instance v1, Lcom/bytedance/crash/entity/b;

    invoke-direct {v1}, Lcom/bytedance/crash/entity/b;-><init>()V

    const/4 v2, 0x0

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/upload/d;->getInst()Lcom/bytedance/crash/upload/d;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/upload/d;->forceUploadWhenCrash()V

    invoke-static {v11}, Lcom/bytedance/crash/util/u;->getNativeCrashCallbackFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v4

    sget-object v5, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    new-instance v6, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;

    invoke-direct {v6, p0, v3}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;-><init>(Ljava/lang/String;Ljava/io/File;)V

    const/4 p0, 0x1

    invoke-virtual {v4, v5, v2, v6, p0}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/runtime/assembly/b$a;Z)Lcom/bytedance/crash/entity/b;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-boolean v1, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->b:Z

    if-nez v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    new-instance v0, Lcom/bytedance/crash/nativecrash/j;

    invoke-direct {v0, v11, v3, v4}, Lcom/bytedance/crash/nativecrash/j;-><init>(Ljava/io/File;J)V

    invoke-virtual {v0, v11}, Lcom/bytedance/crash/nativecrash/j;->rebuildText(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getCrashContent()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;Ljava/lang/Thread;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getProcessName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v9

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    sget-boolean p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->b:Z

    if-nez p0, :cond_2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v0, v2}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;Ljava/lang/Thread;)V

    goto :goto_2

    :cond_2
    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    new-instance p0, Lcom/bytedance/crash/nativecrash/j;

    invoke-direct {p0, v11, v3, v4}, Lcom/bytedance/crash/nativecrash/j;-><init>(Ljava/io/File;J)V

    invoke-virtual {p0, v11}, Lcom/bytedance/crash/nativecrash/j;->rebuildText(Ljava/io/File;)V

    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/j;->getCrashContent()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;Ljava/lang/Thread;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/j;->getProcessName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v9

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v10

    invoke-static/range {v2 .. v11}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V

    :goto_2
    return-void

    :catchall_1
    move-exception p0

    sget-boolean v3, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->b:Z

    if-nez v3, :cond_4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {v0, v2}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;Ljava/lang/Thread;)V

    goto :goto_4

    :cond_4
    :goto_3
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    new-instance v0, Lcom/bytedance/crash/nativecrash/j;

    invoke-direct {v0, v11, v3, v4}, Lcom/bytedance/crash/nativecrash/j;-><init>(Ljava/io/File;J)V

    invoke-virtual {v0, v11}, Lcom/bytedance/crash/nativecrash/j;->rebuildText(Ljava/io/File;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getCrashContent()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;Ljava/lang/Thread;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getProcessName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v10

    invoke-static/range {v2 .. v11}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V

    :goto_4
    throw p0
.end method

.method public static priorCount()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method public static setScriptStackCallback(Lcom/bytedance/crash/IScriptCallback;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->c:Lcom/bytedance/crash/IScriptCallback;

    return-void
.end method
