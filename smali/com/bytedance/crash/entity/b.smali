.class public Lcom/bytedance/crash/entity/b;
.super Ljava/lang/Object;
.source "CrashBody.java"


# static fields
.field public static final ACTIVITY_TRACE:Ljava/lang/String; = "activity_trace"

.field public static final ACTIVITY_TRACK:Ljava/lang/String; = "activity_track"

.field public static final ALIVE_ACTIVITIES:Ljava/lang/String; = "alive_activities"

.field public static final ALIVE_PIDS:Ljava/lang/String; = "alive_pids"

.field public static final ALL_THREAD_STACKS:Ljava/lang/String; = "all_thread_stacks"

.field public static final ALOG_DIR:Ljava/lang/String; = "alogDir"

.field public static final ALOG_INITED:Ljava/lang/String; = "alog_inited"

.field public static final ANR_TIMESTAMP:Ljava/lang/String; = "anr_timestamp"

.field public static final APP_START_TIME:Ljava/lang/String; = "app_start_time"

.field public static final APP_START_TIME_READABLE:Ljava/lang/String; = "app_start_time_readable"

.field public static final APP_START_UP_TIME:Ljava/lang/String; = "app_start_up_time"

.field public static final BATTERY:Ljava/lang/String; = "battery"

.field public static final BUSINESS:Ljava/lang/String; = "business"

.field public static final CFG_CRASH_TYPE:Ljava/lang/String; = "config_crash"

.field public static final COMMIT_ID:Ljava/lang/String; = "commit_id"

.field public static final CORE_DUMP_BYTEST:Ljava/lang/String; = "coredump_bytest"

.field public static final CORE_DUMP_CFG_UPDATE:Ljava/lang/String; = "coredump_cfg_update"

.field public static final CORE_DUMP_CFG_VALID:Ljava/lang/String; = "coredump_send_cfg_valid"

.field public static final CORE_DUMP_DELETE:Ljava/lang/String; = "coredump_delete"

.field public static final CORE_DUMP_REAL_SIEZ:Ljava/lang/String; = "coredump_real_size"

.field public static final CORE_DUMP_UUID:Ljava/lang/String; = "core_dump_uuid"

.field public static final CORE_DUMP_VER:Ljava/lang/String; = "coredump_ver"

.field public static final CRASH_COST:Ljava/lang/String; = "crash_cost"

.field public static final CRASH_LIB_UUID:Ljava/lang/String; = "crash_lib_uuid"

.field public static final CRASH_NAME:Ljava/lang/String; = "crash_name"

.field public static final CRASH_REASON:Ljava/lang/String; = "crash_reason"

.field public static final CRASH_THREAD_NAME:Ljava/lang/String; = "crash_thread_name"

.field public static final CRASH_TIME:Ljava/lang/String; = "crash_time"

.field public static final CRASH_TYPE:Ljava/lang/String; = "crash_type"

.field public static final CRASH_TYPE_SIMPLE:Ljava/lang/String; = "simple"

.field public static final CRASH_TYPE_STEP:Ljava/lang/String; = "step"

.field public static final CRASH_UUID:Ljava/lang/String; = "crash_uuid"

.field public static final CUSTOM:Ljava/lang/String; = "custom"

.field public static final CUSTOM_LONG:Ljava/lang/String; = "custom_long"

.field public static final DATA:Ljava/lang/String; = "data"

.field public static final DETECTED_FD_LEAK:Ljava/lang/String; = "detected_fd_leak"

.field public static final EVENT_TYPE:Ljava/lang/String; = "event_type"

.field public static final EXIT_INFO:Ljava/lang/String; = "exit_info"

.field public static final FD_COUNT:Ljava/lang/String; = "fd_count"

.field public static final FD_LEAK:Ljava/lang/String; = "fd_leak"

.field public static final FD_LEAK_REASON:Ljava/lang/String; = "fd_leak_reason"

.field public static final FEATURES_NUM:Ljava/lang/String; = "features_num"

.field public static final FEATURES_STR:Ljava/lang/String; = "features_str"

