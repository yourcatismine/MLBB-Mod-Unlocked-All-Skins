.class public Lcom/bytedance/crash/runtime/b;
.super Ljava/lang/Object;
.source "ApmConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/runtime/b$a;
    }
.end annotation


# static fields
.field public static final NPTH_SIMPLE_SETTING:Ljava/lang/String; = "npth_simple_setting"

.field private static final a:Ljava/lang/String; = "exception_modules"

.field private static final b:Ljava/lang/String; = "npth"

.field private static final c:Ljava/lang/String; = "exception"

.field private static final d:Ljava/lang/String; = "enable_upload"

.field private static final e:Ljava/lang/String; = "custom_event_settings"

.field private static final f:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/bytedance/crash/runtime/b$a;",
            ">;"
        }
    .end annotation
.end field

.field private static g:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lcom/bytedance/crash/runtime/b;->f:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_network_disaster"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static anrAtributeLongLongMessageTime(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "anr_atribute_long_long_message_time"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static anrAtributeLongMessageTime(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "anr_atribute_long_message_time"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static b()Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "crash_upload_domain"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getStringFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static c()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "crash_upload_domain_list"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static disableCrashWithCustomFiles()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_crash_with_custom_files"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static disableForceAnrBlock()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_force_anr_block"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static disableKillHistory()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_kill_history"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static disableKillHistoryData()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_kill_history_data"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static disableKillHistorySubProcess()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_kill_history_subprocess"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static disableKillHistoryWithAlog()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_kill_history_alog"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static disableLooperMonitor()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "disable_looper_monitor"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableANR(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->isInited(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/upload/a;->fetchSync()V

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->enableANR(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static enableAllThreadStackNative()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_all_thread_stack_native"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableAllWorker()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_all_worker"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableAnrAllProcessTrace()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_anr_all_process_trace"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableAnrDumpForJavaCrash()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_anr_dump_for_java_crash"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableAnrWithSystemTracesTxt()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "anr_with_traces_txt"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableBackgroundKilledAnr()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_background_killed_anr"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableCoredump()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_coredump"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableDebug()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_debug"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableEnvMonitor()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_env_monitor"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableForceUploadApm()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "force_apm_crash"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableGwpASAN()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_gwp_asan"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableHprofAllCrash()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_hprof_all_java_crash"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableJavaCrash(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->isInited(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/upload/a;->fetchSync()V

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->enableJavaCrash(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static enableKillHistoryDataSub()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_kill_history_data_sub"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableKillHistoryErr()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_kill_history_err"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableKilledAnr()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_killed_anr"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableLaunchCrash(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->isInited(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/upload/a;->fetchSync()V

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->enableLaunchCrash(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static enableNativeCrash(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->isInited(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/upload/a;->fetchSync()V

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/runtime/e;->enableNativeCrash(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static enableNativeHeapMemInfo()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_native_heap_mem_info"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableNativeHeapTrack()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_native_heap_track"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enablePthreadKeyMonitor()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_pthread_key_monitor"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableUploadCoreDump()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "upload_core_dump"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    :cond_0
    return v1
.end method

.method public static enableUploadCrashCrash()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "upload_crash_crash"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static enableUploadForkCrash()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_upload_fork_crash"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static ensureEnable()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/config/a;->enableEnsure(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static findConfigWithAid(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method

.method public static g()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "native_heap_params"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static getAppConfig()Lorg/json/JSONObject;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/config/a;->getRawJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public static getCoreAndGwpAsanCheckTime(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "coredump_gwpasan_check_time"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCrashFileSizeLimit(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "crash_file_size_limit"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getCrashInnerLimit(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "crash_inner_limit"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getDeleteConfigFile(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "npth_delete_config"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getEnableApiLevelArray()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "enable_api_level"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static getEnableDeviceBrandArray()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "enable_device_brand"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static getExceptionMessageSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/config/a;->getByToken(Ljava/lang/Object;)Lcom/bytedance/crash/runtime/config/a;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/crash/runtime/config/a;->getExceptionMessageSampled(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getExitReasonLimit(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "exit_reason_limit"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getGwpAsanInitParam()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "gwp_asan_set_init_param"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static getGwpHookMonitorPath()Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "gwp_asan_monitor_path"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getStringFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static varargs getIntResult(I[Ljava/lang/String;)I
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lcom/bytedance/crash/util/q;->getFromParent(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getKillHistoryLimit(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "kill_history_limit"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getLogTypeSwitch(Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/config/a;->getAppConfig()Lcom/bytedance/crash/runtime/config/a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {v0, p0}, Lcom/bytedance/crash/runtime/config/a;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getLogTypeSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/config/a;->getByToken(Ljava/lang/Object;)Lcom/bytedance/crash/runtime/config/a;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/crash/runtime/config/a;->getLogTypeSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static getMapsCollectInterval(I)I
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "maps_collect_interval"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/bytedance/crash/runtime/b;->getIntResult(I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getMaxUtmThreadIgnore()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "max_utm_thread_ignore"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static getNativeCrashFeature()Lorg/json/JSONArray;
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "npth_simple_setting"

    const-string v2, "native_crash_feature"

    const-string v3, "custom_event_settings"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/q;->getArrayFromParent(Lorg/json/JSONObject;[Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public static getNpthConfigFromRawConfig(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "exception_modules"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "npth"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v0
.end method

.method public static varargs getSampleResult([Ljava/lang/String;)I
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, -0x1

    invoke-static {v0, v1, p0}, Lcom/bytedance/crash/util/q;->getFromParent(Lorg/json/JSONObject;I[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getServiceNameSwitchToken(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/config/a;->getByToken(Ljava/lang/Object;)Lcom/bytedance/crash/runtime/config/a;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/crash/runtime/config/a;->getServiceNameSwitch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static h()Z
    .locals 3

    const-string v0, "npth_simple_setting"

    const-string v1, "enable_upload_custom_java_crash"

    const-string v2, "custom_event_settings"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isInited()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->getAppConfig()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static onAppConfigUpdate()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->c()Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/a;->a(Ljava/lang/String;Lorg/json/JSONArray;)V

    sget-object v0, Lcom/bytedance/crash/runtime/b;->f:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/runtime/b$a;

    sget-boolean v2, Lcom/bytedance/crash/runtime/b;->g:Z

    if-nez v2, :cond_0

    invoke-interface {v1}, Lcom/bytedance/crash/runtime/b$a;->configInit()V

    :cond_0
    invoke-interface {v1}, Lcom/bytedance/crash/runtime/b$a;->configFresh()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/runtime/b;->g:Z

    return-void
.end method

.method public static registerConfigRefreshListener(Lcom/bytedance/crash/runtime/b$a;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/b;->f:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/bytedance/crash/runtime/b;->g:Z

    if-eqz v0, :cond_0

    invoke-interface {p0}, Lcom/bytedance/crash/runtime/b$a;->configInit()V

    invoke-interface {p0}, Lcom/bytedance/crash/runtime/b$a;->configFresh()V

    :cond_0
    return-void
.end method

.method public static updateConfig(Lorg/json/JSONArray;Z)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fromnet "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "apmconfig"

    invoke-static {v2, v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCommonParams()Lcom/bytedance/crash/runtime/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/d;->getAid()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    :try_start_0
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "update config "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {v4, v3}, Lcom/bytedance/crash/runtime/config/a;->updateConfigWithAid(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {v0, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->onAppConfigUpdate()V

    :cond_1
    invoke-static {v4, p1}, Lcom/bytedance/crash/upload/n;->onUpdateAidConfig(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    invoke-static {}, Lcom/bytedance/crash/upload/n;->shouldUpdateInvalid()Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/upload/n;->afterUpdateConfig()V

    :cond_4
    return-void
.end method
