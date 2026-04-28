.class Lcom/bytedance/crash/java/e;
.super Ljava/lang/Object;
.source "JavaCrashBaseCallback.java"

# interfaces
.implements Lcom/bytedance/crash/runtime/assembly/b$a;


# instance fields
.field a:Z

.field b:Ljava/lang/Throwable;

.field c:J

.field d:Ljava/lang/String;

.field e:Z

.field f:Ljava/lang/Thread;

.field g:Ljava/lang/String;

.field h:Z

.field i:Ljava/io/File;

.field j:Z


# direct methods
.method public constructor <init>(ZLjava/lang/Throwable;JLjava/lang/String;ZLjava/lang/Thread;Ljava/lang/String;Ljava/io/File;ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/bytedance/crash/java/e;->a:Z

    iput-object p7, p0, Lcom/bytedance/crash/java/e;->f:Ljava/lang/Thread;

    iput-object p2, p0, Lcom/bytedance/crash/java/e;->b:Ljava/lang/Throwable;

    iput-wide p3, p0, Lcom/bytedance/crash/java/e;->c:J

    iput-object p5, p0, Lcom/bytedance/crash/java/e;->d:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/bytedance/crash/java/e;->e:Z

    iput-object p8, p0, Lcom/bytedance/crash/java/e;->g:Ljava/lang/String;

    iput-object p9, p0, Lcom/bytedance/crash/java/e;->i:Ljava/io/File;

    iput-boolean p10, p0, Lcom/bytedance/crash/java/e;->h:Z

    iput-boolean p11, p0, Lcom/bytedance/crash/java/e;->j:Z

    return-void
.end method


# virtual methods
.method public afterAssembly(ILcom/bytedance/crash/entity/b;Z)Lcom/bytedance/crash/entity/b;
    .locals 3

    invoke-static {p1}, Lcom/bytedance/crash/util/z;->stepTag(I)I

    move-result p3

    invoke-static {p3}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result p3

    if-eqz p3, :cond_0

    return-object p2

    :cond_0
    :try_start_0
    new-instance p3, Ljava/io/File;

    iget-object v0, p0, Lcom/bytedance/crash/java/e;->i:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/bytedance/crash/java/e;->i:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p3, p1, v0}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p2
.end method

.method public beforeAssembly(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 5

    const/4 v0, 0x1

    const-string v1, "false"

    const-string v2, "true"

    if-eqz p1, :cond_e

    if-eq p1, v0, :cond_8

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto/16 :goto_6

    :cond_0
    const-string p1, "crash_uuid"

    iget-object v0, p0, Lcom/bytedance/crash/java/e;->g:Ljava/lang/String;

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_1
    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->a:Z

    if-nez p1, :cond_11

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    goto/16 :goto_6

    :cond_2
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v1, "trace.txt"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->supportAnrDump()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableAnrDumpForJavaCrash()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/util/NativeTools;->anrDump(Ljava/lang/String;)Z

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object p1, v0

    :goto_0
    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/bytedance/crash/anr/c;->parseTraceInfo(Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Landroid/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONObject;

    goto :goto_1

    :cond_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getAllStackTraces(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    :goto_1
    if-eqz p1, :cond_11

    const-string v0, "all_thread_stacks"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_4
    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->a:Z

    if-eqz p1, :cond_5

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    :cond_5
    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->h:Z

    if-eqz p1, :cond_6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/launch/a;->getDeviceId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "launch_did"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6
    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v3

    const/16 v4, 0x64

    invoke-static {v4, v0, v1}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "history_message"

    invoke-virtual {p2, v1, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "current_message"

    invoke-virtual {p2, p1, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "pending_messages"

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableLooperMonitor()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v0, "disable_looper_monitor"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->a:Z

    if-nez p1, :cond_7

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableHprofAllCrash()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "may_have_hprof"

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    iget-object p1, p0, Lcom/bytedance/crash/java/e;->f:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/bytedance/crash/java/e;->b:Ljava/lang/Throwable;

    iget-boolean v1, p0, Lcom/bytedance/crash/java/e;->h:Z

    iget-wide v2, p0, Lcom/bytedance/crash/java/e;->c:J

    invoke-static {p1, v0, v1, v2, v3}, Lcom/bytedance/crash/java/a;->hprofCallback(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V

    :cond_7
    const-string p1, "alive_pids"

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->getAlivePids()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_8
    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->h:Z

    if-eqz p1, :cond_9

    iget-wide v3, p0, Lcom/bytedance/crash/java/e;->c:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "timestamp"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "main_process"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "crash_type"

    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_9
    iget-object p1, p0, Lcom/bytedance/crash/java/e;->f:Ljava/lang/Thread;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_a
    const-string p1, ""

    :goto_2
    const-string v0, "crash_thread_name"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "tid"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrashWhenJavaCrash()Z

    move-result p1

    if-eqz p1, :cond_b

    move-object p1, v2

    goto :goto_3

    :cond_b
    move-object p1, v1

    :goto_3
    const-string v0, "crash_after_crash"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->duringNativeCrash()Z

    move-result p1

    if-eqz p1, :cond_c

    move-object v1, v2

    :cond_c
    const-string p1, "crash_after_native"

    invoke-virtual {p2, p1, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/java/a;->getInstance()Lcom/bytedance/crash/java/a;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/crash/java/e;->f:Ljava/lang/Thread;

    iget-object v1, p0, Lcom/bytedance/crash/java/e;->b:Ljava/lang/Throwable;

    iget-boolean v2, p0, Lcom/bytedance/crash/java/e;->h:Z

    invoke-virtual {p1, v0, v1, v2, p2}, Lcom/bytedance/crash/java/a;->exceptionCallback(Ljava/lang/Thread;Ljava/lang/Throwable;ZLcom/bytedance/crash/entity/b;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    iget-boolean v0, p0, Lcom/bytedance/crash/java/e;->h:Z

    if-eqz v0, :cond_d

    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_4

    :cond_d
    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_4
    invoke-static {p1, v0}, Lcom/bytedance/crash/runtime/f;->onCrash(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V

    goto/16 :goto_6

    :cond_e
    iget-object p1, p0, Lcom/bytedance/crash/java/e;->b:Ljava/lang/Throwable;

    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "data"

    invoke-virtual {p2, v3, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->a:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v3, "isOOM"

    invoke-virtual {p2, v3, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->h:Z

    if-eqz p1, :cond_f

    const-string p1, "event_type"

    const-string v0, "start_crash"

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_5

    :cond_f
    const-string p1, "isJava"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_5
    iget-wide v3, p0, Lcom/bytedance/crash/java/e;->c:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "crash_time"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getLaunchMode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "launch_mode"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getLaunchTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v0, "launch_time"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->j:Z

    if-eqz p1, :cond_10

    move-object v1, v2

    :cond_10
    const-string p1, "from_custom"

    invoke-virtual {p2, p1, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    iget-object p1, p0, Lcom/bytedance/crash/java/e;->d:Ljava/lang/String;

    if-eqz p1, :cond_11

    const-string v0, "crash_md5"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/bytedance/crash/java/e;->d:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    iget-boolean p1, p0, Lcom/bytedance/crash/java/e;->e:Z

    if-eqz p1, :cond_11

    const-string v0, "has_ignore"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_11
    :goto_6
    return-object p2
.end method

.method public onException(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method