.field public static final FILTERS:Ljava/lang/String; = "filters"

.field public static final FINISH_ACTIVITIES:Ljava/lang/String; = "finish_activities"

.field public static final HAS_ASAN:Ljava/lang/String; = "has_asan"

.field public static final HAS_ASAN_FILE:Ljava/lang/String; = "has_asan_file"

.field public static final HAS_CRASH_BEFORE:Ljava/lang/String; = "crash_after_crash"

.field public static final HAS_DUMP:Ljava/lang/String; = "has_dump"

.field public static final HAS_EXIT_INFO:Ljava/lang/String; = "has_exit_info"

.field public static final HAS_GWP_ASAN:Ljava/lang/String; = "has_gwpasan"

.field public static final HAS_JAVA_STACK:Ljava/lang/String; = "has_java_stack"

.field public static final HAS_KILL_INFO:Ljava/lang/String; = "has_kill_info"

.field public static final HAS_NATIVE_BEFORE:Ljava/lang/String; = "crash_after_native"

.field public static final HAVE_CORE_DUMP:Ljava/lang/String; = "may_have_core_dump"

.field public static final HEADER:Ljava/lang/String; = "header"

.field public static final IS_64_DEVICES:Ljava/lang/String; = "is_64_devices"

.field public static final IS_64_RUNTIME:Ljava/lang/String; = "is_64_runtime"

.field public static final IS_BACKGROUND:Ljava/lang/String; = "is_background"

.field public static final IS_DART:Ljava/lang/String; = "is_dart"

.field public static final IS_FORK_PROCESS:Ljava/lang/String; = "fork_crash"

.field public static final IS_JAVA:Ljava/lang/String; = "isJava"

.field public static final IS_NATIVE_CRASH:Ljava/lang/String; = "is_native_crash"

.field public static final IS_NO_SPACE:Ljava/lang/String; = "no_space"

.field public static final IS_OOM:Ljava/lang/String; = "isOOM"

.field public static final IS_ROOT:Ljava/lang/String; = "is_root"

.field public static final IS_X86_DEVICES:Ljava/lang/String; = "is_x86_devices"

.field public static final JAVA_END_TIME:Ljava/lang/String; = "java_end"

.field public static final JAVA_HEAP_LEAK:Ljava/lang/String; = "java_heap_leak"

.field public static final JAVA_HEAP_USAGE:Ljava/lang/String; = "java_heap_usage"

.field public static final JENKINS_JOB_ID:Ljava/lang/String; = "jenkins_job_id"

.field public static final KEY_JAVA_DATA:Ljava/lang/String; = "java_data"

.field public static final LAST_CREATE_ACTIVITY:Ljava/lang/String; = "last_create_activity"

.field public static final LAST_PAUSE_ACTIVITY:Ljava/lang/String; = "last_pause_activity"

.field public static final LAST_RESUME_ACTIVITY:Ljava/lang/String; = "last_resume_activity"

.field public static final LAST_START_ACTIVITY:Ljava/lang/String; = "last_start_activity"

.field public static final LAST_STOP_ACTIVITY:Ljava/lang/String; = "last_stop_activity"

.field public static final LAUNCH_DID:Ljava/lang/String; = "launch_did"

.field public static final LAUNCH_MODE:Ljava/lang/String; = "launch_mode"

.field public static final LAUNCH_TIME:Ljava/lang/String; = "launch_time"

.field public static final LIB_NAME:Ljava/lang/String; = "lib_name"

.field public static final LIB_UUID:Ljava/lang/String; = "lib_uuid"

.field public static final LOGCAT:Ljava/lang/String; = "logcat"

.field public static final MAIN_PROCESS:Ljava/lang/String; = "main_process"

.field public static final MAPS_SIZE:Ljava/lang/String; = "maps_size"

.field public static final MEMINFO:Ljava/lang/String; = "memory_info"

.field public static final MEMORY_LEAK:Ljava/lang/String; = "memory_leak"

.field public static final MEMORY_SIZE:Ljava/lang/String; = "memory_size"

