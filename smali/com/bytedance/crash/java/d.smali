.class public Lcom/bytedance/crash/java/d;
.super Ljava/lang/Object;
.source "JavaCrash.java"

# interfaces
.implements Lcom/bytedance/crash/java/c;


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/java/d;->a:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/bytedance/crash/java/d;->b:Z

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V
    .locals 17

    const-string v1, "NPTH_CATCH"

    :try_start_0
    const-string v0, "notifyJavaCrashEx: enter"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p9 .. p9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p10 .. p10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v14, p8

    move-object v15, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move-object v14, v0

    move-object v15, v14

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    move-object/from16 v13, p2

    invoke-virtual {v0, v13}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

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
    const-string v0, "notifyJavaCrashEx: begin"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    const/4 v3, 0x0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getProcessName()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-wide/from16 v6, p3

    move-wide/from16 v8, p5

    move-object/from16 v11, p7

    move-object v12, v14

    move-object v13, v15

    invoke-virtual/range {v2 .. v13}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    const-string v0, "notifyJavaCrashEx: end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    move-object/from16 v13, p2

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyJavaCrashEx: sleep time = "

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

    const-string v0, "notifyJavaCrashEx: sleep end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/java/d;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/crash/java/d;->b:Z

    return p0
.end method

.method public static priorCount()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method


# virtual methods
.method public a(JLjava/lang/Thread;Ljava/lang/Throwable;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZ)V
    .locals 24

    move-object/from16 v11, p0

    move-object/from16 v1, p5

    new-instance v10, Ljava/io/File;

    iget-object v0, v11, Lcom/bytedance/crash/java/d;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-direct {v10, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    invoke-static {v10}, Lcom/bytedance/crash/util/m;->lockWhenCrash(Ljava/io/File;)I

    move-result v0

    invoke-static/range {p4 .. p4}, Lcom/bytedance/crash/util/ae;->isOutOfMemoryError(Ljava/lang/Throwable;)Z

    move-result v13

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    new-instance v4, Lcom/bytedance/crash/java/e;

    iget-boolean v5, v11, Lcom/bytedance/crash/java/d;->b:Z

    move-object v12, v4

    move-object/from16 v14, p4

    move-wide/from16 v15, p1

    move-object/from16 v17, p7

    move/from16 v18, p8

    move-object/from16 v19, p3

    move-object/from16 v20, p5

    move-object/from16 v21, v10

    move/from16 v22, v5

    move/from16 v23, p9

    invoke-direct/range {v12 .. v23}, Lcom/bytedance/crash/java/e;-><init>(ZLjava/lang/Throwable;JLjava/lang/String;ZLjava/lang/Thread;Ljava/lang/String;Ljava/io/File;ZZ)V

    const/4 v5, 0x0

    const/4 v12, 0x1

    invoke-virtual {v2, v3, v5, v4, v12}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;Lcom/bytedance/crash/runtime/assembly/b$a;Z)Lcom/bytedance/crash/entity/b;

    move-result-object v2

    if-lez v0, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->unlockWhenCrash(I)V

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/util/p;->mayNoSpace()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/util/p;->mayFDLimit()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_1
    const-string v0, "no_space"

    const-string v3, "direct"

    invoke-virtual {v2, v0, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/p;->mayFDLimit()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "fd_leak"

    const-string v3, "true"

    invoke-virtual {v2, v0, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_2
    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    :try_start_0
    iget-boolean v2, v11, Lcom/bytedance/crash/java/d;->b:Z

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3, v1}, Lcom/bytedance/crash/upload/d;->repackBodyFinally(Lorg/json/JSONObject;ZLjava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    move-object v13, v0

    iget-object v0, v11, Lcom/bytedance/crash/java/d;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v14

    invoke-static/range {p4 .. p4}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    iget-boolean v0, v11, Lcom/bytedance/crash/java/d;->b:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_1

    :cond_3
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v3

    iget-boolean v2, v11, Lcom/bytedance/crash/java/d;->b:Z

    if-eqz v2, :cond_4

    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    :cond_4
    move-object v2, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move-wide/from16 v5, p1

    move-object v8, v13

    move-object v9, v10

    move-object v15, v10

    move-object v10, v14

    invoke-direct/range {v0 .. v10}, Lcom/bytedance/crash/java/d;->a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "disposeException: isStopUpload == true, return"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_5
    invoke-static {v13, v14}, Lcom/bytedance/crash/util/z;->checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_6

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v12}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v1, Lcom/bytedance/crash/java/d$1;

    move-object/from16 p1, v1

    move-object/from16 p2, p0

    move-object/from16 p3, v13

    move-object/from16 p4, v14

    move-object/from16 p5, v15

    move-object/from16 p6, v0

    invoke-direct/range {p1 .. p6}, Lcom/bytedance/crash/java/d$1;-><init>(Lcom/bytedance/crash/java/d;Lorg/json/JSONObject;Ljava/io/File;Ljava/io/File;Ljava/util/concurrent/CountDownLatch;)V

    :try_start_1
    new-instance v2, Ljava/lang/Thread;

    invoke-direct {v2, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x5

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :cond_6
    iget-boolean v0, v11, Lcom/bytedance/crash/java/d;->b:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_2

    :cond_7
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_2
    invoke-virtual {v0}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, v11, Lcom/bytedance/crash/java/d;->b:Z

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getLaunchUploadUrl()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_8
    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v1

    :goto_3
    const-string v2, "header"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v12, [Ljava/io/File;

    const/4 v4, 0x0

    aput-object v14, v3, v4

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/io/File;)Lcom/bytedance/crash/upload/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {v15}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :catchall_0
    :cond_9
    :goto_4
    return-void
.end method

.method public needDisposeException(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
