.class final Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;
.super Ljava/lang/Object;
.source "NativeCrashCollector.java"

# interfaces
.implements Lcom/bytedance/crash/runtime/assembly/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->onNativeCrash(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;->b:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterAssembly(ILcom/bytedance/crash/entity/b;Z)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;->b:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {v1, p3, v0}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/crash/alog/a;->flushData()V

    :cond_0
    return-object p2
.end method

.method public beforeAssembly(ILcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;
    .locals 4

    const/4 v0, 0x1

    const-string v1, "true"

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    goto/16 :goto_2

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableAllThreadStackNative()Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getAllStackTraces(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "all_thread_stacks"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "has_all_thread_stack"

    invoke-virtual {p2, p1, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto/16 :goto_2

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v2

    const/16 v3, 0x64

    invoke-static {v3, v0, v1}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "history_message"

    invoke-virtual {p2, v1, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "current_message"

    invoke-virtual {p2, p1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "pending_messages"

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableLooperMonitor()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v0, "disable_looper_monitor"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string p1, "alive_pids"

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->getAlivePids()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;->a:Ljava/lang/String;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/crash/nativecrash/NativeCrashCollector$1;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "java_data"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_4
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrashWhenNativeCrash()Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    const-string v1, "false"

    :goto_0
    const-string p1, "crash_after_crash"

    invoke-virtual {p2, p1, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a()Lcom/bytedance/crash/IScriptCallback;

    move-result-object p1

    if-eqz p1, :cond_6

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->a()Lcom/bytedance/crash/IScriptCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/crash/IScriptCallback;->getScriptStackWhenCrash()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_1
    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    const-string v0, "game_script_stack"

    invoke-virtual {p2, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_6
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    sget-object v0, Lcom/bytedance/crash/CrashType;->NATIVE:Lcom/bytedance/crash/CrashType;

    invoke-static {p1, v0}, Lcom/bytedance/crash/runtime/f;->onCrash(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V

    :cond_7
    :goto_2
    return-object p2
.end method

.method public onException(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method