.field public static final MINI_APP_ID:Ljava/lang/String; = "miniapp_id"

.field public static final MIRA_INIT:Ljava/lang/String; = "mira_init"

.field public static final NATIVE_DLG:Ljava/lang/String; = "native_dlg"

.field public static final NATIVE_HEAP_LEAK:Ljava/lang/String; = "native_heap_leak"

.field public static final NATIVE_HEAP_LEAK_300M:Ljava/lang/String; = "native_heap_leak_300M"

.field public static final NATIVE_HEAP_LEAK_500M:Ljava/lang/String; = "native_heap_leak_500M"

.field public static final NATIVE_HEAP_LEAK_800M:Ljava/lang/String; = "native_heap_leak_800M"

.field public static final NATIVE_LIB_BUILD_ID:Ljava/lang/String; = "native_library_build_id"

.field public static final NATIVE_LOG:Ljava/lang/String; = "native_log"

.field public static final NATIVE_OOM_REASON:Ljava/lang/String; = "native_oom_reason"

.field public static final PATCH_INFO:Ljava/lang/String; = "patch_info"

.field public static final PID:Ljava/lang/String; = "pid"

.field public static final PLUGIN_INFO:Ljava/lang/String; = "plugin_info"

.field public static final PROCESS_NAME:Ljava/lang/String; = "process_name"

.field public static final REMOTE_PROCESS:Ljava/lang/String; = "remote_process"

.field public static final REPACK_TIME:Ljava/lang/String; = "repack_time"

.field public static final RESIDENT_SET_SIZE:Ljava/lang/String; = "rss"

.field public static final RUNNING_TASKS:Ljava/lang/String; = "running_tasks"

.field public static final SIGNAL_LINE:Ljava/lang/String; = "signal_line"

.field public static final STACK:Ljava/lang/String; = "stack"

.field public static final STACK_MD5:Ljava/lang/String; = "crash_md5"

.field public static final START_CRASH:Ljava/lang/String; = "start_crash"

.field public static final START_PID:Ljava/lang/String; = "start_pid"

.field public static final START_TIME:Ljava/lang/String; = "start_time"

.field public static final START_UUID:Ljava/lang/String; = "start_uuid"

.field public static final STORAGE:Ljava/lang/String; = "storage"

.field public static final SUCCESS_STEP:Ljava/lang/String; = "succ_step"

.field public static final THEADS_COUNT:Ljava/lang/String; = "threads_count"

.field public static final THEADS_LEAK:Ljava/lang/String; = "threads_leak"

.field public static final TID:Ljava/lang/String; = "tid"

.field public static final TIMESTAMP:Ljava/lang/String; = "timestamp"

.field public static final TOTAL_COST:Ljava/lang/String; = "total_cost"

.field public static final TOTAL_MEMORY_SIZE_THRESHOLD:I = 0x2bc000

.field public static final TOTAL_MEMORY_SIZE_THRESHOLD_64:I = 0x3b6000

.field public static final UPLOAD_SCENE:Ljava/lang/String; = "upload_scene"

.field public static final UPLOAD_SCENE_DIRECT:Ljava/lang/String; = "direct"

.field public static final UPLOAD_SCENE_NEW_PROCESS:Ljava/lang/String; = "new_process"

.field public static final UPLOAD_SCENE_SIMPLE:Ljava/lang/String; = "simple_crash"

.field public static final UPLOAD_SCENE_START:Ljava/lang/String; = "launch_scan"

.field public static final VMMEM_RANGE:Ljava/lang/String; = "vmsize_range"

.field private static final a:Ljava/lang/String; = "session_id"

.field private static final b:Ljava/lang/String; = "sdk_info"

.field private static final c:Ljava/lang/String; = "miniapp_version"

.field private static final d:Ljava/lang/String; = "package_name"

.field private static final e:Ljava/lang/String; = "version_code"

.field private static final f:I = 0x3c0

.field private static final g:I = 0x15e

.field public static final n:Ljava/lang/String; = "coredump_no_upload"

.field public static final o:Ljava/lang/String; = "coredump_miss"

.field public static final p:Ljava/lang/String; = "enable_slient_anr"

.field public static final v:Ljava/lang/String; = "has_minidump"

.field public static final w:Ljava/lang/String; = "from_custom"


# instance fields
.field private final h:Lorg/json/JSONObject;

.field private i:Lcom/bytedance/crash/entity/Header;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    return-void
.end method

.method private a(Ljava/lang/String;Lorg/json/JSONArray;)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "custom_long"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    invoke-static {v0, p1, p2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p0
.end method

.method private static a(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gtz v2, :cond_0

    const-string p0, "0 - 1K"

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x10000

    cmp-long v2, p0, v0

    if-gtz v2, :cond_1

    const-string p0, "1K - 64K"

    goto :goto_0

    :cond_1
    const-wide/32 v0, 0x80000

    cmp-long v2, p0, v0

    if-gtz v2, :cond_2

    const-string p0, "64K - 512K"

    goto :goto_0

    :cond_2
    const-wide/32 v0, 0x100000

    cmp-long v2, p0, v0

    if-gtz v2, :cond_3

    const-string p0, "512K - 1M"

    goto :goto_0

    :cond_3
    const-wide/32 v0, 0x4000000

    cmp-long v2, p0, v0

    if-gtz v2, :cond_4

    const-string p0, "1M - 64M"

    goto :goto_0

    :cond_4
    const-string p0, "64M - "

    :goto_0
    return-object p0
.end method

.method private static a(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    move-object v2, v0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-object v2
.end method

.method private a(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lorg/json/JSONArray;

    if-eqz v1, :cond_0

    check-cast v0, Lorg/json/JSONArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1

    :cond_1
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_2
    return-object v0
.end method

.method public static combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_2
    instance-of v3, v2, Lorg/json/JSONObject;

    if-eqz v3, :cond_3

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/crash/entity/b;->combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_3
    instance-of v3, v2, Lorg/json/JSONArray;

    if-eqz v3, :cond_5

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_1

    check-cast v2, Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v3, v4, :cond_4

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lorg/json/JSONObject;

    if-eqz v3, :cond_4

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lorg/json/JSONObject;

    if-eqz v3, :cond_4

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/crash/entity/b;->combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_4
    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v5, v3, :cond_1

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_6
    :goto_2
    return-void
.end method

.method public static hasMallocInfo(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashMallocInfoFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method public static hasMemoryInfo(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashMemInfoFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method public static isFdLeak(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getTotalFdCount(Ljava/lang/String;)I

    move-result p0

    const/16 v0, 0x3c0

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isMemoryLeak(Ljava/lang/String;)Z
    .locals 4

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getTotalMemSize(Ljava/lang/String;)I

    move-result p0

    int-to-long v0, p0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->getNativeOOMThreshold()J

    move-result-wide v2

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isThreadLeak(Ljava/lang/String;)Z
    .locals 1

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/g;->getTotalThreadsCount(Ljava/lang/String;)I

    move-result p0

    const/16 v0, 0x15e

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static putErr(Lorg/json/JSONObject;Ljava/lang/Throwable;)V
    .locals 3

    const-string v0, "npth_err_info"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method public static putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;F)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    float-to-double p0, p3

    invoke-virtual {v0, p2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-virtual {v0, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-static {v0, p2, p3}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method public static putJson(Lorg/json/JSONObject;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public static setStorageInfo(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 9

    const-string v0, "storage"

    invoke-static {p0, v0, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "inner_free"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    const-string v3, "sdcard_free"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "inner_free_real"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v1, v2}, Lcom/bytedance/crash/entity/b;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, v5}, Lcom/bytedance/crash/entity/b;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v8}, Lcom/bytedance/crash/entity/b;->a(J)Ljava/lang/String;

    move-result-object v2

    const-string v4, "filters"

    invoke-static {p0, v4, v0, p1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, v4, v6, v2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p0, v4, v3, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static warpDart(JLandroid/content/Context;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 3

    new-instance v0, Lcom/bytedance/crash/entity/b;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/b;-><init>()V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_dart"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "crash_time"

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "process_name"

    invoke-static {p2}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "data"

    invoke-virtual {v0, p0, p3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static wrapGame(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 3

    new-instance v0, Lcom/bytedance/crash/entity/b;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/b;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "crash_time"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "process_name"

    invoke-static {p0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "crash_name"

    invoke-virtual {v0, v1, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "crash_reason"

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p1, "data"

    invoke-virtual {v0, p1, p3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lcom/bytedance/crash/CrashType;->GAME:Lcom/bytedance/crash/CrashType;

    invoke-virtual {p1}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "crash_type"

    invoke-virtual {v0, p2, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    return-object v0
.end method

.method public static wrapJava(JLandroid/content/Context;Ljava/lang/Thread;Ljava/lang/Throwable;)Lcom/bytedance/crash/entity/b;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-nez v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    :cond_0
    new-instance v0, Lcom/bytedance/crash/entity/b;

    invoke-direct {v0}, Lcom/bytedance/crash/entity/b;-><init>()V

    const-string v1, "isJava"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "data"

    invoke-static {p4}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, v1, p4}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p4, "crash_time"

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p4, p0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string p0, "process_name"

    invoke-static {p2}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {p2}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "remote_process"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    if-nez p3, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {p3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_3

    const-string p1, "crash_thread_name"

    invoke-virtual {v0, p1, p0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    return-object v0
.end method


# virtual methods
.method public addAnrTimestamp(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "anr_timestamp"

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)V

    return-object p0
.end method

.method public addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "anr_timestamp"

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "custom"

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public addCustomLong(Ljava/lang/String;Ljava/util/List;)Lcom/bytedance/crash/entity/b;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/crash/entity/b;"
        }
    .end annotation

    if-nez p2, :cond_0

    return-object p0

    :cond_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/bytedance/crash/entity/b;->a(Ljava/lang/String;Lorg/json/JSONArray;)Lcom/bytedance/crash/entity/b;

    return-object p0
.end method

.method public addFeature(Ljava/lang/String;F)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "features_num"

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;F)V

    return-object p0
.end method

.method public addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "features_num"

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;J)V

    return-object p0
.end method

.method public addFeature(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "features_str"

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "filters"

    invoke-static {v0, v1, p1, p2}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public expandCustom(Lorg/json/JSONObject;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/bytedance/crash/entity/b;->combineJson(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method public filterDevice()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->is64BitDevice()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "is_64_devices"

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "is_64_runtime"

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->isX86Device()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "is_x86_devices"

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "kernel_version"

    invoke-static {}, Lcom/bytedance/crash/util/o;->getKernelVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/ab;->isHarmonyOs()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "is_hm_os"

    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    return-void
.end method

.method public getDataJson()Lorg/json/JSONObject;
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lorg/json/JSONArray;

    if-eqz v1, :cond_0

    check-cast v0, Lorg/json/JSONArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getHeader()Lcom/bytedance/crash/entity/Header;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->i:Lcom/bytedance/crash/entity/Header;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/entity/Header;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/bytedance/crash/entity/Header;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/crash/entity/b;->i:Lcom/bytedance/crash/entity/Header;

    invoke-virtual {p0, v0}, Lcom/bytedance/crash/entity/b;->setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->i:Lcom/bytedance/crash/entity/Header;

    return-object v0
.end method

.method public getHeaderJson()Lorg/json/JSONObject;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    const-string v1, "header"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getJson()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    return-object v0
.end method

.method public hasLogcat()Z
    .locals 3

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lorg/json/JSONArray;

    const-string v2, "logcat"

    if-eqz v1, :cond_0

    check-cast v0, Lorg/json/JSONArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/q;->jsonArrayEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    invoke-static {v0, v2}, Lcom/bytedance/crash/util/q;->jsonArrayEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public hasMallocInfo()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/b;->hasMallocInfo(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public hasMemInfo()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/b;->hasMemoryInfo(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isFdLeak()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/b;->isFdLeak(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isMemoryLeak()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/b;->isMemoryLeak(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isThreadLeak()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/entity/b;->isThreadLeak(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    invoke-static {v0, p1, p2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method public setActivityTrace(Lcom/bytedance/crash/runtime/assembly/a;)Lcom/bytedance/crash/entity/b;
    .locals 2

    const-string v0, "activity_trace"

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/assembly/a;->getActivityTrace()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "activity_track"

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/assembly/a;->getActivityLife()Lorg/json/JSONArray;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/bytedance/crash/entity/b;->a(Ljava/lang/String;Lorg/json/JSONArray;)Lcom/bytedance/crash/entity/b;

    return-object p0
.end method

.method public setAppStartTime(J)Lcom/bytedance/crash/entity/b;
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/bytedance/crash/entity/b;->setAppStartTime(JJ)Lcom/bytedance/crash/entity/b;

    move-result-object p1

    return-object p1
.end method

.method public setAppStartTime(JJ)Lcom/bytedance/crash/entity/b;
    .locals 3

    :try_start_0
    const-string v0, "app_start_time"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-eqz v2, :cond_0

    const-string v0, "app_start_up_time"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p0, v0, p3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    new-instance p3, Ljava/text/SimpleDateFormat;

    const-string/jumbo p4, "yyyy_MM_dd_HH_mm_ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-direct {p3, p4, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p4, Ljava/util/Date;

    invoke-direct {p4, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p3, p4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "app_start_time_readable"

    invoke-virtual {p0, p2, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object p0
.end method

.method public setFilters(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/crash/entity/b;"
        }
    .end annotation

    if-eqz p1, :cond_1

    const-string v0, "filters"

    invoke-direct {p0, v0}, Lcom/bytedance/crash/entity/b;->a(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :try_start_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v4, v3}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v3, v2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    :cond_0
    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    return-object p0
.end method

.method public setHeader(Lcom/bytedance/crash/entity/Header;)Lcom/bytedance/crash/entity/b;
    .locals 2

    const-string v0, "header"

    invoke-virtual {p1}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/bytedance/crash/entity/b;->i:Lcom/bytedance/crash/entity/Header;

    return-object p0
.end method

.method public setHeader(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;
    .locals 1

    const-string v0, "header"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public setMiniAppInfo(ILjava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    const-string v1, "miniapp_id"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    const-string v0, "miniapp_version"

    invoke-static {p1, v0, p2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p0
.end method

.method public setPatchInfo(Ljava/util/List;)Lcom/bytedance/crash/entity/b;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/crash/entity/b;"
        }
    .end annotation

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const-string v1, "patch_info"

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0

    :cond_2
    :goto_1
    invoke-virtual {p0, v1, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p0
.end method

.method public setPluginInfo(Lcom/bytedance/crash/ICommonParams;)Lcom/bytedance/crash/entity/b;
    .locals 5

    invoke-static {}, Lcom/bytedance/crash/mira/c;->miraInited()Z

    move-result v0

    iget-object v1, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    const-string v2, "mira_init"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/mira/c;->getPluginInfo()Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_2

    :try_start_0
    invoke-interface {p1}, Lcom/bytedance/crash/ICommonParams;->getPluginInfo()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_2

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "package_name"

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string/jumbo v3, "version_code"

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    :goto_1
    :try_start_2
    iget-object v1, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Code err:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    :catchall_2
    :cond_2
    :goto_2
    iget-object p1, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    const-string v1, "plugin_info"

    invoke-static {p1, v1, v0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p0
.end method

.method public setSdkInfo(Ljava/util/Map;)Lcom/bytedance/crash/entity/b;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/bytedance/crash/entity/b;"
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v3, v2}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    const-string v1, "sdk_info"

    invoke-static {p1, v1, v0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    return-object p0
.end method

.method public setSessionId(Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "session_id"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public setStorageInfo(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/entity/b;->h:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/bytedance/crash/entity/b;->setStorageInfo(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-object p0
.end method
