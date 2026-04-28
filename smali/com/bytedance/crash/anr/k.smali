.class public Lcom/bytedance/crash/anr/k;
.super Ljava/lang/Object;
.source "AnrManagerNew.java"


# static fields
.field private static volatile A:Z = false

.field private static volatile B:Z = false

.field private static C:Ljava/lang/Runnable; = null

.field private static D:Ljava/lang/Object; = null

.field public static final FILTER_ANR_STEP:Ljava/lang/String; = "anr_step"

.field public static final FILTER_ANR_STEP_COMPLETE:Ljava/lang/String; = "complete"

.field public static final FILTER_ANR_STEP_ONLY_MAIN_STACK:Ljava/lang/String; = "stack"

.field public static final FILTER_ANR_STEP_ONLY_TRACE:Ljava/lang/String; = "trace"

.field public static final FILTER_ANR_STEP_ORIGIN_ALL:Ljava/lang/String; = "origin_all"

.field public static final FILTER_ANR_STEP_ORIGIN_NO_TRACE:Ljava/lang/String; = "origin_no_trace"

.field public static final IS_CURRENT_PROCESS:Ljava/lang/String; = "is_current_process"

.field public static final LOOPER_MESSAGE_TXT:Ljava/lang/String; = "looper_message.txt"

.field public static final MAIN_STACK_TXT:Ljava/lang/String; = "main_stack.txt"

.field public static final ORIGIN_JSON_FILE:Ljava/lang/String; = "origin_json.txt"

.field public static final TRACE_TXT:Ljava/lang/String; = "trace.txt"

.field private static final a:Ljava/lang/String; = "trace_"

.field private static final b:Ljava/lang/String; = "anr_info_"

.field private static c:Z = false

.field private static final d:Ljava/lang/String; = "result_body.json"

.field private static final e:J = 0x1d4c0L

.field private static f:Ljava/io/File; = null

.field private static g:Ljava/io/File; = null

.field private static h:Landroid/os/FileObserver; = null

.field private static i:Z = false

.field private static j:J = 0x0L

.field private static k:J = 0x0L

.field private static l:Ljava/io/File; = null

.field private static volatile m:Z = false

.field private static n:Ljava/io/File; = null

.field private static o:I = 0x0

.field private static final p:I = 0x2

.field private static q:Lcom/bytedance/crash/entity/b; = null

.field private static r:J = 0x0L

.field private static s:Ljava/lang/Runnable; = null

.field public static final t:Ljava/lang/String; = "silent anr no anr info"

.field private static final u:Ljava/lang/String; = "from"

.field private static final v:Ljava/lang/String; = "thread"

.field private static w:Ljava/util/concurrent/LinkedBlockingQueue; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile x:Z = false

.field private static final y:Ljava/lang/String; = "NPTH-ANR"

.field private static final z:J = 0xf0L


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/bytedance/crash/anr/k;->w:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->x:Z

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->A:Z

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->B:Z

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->i:Z

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/bytedance/crash/anr/k;->j:J

    sput-wide v1, Lcom/bytedance/crash/anr/k;->k:J

    const/4 v3, 0x0

    sput-object v3, Lcom/bytedance/crash/anr/k;->l:Ljava/io/File;

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->m:Z

    sput-object v3, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    sput-wide v1, Lcom/bytedance/crash/anr/k;->r:J

    new-instance v0, Lcom/bytedance/crash/anr/k$4;

    invoke-direct {v0}, Lcom/bytedance/crash/anr/k$4;-><init>()V

    sput-object v0, Lcom/bytedance/crash/anr/k;->s:Ljava/lang/Runnable;

    new-instance v0, Lcom/bytedance/crash/anr/k$5;

    invoke-direct {v0}, Lcom/bytedance/crash/anr/k$5;-><init>()V

    sput-object v0, Lcom/bytedance/crash/anr/k;->C:Ljava/lang/Runnable;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/crash/anr/k;->D:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/bytedance/crash/anr/k;->a(Lorg/json/JSONObject;Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 5

    const-string v0, "at InvalidStack.NoStackAvailable(Invalid.java:1).\n"

    const-string v1, "mainStackFromTrace"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p0, :cond_1

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "thread_number"

    invoke-virtual {p0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_1
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move-object v0, p1

    :goto_2
    invoke-static {p0, v1, v0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    :goto_3
    const/4 p1, 0x1

    goto :goto_4

    :cond_3
    const/4 p1, 0x0

    :goto_4
    :try_start_1
    const-string v0, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "package"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "is_remote_process"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "is_new_stack"

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-nez p2, :cond_4

    const-string p2, "not_current"

    invoke-virtual {p0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4
    const-string p2, "invalid"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-object p0
.end method

.method public static declared-synchronized a()V
    .locals 4

    const-class v0, Lcom/bytedance/crash/anr/k;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/crash/anr/k;->x:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/bytedance/crash/anr/k;->x:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/bytedance/crash/anr/k$1;

    invoke-direct {v2}, Lcom/bytedance/crash/anr/k$1;-><init>()V

    const-string v3, "NPTH-ANR"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static a(I)V
    .locals 4

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    array-length v1, v0

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_3

    aget-object v2, v0, v1

    const/4 v3, 0x5

    if-lt v1, v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->a(Ljava/lang/String;)V

    :cond_2
    invoke-static {v2, p0}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->c:Z

    :cond_4
    :goto_1
    return-void
.end method

.method private static a(ILjava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V
    .locals 14

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/c;->b(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/bytedance/crash/CrashCallbackEx;

    sget-object v5, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v3, p0

    move-object v4, p1

    move-wide/from16 v6, p2

    move-wide/from16 v8, p4

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    invoke-virtual/range {v2 .. v13}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static a(ILorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V
    .locals 25

    move/from16 v13, p0

    move-object/from16 v0, p1

    const-string v14, "NPTH_CATCH"

    sget-boolean v1, Lcom/bytedance/crash/anr/k;->c:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    if-ne v13, v1, :cond_0

    const-string v0, "notifyAnrEx: mUploadOnStart == true  && notifyMode == 1 , return"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_0
    :try_start_0
    const-string v1, "crash_time"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v15

    const-string v1, "app_start_time"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v17

    const-string v1, "process_name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v1, "crash_uuid"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p3, :cond_1

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    move-object/from16 v22, v0

    move-object/from16 v23, v22

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/c;->a(Lcom/bytedance/crash/CrashType;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_1
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/bytedance/crash/CrashCallbackEx;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyAnrEx: begin, notifyMode = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    sget-object v4, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    move/from16 v2, p0

    move-object/from16 v3, v21

    move-wide/from16 v5, v17

    move-wide v7, v15

    move-object/from16 v9, v19

    move-object/from16 v10, v20

    move-object/from16 v11, v22

    move-object/from16 v12, v23

    invoke-virtual/range {v1 .. v12}, Lcom/bytedance/crash/CrashCallbackEx;->a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyAnrEx: end notifyMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_2
    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    invoke-virtual {v1, v14, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEngMode()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyAnrEx: sleep time = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/ConfigManager;->getDelayTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->getDelayTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    const-string v0, "notifyAnrEx: sleep end"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    invoke-virtual {v1, v14, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private static a(J)V
    .locals 3

    sget-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    if-nez v0, :cond_3

    const-class v0, Lcom/bytedance/crash/anr/k;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/bytedance/crash/anr/k;->m:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/crash/anr/k;->m:Z

    goto :goto_1

    :catchall_0
    :cond_0
    :goto_0
    sget-boolean v1, Lcom/bytedance/crash/anr/k;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_1

    :try_start_1
    const-class v1, Lcom/bytedance/crash/anr/k;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_1
    :try_start_2
    sget-object v1, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    :goto_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    invoke-static {v2, v0, v1, p0, p1}, Lcom/bytedance/crash/anr/k;->a(ZJJ)V

    const-class p0, Lcom/bytedance/crash/anr/k;

    monitor-enter p0

    :try_start_3
    sput-boolean v2, Lcom/bytedance/crash/anr/k;->m:Z

    monitor-exit p0

    goto :goto_2

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    :catchall_2
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0

    :cond_3
    :goto_2
    return-void
.end method

.method private static a(Ljava/io/File;I)V
    .locals 45

    move-object/from16 v15, p0

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_19

    array-length v0, v14

    if-nez v0, :cond_0

    goto/16 :goto_1f

    :cond_0
    invoke-static {v14}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    array-length v0, v14

    const/4 v13, 0x1

    sub-int/2addr v0, v13

    :goto_0
    const-wide/16 v16, -0x1

    const/16 v18, 0x0

    const/4 v12, 0x0

    if-ltz v0, :cond_4

    aget-object v1, v14, v0

    const-string v2, "anr_info_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/io/File;

    aget-object v0, v14, v0

    invoke-direct {v1, v15, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    if-lt v2, v13, :cond_2

    :try_start_0
    aget-object v2, v0, v18

    invoke-static {v2}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    array-length v4, v0

    const/4 v5, 0x2

    if-lt v4, v5, :cond_1

    const-string v4, "current"

    aget-object v0, v0, v13

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    :goto_1
    move/from16 v22, v0

    move-object/from16 v19, v1

    move-wide/from16 v20, v2

    goto :goto_4

    :catchall_0
    move-wide/from16 v2, v16

    :catchall_1
    move-object/from16 v19, v1

    move-wide/from16 v20, v2

    goto :goto_3

    :cond_2
    move-object/from16 v19, v1

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_4
    move-object/from16 v19, v12

    :goto_2
    move-wide/from16 v20, v16

    :goto_3
    const/16 v22, 0x1

    :goto_4
    :try_start_2
    new-instance v0, Ljava/io/File;

    const-string v1, "app_start_time"

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-wide/from16 v23, v0

    goto :goto_5

    :catchall_2
    move-wide/from16 v23, v16

    :goto_5
    :try_start_3
    new-instance v0, Ljava/io/File;

    const-string v1, "cmd"

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_6

    :catch_0
    const-string v0, "unknown_err"

    :goto_6
    move-object/from16 v25, v0

    new-instance v0, Ljava/io/File;

    const-string v1, "hasJavaCrash"

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_6

    new-instance v0, Ljava/io/File;

    const-string v1, "hasNativeCrash"

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    const/16 v26, 0x0

    goto :goto_8

    :cond_6
    :goto_7
    const/16 v26, 0x1

    :goto_8
    array-length v0, v14

    sub-int/2addr v0, v13

    move/from16 v27, v0

    const/4 v0, 0x0

    :goto_9
    const-string v11, "data"

    const-string v9, "trace_"

    const-string v10, "NPTH_CATCH"

    const-string v8, "logcat"

    if-ltz v27, :cond_12

    aget-object v1, v14, v27

    invoke-virtual {v1, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    :try_start_4
    aget-object v0, v14, v27

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-wide/from16 v28, v0

    goto :goto_a

    :catchall_3
    nop

    move-wide/from16 v28, v16

    :goto_a
    new-instance v7, Ljava/io/File;

    aget-object v0, v14, v27

    invoke-direct {v7, v15, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v6, Ljava/io/File;

    const-string v0, "main_stack.txt"

    invoke-direct {v6, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "trace.txt"

    invoke-direct {v0, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    const-string v1, "looper_message.txt"

    invoke-direct {v4, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v2, v14, v27

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/result_body.json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_7

    move-object/from16 v1, p0

    move-object v2, v7

    move-object/from16 v30, v4

    move-wide/from16 v4, v28

    move-object/from16 v31, v6

    move-object/from16 v6, v25

    move-object v15, v7

    move/from16 v7, p1

    invoke-static/range {v1 .. v7}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/io/File;JLjava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_8

    move-object/from16 v39, v14

    const/16 v33, 0x1

    goto/16 :goto_14

    :cond_7
    move-object/from16 v30, v4

    move-object/from16 v31, v6

    move-object v15, v7

    :cond_8
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_9

    :try_start_5
    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_b

    :catchall_4
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    goto :goto_b

    :cond_9
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_b
    move-object/from16 v32, v0

    new-instance v0, Ljava/io/File;

    const-string v1, "origin_json.txt"

    invoke-direct {v0, v15, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v7, "anr_step"

    if-eqz v1, :cond_c

    :try_start_6
    new-instance v5, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "filters"

    invoke-static/range {v32 .. v32}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "origin_no_trace"

    goto :goto_c

    :cond_a
    const-string v1, "origin_all"

    :goto_c
    invoke-static {v5, v0, v7, v1}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz v19, :cond_b

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static/range {v19 .. v19}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_d

    :cond_b
    move-object v0, v12

    :goto_d
    move-object/from16 v1, p0

    move-object v2, v15

    move-object/from16 v3, v25

    move/from16 v4, v26

    move-object/from16 v33, v5

    move-wide/from16 v5, v28

    move-object/from16 v34, v7

    move-object/from16 v35, v8

    move-wide/from16 v7, v23

    move-object/from16 v36, v9

    move-object/from16 v37, v10

    move-wide/from16 v9, v20

    move-object/from16 v38, v11

    move-object/from16 v11, v33

    move-object v12, v0

    const/16 v33, 0x1

    move-object/from16 v13, v32

    move-object/from16 v39, v14

    move/from16 v14, v22

    move-object/from16 v40, v15

    move/from16 v15, p1

    :try_start_7
    invoke-static/range {v1 .. v15}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZJJJLorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;ZI)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto/16 :goto_14

    :catchall_5
    move-exception v0

    goto :goto_e

    :catch_1
    move-exception v0

    move-object/from16 v15, v37

    goto :goto_f

    :catchall_6
    move-exception v0

    move-object/from16 v34, v7

    move-object/from16 v35, v8

    move-object/from16 v36, v9

    move-object/from16 v37, v10

    move-object/from16 v38, v11

    move-object/from16 v39, v14

    move-object/from16 v40, v15

    const/16 v33, 0x1

    :goto_e
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    move-object/from16 v15, v37

    invoke-virtual {v1, v15, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10

    :catch_2
    move-exception v0

    move-object/from16 v34, v7

    move-object/from16 v35, v8

    move-object/from16 v36, v9

    move-object/from16 v38, v11

    move-object/from16 v39, v14

    move-object/from16 v40, v15

    const/16 v33, 0x1

    move-object v15, v10

    :goto_f
    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    goto :goto_10

    :cond_c
    move-object/from16 v34, v7

    move-object/from16 v35, v8

    move-object/from16 v36, v9

    move-object/from16 v38, v11

    move-object/from16 v39, v14

    move-object/from16 v40, v15

    const/16 v33, 0x1

    move-object v15, v10

    :goto_10
    :try_start_8
    invoke-static {}, Lcom/bytedance/crash/anr/k;->f()Lcom/bytedance/crash/entity/b;

    move-result-object v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_a
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    :try_start_9
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    move-object/from16 v2, v25

    move-wide/from16 v4, v23

    move-wide/from16 v6, v28

    invoke-static/range {v2 .. v7}, Lcom/bytedance/crash/entity/Header;->createBodyNextStart(Ljava/lang/String;Landroid/content/Context;JJ)Lcom/bytedance/crash/entity/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/entity/b;->setHeader(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static/range {v31 .. v31}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-static {v14, v1}, Lcom/bytedance/crash/anr/k;->a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_b

    move-object/from16 v13, v38

    :try_start_a
    invoke-virtual {v0, v13, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual/range {v30 .. v30}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_8
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    if-eqz v1, :cond_d

    :try_start_b
    new-instance v1, Lorg/json/JSONObject;

    invoke-static/range {v30 .. v30}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catch_3
    :catchall_7
    :cond_d
    :try_start_c
    invoke-static/range {v32 .. v32}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    if-eqz v1, :cond_e

    :try_start_d
    const-string v1, "stack"
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_11

    :catch_4
    nop

    move-object/from16 v42, v13

    move-object/from16 v41, v35

    goto/16 :goto_18

    :cond_e
    :try_start_e
    const-string v1, "trace"

    :goto_11
    move-object/from16 v2, v34

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_8
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    move-object/from16 v12, v35

    :try_start_f
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v1
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_7
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    if-eqz v1, :cond_f

    :try_start_10
    invoke-static/range {v40 .. v40}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v12, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_5
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    goto :goto_12

    :catch_5
    nop

    move-object/from16 v41, v12

    move-object/from16 v42, v13

    goto/16 :goto_18

    :cond_f
    :goto_12
    :try_start_11
    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v11
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_7
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    if-eqz v19, :cond_10

    :try_start_12
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static/range {v19 .. v19}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_5
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    goto :goto_13

    :cond_10
    move-object v0, v14

    :goto_13
    move-object/from16 v1, p0

    move-object/from16 v2, v40

    move-object/from16 v3, v25

    move/from16 v4, v26

    move-wide/from16 v5, v28

    move-wide/from16 v7, v23

    move-wide/from16 v9, v20

    move-object/from16 v41, v12

    move-object v12, v0

    move-object/from16 v42, v13

    move-object/from16 v13, v32

    move/from16 v14, v22

    move-object/from16 v43, v15

    move/from16 v15, p1

    :try_start_13
    invoke-static/range {v1 .. v15}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZJJJLorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;ZI)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_6
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    :goto_14
    const/4 v0, 0x1

    goto :goto_19

    :catchall_8
    move-exception v0

    goto :goto_15

    :catch_6
    nop

    move-object/from16 v15, v43

    goto :goto_18

    :catchall_9
    move-exception v0

    move-object/from16 v41, v12

    move-object/from16 v42, v13

    move-object/from16 v43, v15

    goto :goto_15

    :catch_7
    move-object/from16 v41, v12

    move-object/from16 v42, v13

    move-object/from16 v43, v15

    goto :goto_17

    :catchall_a
    move-exception v0

    move-object/from16 v42, v13

    move-object/from16 v43, v15

    move-object/from16 v41, v35

    goto :goto_15

    :catch_8
    move-object/from16 v42, v13

    move-object/from16 v43, v15

    move-object/from16 v41, v35

    goto :goto_17

    :catch_9
    move-object/from16 v43, v15

    goto :goto_16

    :catchall_b
    move-exception v0

    move-object/from16 v43, v15

    move-object/from16 v41, v35

    move-object/from16 v42, v38

    :goto_15
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    move-object/from16 v15, v43

    invoke-virtual {v1, v15, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_18

    :catch_a
    :goto_16
    move-object/from16 v41, v35

    move-object/from16 v42, v38

    :goto_17
    nop

    :goto_18
    const/4 v13, 0x1

    goto :goto_1a

    :cond_11
    move-object/from16 v39, v14

    const/16 v33, 0x1

    :goto_19
    add-int/lit8 v27, v27, -0x1

    move-object/from16 v14, v39

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object/from16 v15, p0

    goto/16 :goto_9

    :cond_12
    move-object/from16 v41, v8

    move-object/from16 v36, v9

    move-object v15, v10

    move-object/from16 v42, v11

    const/16 v33, 0x1

    move v13, v0

    :goto_1a
    if-nez v13, :cond_15

    :try_start_14
    invoke-static {}, Lcom/bytedance/crash/anr/k;->f()Lcom/bytedance/crash/entity/b;

    move-result-object v6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    move-object/from16 v0, v25

    move-wide/from16 v2, v23

    move-wide/from16 v4, v20

    invoke-static/range {v0 .. v5}, Lcom/bytedance/crash/entity/Header;->createBodyNextStart(Ljava/lang/String;Landroid/content/Context;JJ)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/bytedance/crash/entity/b;->setHeader(Lorg/json/JSONObject;)Lcom/bytedance/crash/entity/b;

    invoke-virtual {v6}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getDataJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const-string v0, "at InvalidStack.NoStackAvailable(Invalid.java:1).\n"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/bytedance/crash/anr/k;->a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, v42

    invoke-virtual {v6, v2, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v6}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v2, v41

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v6, v2, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_13
    const/4 v2, 0x0

    invoke-virtual {v6}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v19, :cond_14

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static/range {v19 .. v19}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    goto :goto_1b

    :cond_14
    move-object v12, v1

    :goto_1b
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_b
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    move-object/from16 v1, p0

    move-object/from16 v3, v25

    move/from16 v4, v26

    move-wide/from16 v5, v20

    move-wide/from16 v7, v23

    move-wide/from16 v9, v20

    move/from16 v14, v22

    move-object/from16 v44, v15

    move/from16 v15, p1

    :try_start_15
    invoke-static/range {v1 .. v15}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZJJJLorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;ZI)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_b
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    goto :goto_1d

    :catchall_c
    move-exception v0

    goto :goto_1c

    :catchall_d
    move-exception v0

    move-object/from16 v44, v15

    :goto_1c
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    move-object/from16 v2, v44

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catch_b
    :cond_15
    :goto_1d
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v13, 0x1

    :goto_1e
    if-ge v2, v1, :cond_17

    aget-object v3, v0, v2

    move-object/from16 v4, v36

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 v13, 0x0

    :cond_16
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v36, v4

    goto :goto_1e

    :cond_17
    if-eqz v13, :cond_18

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_18
    return-void

    :cond_19
    :goto_1f
    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method public static a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;JZ)V
    .locals 17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/bytedance/crash/anr/k;->k:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    sub-long v2, v0, v2

    const-wide/32 v4, 0x1d4c0

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    :cond_0
    sput-object p1, Lcom/bytedance/crash/anr/k;->l:Ljava/io/File;

    sput-wide v0, Lcom/bytedance/crash/anr/k;->k:J

    invoke-static/range {p3 .. p4}, Lcom/bytedance/crash/anr/k;->a(J)V

    sget-object v0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->a(Ljava/lang/String;)V

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    sget-object v2, Lcom/bytedance/crash/anr/k;->s:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/runtime/s;->removeCallbacks(Ljava/lang/Runnable;)V

    :try_start_0
    sget-object v0, Lcom/bytedance/crash/anr/k;->g:Ljava/io/File;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v0

    :catch_0
    :catchall_0
    :cond_2
    move-object v14, v1

    :try_start_1
    invoke-static/range {p2 .. p2}, Lcom/bytedance/crash/anr/k;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {v0, v1}, Lcom/bytedance/crash/runtime/f;->onCrash(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    sget-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "filters"

    const-string v2, "anr_step"

    const-string v3, "complete"

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v3, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result v5

    sget-wide v6, Lcom/bytedance/crash/anr/k;->r:J

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v8

    sget-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v12

    const/16 v16, 0x0

    move-object/from16 v2, p0

    move-wide/from16 v10, p3

    move-object/from16 v13, p2

    move/from16 v15, p5

    invoke-static/range {v2 .. v16}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZJJJLorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;ZI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private static a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZJJJLorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;ZI)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p8

    move-object/from16 v8, p10

    move-object/from16 v0, p12

    move/from16 v9, p14

    const-string v10, "filters"

    const-string v11, "has_signal"

    const-string v12, ""

    if-nez v2, :cond_0

    move-object v13, v1

    goto :goto_0

    :cond_0
    move-object v13, v2

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const-string v2, "pack_upload_anr"

    const-string v9, "0"

    invoke-static {v2, v9}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/bytedance/crash/entity/b;

    invoke-direct {v2, v8}, Lcom/bytedance/crash/entity/b;-><init>(Lorg/json/JSONObject;)V

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    move-object/from16 v16, v13

    const-string v13, "crash_time"

    invoke-virtual {v2, v13, v9}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-wide/16 v17, -0x1

    cmp-long v9, p6, v17

    if-eqz v9, :cond_1

    const-string v9, "app_start_time"

    invoke-static/range {p6 .. p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v9, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    const-string v0, "anr_time"

    invoke-static/range {p8 .. p9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v2, v0, v9}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static/range {p13 .. p13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v9, "is_current_process"

    invoke-virtual {v2, v9, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "process_name"

    invoke-virtual {v2, v0, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v0

    move-object/from16 p6, v9

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v9}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v13, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v0

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v9}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const-string v9, "anr_info_time"

    invoke-virtual {v2, v9, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v0

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v9}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const-string v9, "anr_upload_time"

    invoke-virtual {v2, v9, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :try_start_0
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    move-object v0, v12

    :goto_1
    const/4 v9, 0x0

    const/4 v13, 0x1

    if-ne v0, v12, :cond_4

    cmp-long v0, v4, v6

    if-lez v0, :cond_2

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v11, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_2

    :cond_2
    cmp-long v0, v4, v6

    if-gez v0, :cond_3

    invoke-static {v13}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v11, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_2

    :cond_3
    const-string v0, "unknow"

    invoke-virtual {v2, v11, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_4
    :goto_2
    new-instance v0, Ljava/io/File;

    const-string v6, "silent_anr"

    invoke-direct {v0, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "no_dump_anr_info"

    const-string v6, "true"

    invoke-virtual {v2, v0, v6}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_5
    if-eqz v1, :cond_6

    new-instance v0, Ljava/io/File;

    const-string v6, "thread"

    invoke-direct {v0, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v6, "from"

    invoke-virtual {v2, v6, v0}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_6
    new-instance v6, Lcom/bytedance/crash/anr/i;

    invoke-direct {v6}, Lcom/bytedance/crash/anr/i;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v3, v0}, Lcom/bytedance/crash/anr/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {p10 .. p10}, Lcom/bytedance/crash/anr/k;->checkOldStackValid(Lorg/json/JSONObject;)Z

    move-result v0

    xor-int/2addr v0, v13

    move-object/from16 v7, p12

    if-eqz v7, :cond_8

    invoke-static/range {p12 .. p12}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v11

    if-nez v11, :cond_8

    invoke-static {v7, v6, v13}, Lcom/bytedance/crash/anr/c;->parseTraceInfo(Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Landroid/util/Pair;

    move-result-object v7

    iget-object v11, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Lorg/json/JSONObject;

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Lorg/json/JSONObject;

    invoke-static {v2, v11}, Lcom/bytedance/crash/anr/k;->replaceMainStack(Lcom/bytedance/crash/entity/b;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    if-eqz v0, :cond_7

    if-eq v11, v12, :cond_7

    const/4 v0, 0x0

    :cond_7
    if-eqz v7, :cond_9

    const-string v11, "all_thread_stacks"

    invoke-static {v8, v11, v7}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    :cond_8
    const-string v7, "anr_replace_mainstack"

    const-string v11, "OnlyJavaStack"

    invoke-virtual {v2, v7, v11}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_9
    :goto_3
    move v7, v0

    invoke-static {v2}, Lcom/bytedance/crash/anr/k;->parseLogcat(Lcom/bytedance/crash/entity/b;)V

    invoke-static/range {p11 .. p11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v11, "silent anr no anr info"

    if-eqz v0, :cond_a

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v12, "enable_slient_anr"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v2}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    move-object v12, v11

    goto :goto_4

    :cond_a
    move-object/from16 v12, p11

    :goto_4
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "invalid"

    goto :goto_5

    :cond_b
    move-object v0, v12

    :goto_5
    const-string v14, "anr_info"

    invoke-static {v8, v14, v0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    :try_start_1
    invoke-static {v12, v6}, Lcom/bytedance/crash/anr/c;->doParseAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/anr/i;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object v11, v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v14, "NPTH_CATCH"

    invoke-virtual {v0, v14, v11}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_c
    const-string v0, "silent anr"

    invoke-virtual {v6, v0}, Lcom/bytedance/crash/anr/i;->onFindReason(Ljava/lang/String;)V

    :goto_6
    sget-wide v14, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    const-wide/16 v17, 0x0

    cmp-long v0, v14, v17

    if-lez v0, :cond_d

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v0

    new-instance v11, Ljava/util/Date;

    sget-wide v14, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    invoke-direct {v11, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v11}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const-string v11, "anr_time_from_info"

    invoke-virtual {v2, v11, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    sget-wide v14, Lcom/bytedance/crash/anr/k;->j:J

    sget-wide v17, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    cmp-long v0, v14, v17

    if-lez v0, :cond_d

    sget-wide v14, Lcom/bytedance/crash/anr/k;->j:J

    sget-wide v17, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    sub-long v14, v14, v17

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v11, "anr_to_sig_cost"

    invoke-virtual {v2, v11, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :cond_d
    invoke-static {v2, v4, v5}, Lcom/bytedance/crash/anr/k;->checkCMsgValid(Lcom/bytedance/crash/entity/b;J)V

    invoke-static {v2}, Lcom/bytedance/crash/anr/k;->setAppMemFeature(Lcom/bytedance/crash/entity/b;)V

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v11, "header"

    if-nez v0, :cond_f

    if-nez p3, :cond_f

    if-eqz v7, :cond_e

    goto :goto_7

    :cond_e
    const/4 v0, 0x0

    goto :goto_8

    :cond_f
    :goto_7
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "aid"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v10, v7, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/16 v12, 0x7da

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v0, v7, v12}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v0, 0x1

    :goto_8
    invoke-static/range {p13 .. p13}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v12, p6

    invoke-virtual {v2, v12, v7}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v7, "crash_after_crash"

    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v7, v12}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-virtual {v6}, Lcom/bytedance/crash/anr/i;->endAll()V

    const-string v7, "top_cpu_process_name"

    invoke-virtual {v6}, Lcom/bytedance/crash/anr/i;->getTopProcessName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v7, v12}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v7, "anr_atribute"

    invoke-virtual {v6}, Lcom/bytedance/crash/anr/i;->b()Lorg/json/JSONObject;

    move-result-object v12

    invoke-static {v8, v7, v12}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/bytedance/crash/anr/i;->a(Lorg/json/JSONObject;)V

    invoke-virtual {v6, v8}, Lcom/bytedance/crash/anr/i;->d(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v14

    sub-long v14, v4, v14

    const-wide/16 v17, 0x3e8

    div-long v14, v14, v17

    const-string v7, "use_time"

    invoke-virtual {v2, v7, v14, v15}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v7, "dstate_count"

    sget-wide v14, Lcom/bytedance/crash/anr/c;->mTmpDstateCount:J

    invoke-virtual {v2, v7, v14, v15}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v7, "thread_all_count"

    sget-wide v14, Lcom/bytedance/crash/anr/c;->mTmpThreadCount:J

    invoke-virtual {v2, v7, v14, v15}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v7, "history_message"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_10

    invoke-static {v7}, Lcom/bytedance/crash/anr/c;->getHistoryMsgCostAvg(Lorg/json/JSONArray;)[J

    move-result-object v7

    const-string v10, "history_message_cpu_avg"

    aget-wide v14, v7, v9

    invoke-virtual {v2, v10, v14, v15}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v10, "history_message_wall_avg"

    aget-wide v14, v7, v13

    invoke-virtual {v2, v10, v14, v15}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    :cond_10
    const-string v7, "features_num"

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    const-string v12, "features_str"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v14

    if-nez v10, :cond_11

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v7, v10}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_11
    if-nez v14, :cond_12

    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v12, v14}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_12
    invoke-virtual {v6, v10}, Lcom/bytedance/crash/anr/i;->c(Lorg/json/JSONObject;)V

    invoke-virtual {v6, v14}, Lcom/bytedance/crash/anr/i;->b(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v6

    invoke-virtual {v6}, Lcom/bytedance/crash/alog/a;->flushData()V

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v6

    invoke-virtual {v6, v4, v5, v3}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object v6

    const-string v7, "alogFiles"

    invoke-virtual {v2, v7, v6}, Lcom/bytedance/crash/entity/b;->addCustomLong(Ljava/lang/String;Ljava/util/List;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/bytedance/crash/AppDataCenter;->a(Lorg/json/JSONObject;)V

    new-instance v2, Ljava/io/File;

    const-string v7, "result_body.json"

    move-object/from16 v10, v16

    invoke-direct {v2, v10, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v8, v9}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V

    sget-object v2, Lcom/bytedance/crash/anr/k;->l:Ljava/io/File;

    const/4 v7, 0x0

    if-eqz v2, :cond_13

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    sput-object v7, Lcom/bytedance/crash/anr/k;->l:Ljava/io/File;

    sput-object v7, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    sput-object v7, Lcom/bytedance/crash/anr/k;->g:Ljava/io/File;

    :cond_13
    move/from16 v2, p14

    if-nez v2, :cond_14

    return-void

    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    invoke-static {v2, v8, v10, v1}, Lcom/bytedance/crash/anr/k;->a(ILorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    sub-long v16, v16, v14

    const-string v2, "notify_anr_cost"

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    const-string v14, "custom"

    invoke-static {v8, v14, v2, v12}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v0, "packOriginJson: isStopUpload == true, return"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return-void

    :cond_15
    invoke-static {v8, v10}, Lcom/bytedance/crash/util/z;->checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V

    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/util/m;->d(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_16

    move-object/from16 v2, p1

    invoke-static {v13, v13, v2, v8}, Lcom/bytedance/crash/anr/k;->a(ZILjava/io/File;Lorg/json/JSONObject;)V

    return-void

    :cond_16
    move-object/from16 v2, p1

    if-eqz v2, :cond_17

    new-instance v7, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v7, v2, v13}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    :cond_17
    if-nez v2, :cond_18

    if-eqz v1, :cond_18

    new-instance v7, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v7, v1, v13}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    :cond_18
    new-instance v1, Lcom/bytedance/crash/upload/p;

    invoke-direct {v1, v9}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v1}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p10 .. p10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x4

    new-array v12, v12, [Lcom/bytedance/crash/util/m$b;

    aput-object v7, v12, v9

    new-instance v7, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object v14

    invoke-direct {v7, v14, v9}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v7, v12, v13

    const/4 v7, 0x2

    invoke-static/range {p4 .. p5}, Lcom/bytedance/crash/runtime/p;->processTrackFiles(J)Lcom/bytedance/crash/util/m$b;

    move-result-object v4

    aput-object v4, v12, v7

    const-string v4, "alive_pids"

    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/nativecrash/i;->getPidsFiles(Lorg/json/JSONArray;)Lcom/bytedance/crash/util/m$b;

    move-result-object v4

    const/4 v5, 0x3

    aput-object v4, v12, v5

    invoke-static {v1, v10, v11, v12}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object v1

    sget-object v4, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {v4, v8}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadOne(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/p;->a()Z

    move-result v5

    if-nez v5, :cond_19

    if-nez v0, :cond_19

    invoke-static {v6, v3}, Lcom/bytedance/crash/alog/a;->uploadAlog(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    :cond_19
    invoke-virtual {v1}, Lcom/bytedance/crash/upload/p;->a()Z

    move-result v0

    invoke-static {v0, v9, v2, v8}, Lcom/bytedance/crash/anr/k;->a(ZILjava/io/File;Lorg/json/JSONObject;)V

    :cond_1a
    if-eqz v4, :cond_1b

    const-string v0, "success"

    goto :goto_9

    :cond_1b
    const-string v0, "failed"

    :goto_9
    const-string v1, "upload_anr"

    invoke-static {v1, v0}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/crash/anr/k;->b(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method private static a(Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/c;->getANRCrashCallbackMap()Ljava/util/List;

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
    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x0

    invoke-interface {v1, v2, p0, v3}, Lcom/bytedance/crash/ICrashCallback;->onCrash(Lcom/bytedance/crash/CrashType;Ljava/lang/String;Ljava/lang/Thread;)V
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

.method private static a(ZILjava/io/File;Lorg/json/JSONObject;)V
    .locals 8

    if-eqz p2, :cond_0

    :try_start_0
    invoke-static {p2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_1
    if-eqz p0, :cond_3

    const-string p0, "crash_uuid"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p0, "start_uuid"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2
    move-object v1, p0

    const-string p0, "data"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string p0, "app_start_time"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    const-string p0, "crash_time"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string p0, "process_name"

    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v0, 0x1

    invoke-static/range {v0 .. v7}, Lcom/bytedance/crash/anr/k;->a(ILjava/lang/String;JJLjava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {p0, p1}, Lcom/bytedance/crash/upload/t;->a(Lcom/bytedance/crash/CrashType;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method private static a(ZJJ)V
    .locals 32

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    const-string v4, "filters"

    const-string v5, "crash_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sput-wide v6, Lcom/bytedance/crash/anr/k;->r:J

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "current_message"

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "history_message"

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    const/16 v12, 0x64

    invoke-static {v12, v10, v11}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object v10

    const-string v11, "pending_messages"

    invoke-static {v9, v11, v10}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v12

    invoke-virtual {v12}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v12

    invoke-static {v12}, Lcom/bytedance/crash/util/ae;->getStackInfo([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    new-instance v15, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v16

    move-object/from16 v17, v4

    invoke-static/range {v16 .. v16}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    move-wide/from16 v18, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v14, Lcom/bytedance/crash/constants/a;->KILL_HISTORY_DIR:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "/proc/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "/trace_"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v15, v4, v13}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v15, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    new-instance v4, Ljava/io/File;

    sget-object v15, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    move-wide/from16 v20, v13

    const-string v13, "looper_message.txt"

    invoke-direct {v4, v15, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v13, 0x0

    invoke-static {v4, v9, v13}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    new-instance v4, Ljava/io/File;

    sget-object v13, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    move-wide/from16 v22, v14

    const-string v14, "main_stack.txt"

    invoke-direct {v4, v13, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v13, 0x0

    :try_start_1
    invoke-static {v4, v12, v13}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_1
    :catchall_0
    nop

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    new-instance v4, Ljava/io/File;

    sget-object v15, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    move-wide/from16 v24, v13

    const-string v13, "trace.txt"

    invoke-direct {v4, v15, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v4, Lcom/bytedance/crash/anr/k;->g:Ljava/io/File;

    const-string v13, "anr_trace"

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->supportAnrDump()Z

    move-result v13

    if-eqz v13, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v13

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/bytedance/crash/util/NativeTools;->anrDump(Ljava/lang/String;)Z

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-string v15, "after_trace"

    move-wide/from16 v26, v10

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v15, v10}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v10, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-static {v10}, Lcom/bytedance/crash/util/i;->doAllNativeDumps(Ljava/io/File;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/anr/k;->f()Lcom/bytedance/crash/entity/b;

    move-result-object v15

    move-wide/from16 v28, v10

    invoke-virtual {v15}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v10

    invoke-static {v10, v9}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v15}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    const-string v8, "is_background"

    invoke-static {}, Lcom/bytedance/crash/anr/c;->backGroundAnr()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v15, v8, v9}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v8, "npth_trace_cost"

    sub-long v9, v13, v6

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v8, v9}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {v12}, Lcom/bytedance/crash/anr/f;->getMainThreadAnrTrace(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-static {v8, v10, v9}, Lcom/bytedance/crash/anr/k;->a(Lorg/json/JSONObject;Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v9, "all_thread_stacks"

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v11

    const-wide/16 v30, 0x1f4

    cmp-long v4, v11, v30

    if-gez v4, :cond_1

    invoke-static {v10}, Lcom/bytedance/crash/util/ae;->getAllStackTraces(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    :cond_1
    invoke-virtual {v15, v9, v10}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v15, v5, v4}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    if-eqz p0, :cond_2

    const-string v2, "anr_sig_time"

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v3

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v2, v3}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v2, "sig_to_begin_dump_cost"

    sub-long v0, v6, v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v2, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_1

    :cond_2
    const-string v0, "anr_info_time"

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v1

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v4}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "anrinfo_to_begin_dump_cost"

    sub-long v2, v6, v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v5, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_loop_msg_cost"

    sub-long v10, v26, v6

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_main_stack_cost"

    sub-long v1, v18, v26

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "make_trace_dir_cost"

    sub-long v1, v20, v18

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string/jumbo v0, "write_loop_msg_cost"

    sub-long v1, v22, v20

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string/jumbo v0, "write_main_stack_cost"

    sub-long v1, v24, v22

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_trace_cost"

    sub-long v1, v13, v24

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_native_files_cost"

    sub-long v10, v28, v13

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "data"

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1, v15}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    const-string v1, "logcat"

    sget-object v2, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-static {v2}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    sget-wide v1, Lcom/bytedance/crash/anr/k;->k:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-wide/16 v3, 0x0

    const-string v5, "last_anr_interval"

    cmp-long v8, v1, v3

    if-lez v8, :cond_3

    sub-long v1, v6, v1

    :try_start_3
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_2

    :cond_3
    const-string v1, "none"

    invoke-virtual {v0, v5, v1}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :goto_2
    const-string v1, "alive_pids"

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->getAlivePids()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "crash_uuid"

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x0

    invoke-static {v6, v7, v2, v3, v3}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v2, v17

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_4

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_4
    :try_start_4
    const-string v2, "crash_length"

    invoke-static {v6, v7}, Lcom/bytedance/crash/anr/c;->getCrashTimeRange(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "disable_looper_monitor"

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableLooperMonitor()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "memory_leak"

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->isMemoryLeak()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "fd_leak"

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->isFdLeak()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "threads_leak"

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->isThreadLeak()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "is_64_runtime"

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "crash_after_crash"

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "true"

    goto :goto_3

    :cond_5
    const-string v3, "false"

    :goto_3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "from_file"

    invoke-static {}, Lcom/bytedance/crash/anr/f;->isLastAnrFromFile()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "last_resume_activity"

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/assembly/a;->getLastResumeActivity()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "start_uuid"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "has_signal"

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :try_start_5
    sput-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    const-string v3, "origin_json.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4
    return-void
.end method

.method public static a(Ljava/io/File;)Z
    .locals 6

    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    const-string v5, "anr_info_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "trace_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    invoke-static {p0, v0}, Lcom/bytedance/crash/util/m;->copyDir(Ljava/io/File;Ljava/io/File;)V

    const/4 p0, 0x1

    return p0

    :cond_3
    return v1
.end method

.method private static a(Ljava/io/File;Ljava/io/File;Ljava/io/File;JLjava/lang/String;I)Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-static {p2}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {p6, v1, p1, p0}, Lcom/bytedance/crash/anr/k;->a(ILorg/json/JSONObject;Ljava/io/File;Ljava/io/File;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result p2

    const/4 p6, 0x1

    if-eqz p2, :cond_0

    const-string p0, "uploadPackedTraceResult: isStopUpload == true, return"

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V

    return p6

    :cond_0
    const-string p2, "custom"

    const-string v2, "notify_anr_cost"

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, p2, v2, v3}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1, p1}, Lcom/bytedance/crash/util/z;->checkUploadJson(Lorg/json/JSONObject;Ljava/io/File;)V

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object p2

    invoke-virtual {p2, p3, p4, p5}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->d(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {p6, p6, p1, v1}, Lcom/bytedance/crash/anr/k;->a(ZILjava/io/File;Lorg/json/JSONObject;)V

    return p6

    :cond_1
    new-instance p0, Lcom/bytedance/crash/upload/p;

    invoke-direct {p0, v0}, Lcom/bytedance/crash/upload/p;-><init>(I)V

    sget-object p0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {p0}, Lcom/bytedance/crash/CrashType;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "header"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/upload/g;->getCommonParamsUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Lcom/bytedance/crash/util/m$b;

    new-instance v5, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v5, p1, p6}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v5, v4, v0

    new-instance v5, Lcom/bytedance/crash/util/m$b;

    invoke-static {}, Lcom/bytedance/crash/upload/n;->getConfigDir()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Lcom/bytedance/crash/util/m$b;-><init>(Ljava/io/File;Z)V

    aput-object v5, v4, p6

    invoke-static {p3, p4}, Lcom/bytedance/crash/runtime/p;->processTrackFiles(J)Lcom/bytedance/crash/util/m$b;

    move-result-object p3

    const/4 p4, 0x2

    aput-object p3, v4, p4

    const-string p3, "alive_pids"

    invoke-virtual {v1, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/crash/nativecrash/i;->getPidsFiles(Lorg/json/JSONArray;)Lcom/bytedance/crash/util/m$b;

    move-result-object p3

    const/4 p4, 0x3

    aput-object p3, v4, p4

    invoke-static {p0, v2, v3, v4}, Lcom/bytedance/crash/upload/g;->uploadNativeCrashLog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lcom/bytedance/crash/util/m$b;)Lcom/bytedance/crash/upload/p;

    move-result-object p0

    sget-object p3, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {p3, v1}, Lcom/bytedance/crash/upload/CrashUploadHandler;->afterUploadOne(Lcom/bytedance/crash/CrashType;Lorg/json/JSONObject;)V

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/p;->isSuccess()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-virtual {p0}, Lcom/bytedance/crash/upload/p;->a()Z

    move-result p3

    if-nez p3, :cond_2

    invoke-static {p2, p5}, Lcom/bytedance/crash/alog/a;->uploadAlog(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/crash/upload/p;->a()Z

    move-result p0

    invoke-static {p0, v0, p1, v1}, Lcom/bytedance/crash/anr/k;->a(ZILjava/io/File;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    return p6

    :catch_0
    return v0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/anr/k;->A:Z

    return p0
.end method

.method static synthetic b(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/anr/k;->k:J

    return-wide p0
.end method

.method static synthetic b()Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/anr/k;->w:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object v0
.end method

.method private static b(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 16

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object p2, Lcom/bytedance/crash/anr/k;->l:Ljava/io/File;

    sget-object v0, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->a(Ljava/lang/String;)V

    :cond_0
    :try_start_0
    sget-object v0, Lcom/bytedance/crash/anr/k;->g:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catch_0
    :catchall_0
    :cond_1
    move-object v13, v2

    :try_start_1
    invoke-static/range {p1 .. p1}, Lcom/bytedance/crash/anr/k;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {v0, v2}, Lcom/bytedance/crash/runtime/f;->onCrash(Ljava/io/File;Lcom/bytedance/crash/CrashType;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    sget-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "filters"

    const-string v3, "anr_step"

    const-string v4, "complete"

    invoke-static {v0, v2, v3, v4}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v2, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result v4

    sget-wide v5, Lcom/bytedance/crash/anr/k;->r:J

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v11

    const/4 v14, 0x1

    const/4 v15, 0x0

    move-object/from16 v12, p1

    invoke-static/range {v1 .. v15}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZJJJLorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONArray;ZI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method static synthetic b(ZJJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/bytedance/crash/anr/k;->a(ZJJ)V

    return-void
.end method

.method static synthetic b(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/anr/k;->B:Z

    return p0
.end method

.method static synthetic c()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/anr/k;->C:Ljava/lang/Runnable;

    return-object v0
.end method

.method private static c(J)V
    .locals 32

    move-wide/from16 v0, p0

    const-string v2, "filters"

    const-string v3, "crash_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/bytedance/crash/anr/k;->r:J

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "current_message"

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "history_message"

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object v9

    invoke-static {v7, v8, v9}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const/16 v10, 0x64

    invoke-static {v10, v8, v9}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "pending_messages"

    invoke-static {v7, v9, v8}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v10

    invoke-virtual {v10}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v10

    invoke-static {v10}, Lcom/bytedance/crash/util/ae;->getStackInfo([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    new-instance v13, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Lcom/bytedance/crash/util/u;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v14, Ljava/io/File;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v13, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v13

    if-nez v13, :cond_0

    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v13, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v16, v2

    const-string v2, "trace_"

    invoke-direct {v15, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v14, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v13, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    new-instance v2, Ljava/io/File;

    sget-object v13, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    const-string v15, "main_stack.txt"

    invoke-direct {v2, v13, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v13, 0x0

    :try_start_1
    invoke-static {v2, v10, v13}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_1
    :catchall_0
    nop

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    new-instance v2, Ljava/io/File;

    sget-object v15, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    const-string v13, "trace.txt"

    invoke-direct {v2, v15, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v2, Lcom/bytedance/crash/anr/k;->g:Ljava/io/File;

    const-string v13, "anr_trace"

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->supportAnrDump()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v13

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Lcom/bytedance/crash/util/NativeTools;->anrDump(Ljava/lang/String;)Z

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v23

    const-string v13, "after_trace"

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v13, Ljava/io/File;

    sget-object v15, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    move-object/from16 v25, v14

    const-string v14, "looper_message.txt"

    invoke-direct {v13, v15, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v14, 0x0

    invoke-static {v13, v7, v14}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V

    sget-object v13, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-static {v13}, Lcom/bytedance/crash/util/i;->doAllNativeDumps(Ljava/io/File;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/anr/k;->f()Lcom/bytedance/crash/entity/b;

    move-result-object v15

    move-wide/from16 v26, v13

    invoke-virtual {v15}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v13

    invoke-static {v13, v7}, Lcom/bytedance/crash/util/q;->assignIfNoExist(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v15}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    const-string v6, "is_background"

    invoke-static {}, Lcom/bytedance/crash/anr/c;->backGroundAnr()Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v15, v6, v7}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v6, "npth_trace_cost"

    sub-long v13, v23, v4

    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v6, v7}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {v10}, Lcom/bytedance/crash/anr/f;->getMainThreadAnrTrace(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v10, 0x0

    invoke-static {v6, v10, v7}, Lcom/bytedance/crash/anr/k;->a(Lorg/json/JSONObject;Ljava/lang/String;Z)Lorg/json/JSONObject;

    if-eqz v6, :cond_3

    const-string v13, "all_thread_stacks"

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v28

    const-wide/16 v30, 0x1f4

    cmp-long v2, v28, v30

    if-gez v2, :cond_2

    move-object v10, v6

    :cond_2
    invoke-virtual {v15, v13, v10}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v15, v3, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "app_start_time"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v15, v2, v10}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "anr_sig_time"

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v10

    new-instance v13, Ljava/util/Date;

    invoke-direct {v13, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v10, v13}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v2, v10}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v2, "sig_to_begin_dump_cost"

    sub-long v0, v4, v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v2, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v3, v0}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_loop_msg_cost"

    sub-long v1, v8, v4

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_main_stack_cost"

    sub-long v1, v11, v8

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "make_trace_dir_cost"

    sub-long v1, v17, v11

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string/jumbo v0, "write_loop_msg_cost"

    sub-long v1, v19, v17

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string/jumbo v0, "write_main_stack_cost"

    sub-long v1, v21, v19

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_trace_cost"

    sub-long v1, v23, v21

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "dump_native_files_cost"

    sub-long v13, v26, v23

    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v0, "data"

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v0, v1, v15}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v0

    const-string v1, "logcat"

    sget-object v2, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    invoke-static {v2}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    sget-wide v1, Lcom/bytedance/crash/anr/k;->k:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-wide/16 v8, 0x0

    const-string v3, "last_anr_interval"

    cmp-long v6, v1, v8

    if-lez v6, :cond_4

    sub-long v1, v4, v1

    :try_start_3
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_1

    :cond_4
    const-string v1, "none"

    invoke-virtual {v0, v3, v1}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :goto_1
    const-string v1, "alive_pids"

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->getAlivePids()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "enable_slient_anr"

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "crash_uuid"

    sget-object v2, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    const/4 v3, 0x0

    invoke-static {v4, v5, v2, v3, v3}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v2, v16

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_5

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_5
    :try_start_4
    const-string v2, "crash_length"

    invoke-static {v4, v5}, Lcom/bytedance/crash/anr/c;->getCrashTimeRange(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "anr_dump_step"

    const-string v3, "0"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "disable_looper_monitor"

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableLooperMonitor()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "memory_leak"

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->isMemoryLeak()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "fd_leak"

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->isFdLeak()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "threads_leak"

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->isThreadLeak()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "is_64_runtime"

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "crash_after_crash"

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "true"

    goto :goto_2

    :cond_6
    const-string v3, "false"

    :goto_2
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "from_file"

    invoke-static {}, Lcom/bytedance/crash/anr/f;->isLastAnrFromFile()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "last_resume_activity"

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/runtime/assembly/a;->getLastResumeActivity()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "start_uuid"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :try_start_5
    sput-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/bytedance/crash/constants/a;->KILL_HISTORY_DIR:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_7
    new-instance v1, Ljava/io/File;

    const-string v2, "proc"

    move-object/from16 v3, v25

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_8
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_9
    new-instance v2, Ljava/io/File;

    const-string v3, "hashAnrCrash"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catch_2
    :try_start_7
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    const-string v3, "origin_json.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONObject;Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3
    return-void
.end method

.method public static checkCMsgValid(Lcom/bytedance/crash/entity/b;J)V
    .locals 10

    sget-wide v0, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "current_message"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "anr_cmsg_wall"

    const-string v5, "filters"

    if-nez v3, :cond_0

    const-string p0, "no_cmsg"

    invoke-static {v2, v5, v4, p0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_0
    const-wide/16 v6, 0x0

    cmp-long v8, v0, v6

    if-gtz v8, :cond_1

    move-wide v0, p1

    :cond_1
    cmp-long v8, p1, v6

    if-gtz v8, :cond_2

    const-string p0, "no_crash_time"

    invoke-static {v2, v5, v4, p0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_2
    const-string v8, "currentMessageCost"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    sub-long/2addr p1, v0

    sub-long/2addr v8, p1

    const-wide/32 v0, 0xea60

    cmp-long v3, v8, v0

    if-ltz v3, :cond_3

    const-string v0, ">=60s"

    invoke-static {v2, v5, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    const-wide/16 v0, 0x2710

    cmp-long v3, v8, v0

    if-ltz v3, :cond_4

    const-string v0, ">=10s"

    invoke-static {v2, v5, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    const-wide/16 v0, 0x1388

    cmp-long v3, v8, v0

    if-ltz v3, :cond_5

    const-string v0, ">=5s"

    invoke-static {v2, v5, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_5
    cmp-long v0, v8, v6

    if-lez v0, :cond_6

    const-string v0, ">0"

    invoke-static {v2, v5, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_6
    cmp-long v0, v8, v6

    if-gtz v0, :cond_7

    const-string v0, "<=0"

    invoke-static {v2, v5, v4, v0}, Lcom/bytedance/crash/entity/b;->putInJson(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_7
    :goto_0
    const-string v0, "anr_to_dump_cost"

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/crash/entity/b;->addAnrTimestamp(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    return-void
.end method

.method public static checkOldStackValid(Lorg/json/JSONObject;)Z
    .locals 4

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "data"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "mainStackFromTrace"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string p0, "invalid"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/lit8 p0, p0, 0x1

    goto :goto_0

    :catch_0
    nop

    const/4 p0, 0x0

    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "at InvalidStack.NoStackAvailable(Invalid.java:1).\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    move v1, p0

    :cond_1
    :goto_1
    return v1
.end method

.method public static checkSignalFileExist()V
    .locals 4

    invoke-static {}, Lcom/bytedance/crash/anr/k;->d()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sput v2, Lcom/bytedance/crash/anr/k;->o:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/bytedance/crash/util/NativeTools;->setResendSigquit(Z)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/bytedance/crash/util/NativeTools;->setResendSigquit(Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_0

    :catch_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/util/NativeTools;->setResendSigquit(Z)V

    :goto_0
    return-void
.end method

.method private static d()Ljava/io/File;
    .locals 6

    sget-object v0, Lcom/bytedance/crash/anr/k;->n:Ljava/io/File;

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/bytedance/crash/constants/a;->HAS_SIGNAL_ANR:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ":"

    const-string v5, "_"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/anr/k;->n:Ljava/io/File;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/anr/k;->n:Ljava/io/File;

    return-object v0
.end method

.method public static doSignalDumpTrace()V
    .locals 15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->c()Z

    move-result v2

    const-wide/32 v3, 0x88b8

    const-wide/32 v5, 0x186a0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x1

    if-eqz v2, :cond_5

    const-class v2, Lcom/bytedance/crash/anr/k;

    monitor-enter v2

    :try_start_0
    sget-boolean v11, Lcom/bytedance/crash/anr/k;->A:Z

    if-eqz v11, :cond_0

    monitor-exit v2

    return-void

    :cond_0
    sget-boolean v11, Lcom/bytedance/crash/anr/k;->B:Z

    if-eqz v11, :cond_1

    monitor-exit v2

    return-void

    :cond_1
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    invoke-static {}, Lcom/bytedance/crash/anr/f;->a()Z

    move-result v2

    if-eqz v2, :cond_2

    const-class v2, Lcom/bytedance/crash/anr/k;

    monitor-enter v2

    :try_start_1
    sput-boolean v10, Lcom/bytedance/crash/anr/k;->B:Z

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {}, Lcom/bytedance/crash/anr/k;->k()V

    sput-boolean v7, Lcom/bytedance/crash/anr/k;->B:Z

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :cond_2
    sget-boolean v2, Lcom/bytedance/crash/anr/k;->x:Z

    if-nez v2, :cond_3

    return-void

    :cond_3
    sget-wide v11, Lcom/bytedance/crash/anr/k;->k:J

    cmp-long v2, v11, v8

    if-lez v2, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lcom/bytedance/crash/anr/k;->k:J

    sub-long/2addr v11, v13

    cmp-long v2, v11, v5

    if-gez v2, :cond_4

    return-void

    :cond_4
    const-class v5, Lcom/bytedance/crash/anr/k;

    monitor-enter v5

    :try_start_3
    sput-boolean v10, Lcom/bytedance/crash/anr/k;->B:Z

    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    sget-object v2, Lcom/bytedance/crash/anr/k;->w:Ljava/util/concurrent/LinkedBlockingQueue;

    sget-object v5, Lcom/bytedance/crash/anr/k;->D:Ljava/lang/Object;

    invoke-virtual {v2, v5}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v2

    sget-object v5, Lcom/bytedance/crash/anr/k;->C:Ljava/lang/Runnable;

    invoke-virtual {v2, v5}, Lcom/bytedance/crash/runtime/s;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {v10, v0, v1, v8, v9}, Lcom/bytedance/crash/anr/k;->a(ZJJ)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/anr/k;->C:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v3, v4}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void

    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :catchall_2
    move-exception v0

    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    :cond_5
    const-string v2, "anr_sigquit"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v12, Lcom/bytedance/crash/anr/k;->m:Z

    if-eqz v12, :cond_6

    const-string v12, "doingTrace"

    goto :goto_1

    :cond_6
    const-string v12, "noDoTrace"

    :goto_1
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    if-eqz v12, :cond_7

    const-string v12, "_HasTraced"

    goto :goto_2

    :cond_7
    const-string v12, "_NoTraced"

    :goto_2
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Lcom/bytedance/crash/anr/k;->l:Ljava/io/File;

    if-eqz v12, :cond_8

    const-string v12, "_HasANRInfo"

    goto :goto_3

    :cond_8
    const-string v12, "_NoANRInfo"

    :goto_3
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v11}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v2, Lcom/bytedance/crash/anr/k;->m:Z

    if-nez v2, :cond_e

    sget-object v2, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    sget-wide v11, Lcom/bytedance/crash/anr/k;->k:J

    cmp-long v2, v11, v8

    if-lez v2, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lcom/bytedance/crash/anr/k;->k:J

    sub-long/2addr v11, v13

    cmp-long v2, v11, v5

    if-gez v2, :cond_a

    return-void

    :cond_a
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/util/NativeTools;->getResendSigquit()Z

    move-result v2

    if-eqz v2, :cond_b

    :try_start_6
    invoke-static {}, Lcom/bytedance/crash/anr/k;->d()Ljava/io/File;

    move-result-object v2

    sget v5, Lcom/bytedance/crash/anr/k;->o:I

    add-int/2addr v5, v10

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v7}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    :cond_b
    const-class v2, Lcom/bytedance/crash/anr/k;

    monitor-enter v2

    :try_start_7
    sget-boolean v5, Lcom/bytedance/crash/anr/k;->m:Z

    if-nez v5, :cond_d

    sget-object v5, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    if-eqz v5, :cond_c

    goto :goto_4

    :cond_c
    sput-boolean v10, Lcom/bytedance/crash/anr/k;->m:Z

    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    sput-wide v0, Lcom/bytedance/crash/anr/k;->j:J

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v2

    sget-object v5, Lcom/bytedance/crash/anr/k;->s:Ljava/lang/Runnable;

    invoke-virtual {v2, v5}, Lcom/bytedance/crash/runtime/s;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {v10, v0, v1, v8, v9}, Lcom/bytedance/crash/anr/k;->a(ZJJ)V

    const-class v0, Lcom/bytedance/crash/anr/k;

    monitor-enter v0

    :try_start_8
    sput-boolean v7, Lcom/bytedance/crash/anr/k;->m:Z

    const-class v1, Lcom/bytedance/crash/anr/k;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/anr/k;->s:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v3, v4}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/anr/k$6;

    invoke-direct {v1}, Lcom/bytedance/crash/anr/k$6;-><init>()V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_4
    move-exception v1

    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw v1

    :cond_d
    :goto_4
    :try_start_a
    monitor-exit v2

    return-void

    :catchall_5
    move-exception v0

    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    throw v0

    :cond_e
    :goto_5
    return-void
.end method

.method private static e()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    sput-object v0, Lcom/bytedance/crash/anr/k;->q:Lcom/bytedance/crash/entity/b;

    sput-object v0, Lcom/bytedance/crash/anr/k;->g:Ljava/io/File;

    return-void
.end method

.method private static f()Lcom/bytedance/crash/entity/b;
    .locals 5

    new-instance v0, Lcom/bytedance/crash/entity/b;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {v0, v1}, Lcom/bytedance/crash/entity/b;-><init>(Lorg/json/JSONObject;)V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_anr"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v1, "has_dump"

    const-string v2, "true"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/o$a;->getJiffyMills()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "jiffy"

    invoke-virtual {v0, v4, v3}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V

    const-string v3, "sdk_version"

    const-string v4, "3.1.6-rc.68-g"

    invoke-virtual {v0, v3, v4}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->is64BitDevice()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    const-string v4, "is_64_devices"

    invoke-virtual {v0, v4, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    const-string v4, "is_64_runtime"

    invoke-virtual {v0, v4, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->isX86Device()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    const-string v4, "is_x86_devices"

    invoke-virtual {v0, v4, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->checkRoot()Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    const-string v3, "false"

    :goto_0
    const-string v4, "is_root"

    invoke-virtual {v0, v4, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v3, "kernel_version"

    invoke-static {}, Lcom/bytedance/crash/util/o;->getKernelVersion()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/util/ab;->isHarmonyOs()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v3

    const-string v4, "is_hm_os"

    invoke-virtual {v0, v4, v3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    return-object v0
.end method

.method static synthetic g()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/anr/k;->B:Z

    return v0
.end method

.method public static getNewStackStr(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-eqz p0, :cond_0

    const-string v1, "mainStackFromTrace"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public static getOldStackStr(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/bytedance/crash/anr/k;->checkOldStackValid(Lorg/json/JSONObject;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v2, "data"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "mainStackFromTrace"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v1
.end method

.method static synthetic h()Ljava/io/File;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/anr/k;->f:Ljava/io/File;

    return-object v0
.end method

.method static synthetic i()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/anr/k;->e()V

    return-void
.end method

.method public static isEnable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static synthetic j()Ljava/io/File;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/anr/k;->d()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private static k()V
    .locals 10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/bytedance/crash/anr/k;->k:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    sub-long v2, v0, v2

    const-wide/32 v4, 0x1d4c0

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    :cond_0
    sput-wide v0, Lcom/bytedance/crash/anr/k;->k:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/anr/k;->c(J)V

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "silent_anr"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    const/4 v2, 0x0

    const-string v4, ""

    const/4 v5, 0x0

    :goto_0
    const/16 v6, 0x50

    if-ge v5, v6, :cond_3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/4 v6, 0x1

    invoke-static {v4, v6}, Lcom/bytedance/crash/anr/f;->b(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    const-wide/16 v6, 0x258

    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v4, "silent anr no anr info"

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "anr_info_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "_current"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-static {v7, v4, v2}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    invoke-static {v0, v4, v7}, Lcom/bytedance/crash/anr/k;->b(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public static parseLogcat(Lcom/bytedance/crash/entity/b;)V
    .locals 25

    move-object/from16 v1, p0

    const-string v2, "s"

    const-string v3, "us"

    const-string v4, "ms"

    const-string v5, " total "

    invoke-virtual/range {p0 .. p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v6

    const-string v0, "logcat"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v8, 0x1

    sub-int/2addr v0, v8

    move v12, v0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    :goto_0
    if-lez v12, :cond_8

    :try_start_0
    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_4

    const-string v9, "GC freed"

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1

    goto/16 :goto_2

    :cond_1
    const-string v9, "(\\d{2}-\\d{2} \\d{2}:\\d{2}:\\d{2}.\\d{3})\\s+(\\d+)\\s+(\\d+) ([IWDE])\\s+([\\s\\S]*):([\\s\\S]*)"

    invoke-static {v9}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-virtual {v0, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x2

    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    const/4 v11, 0x3

    invoke-virtual {v0, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    const/4 v11, 0x4

    invoke-virtual {v0, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    const/4 v11, 0x5

    invoke-virtual {v0, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    const/4 v11, 0x6

    invoke-virtual {v0, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/util/Date;

    const-string v10, "crash_time"

    move-object/from16 v21, v9

    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-direct {v11, v8, v9}, Ljava/util/Date;-><init>(J)V

    const-string v8, "%tY"

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v11, v10, v9

    invoke-static {v8, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "-"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, v21

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string/jumbo v9, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v10, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    invoke-virtual {v11}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x3e8

    div-long/2addr v8, v10

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    const-wide/16 v22, 0x1e

    if-eqz v10, :cond_5

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v10

    cmp-long v24, v10, v22

    if-gtz v24, :cond_5

    const-wide/16 v10, 0x0

    cmp-long v24, v8, v10

    if-gez v24, :cond_5

    const-wide/16 v8, 0x1

    add-long/2addr v14, v8

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v8, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v9, 0x2

    if-ne v8, v9, :cond_4

    const/4 v10, 0x1

    :try_start_1
    aget-object v0, v0, v10

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    aget-object v0, v0, v8

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    :goto_1
    add-float/2addr v13, v0

    goto :goto_4

    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    aget-object v0, v0, v8

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const v8, 0x49742400    # 1000000.0f

    div-float/2addr v0, v8

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    aget-object v0, v0, v8

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v8, 0x447a0000    # 1000.0f

    mul-float v0, v0, v8

    goto :goto_1

    :cond_4
    :goto_2
    const/4 v10, 0x1

    goto :goto_4

    :cond_5
    const/4 v10, 0x1

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v19

    cmp-long v0, v19, v22

    if-lez v0, :cond_7

    const-wide/16 v17, 0x0

    cmp-long v0, v8, v17

    if-gez v0, :cond_7

    goto :goto_5

    :cond_6
    const/4 v10, 0x1

    const-string v0, "NO MATCH"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->d(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    const/4 v10, 0x1

    :goto_3
    new-instance v8, Ljava/lang/RuntimeException;

    invoke-direct {v8, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    invoke-static {v8}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    add-int/lit8 v12, v12, -0x1

    const/4 v8, 0x1

    goto/16 :goto_0

    :cond_8
    :goto_5
    const-wide/16 v2, 0x0

    cmp-long v0, v14, v2

    if-lez v0, :cond_9

    long-to-float v0, v14

    div-float v9, v13, v0

    goto :goto_6

    :cond_9
    const/4 v9, 0x0

    :goto_6
    const-string v0, "gc_time"

    invoke-virtual {v1, v0, v13}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;F)Lcom/bytedance/crash/entity/b;

    const-string v0, "gc_count"

    invoke-virtual {v1, v0, v14, v15}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v0, "gc_time_avg"

    invoke-virtual {v1, v0, v9}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;F)Lcom/bytedance/crash/entity/b;

    :cond_a
    :goto_7
    return-void
.end method

.method public static replaceMainStack(Lcom/bytedance/crash/entity/b;Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 8

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/anr/k;->getOldStackStr(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/bytedance/crash/anr/k;->getNewStackStr(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x1

    const-string v7, ""

    if-eq v0, v7, :cond_0

    if-eq p1, v7, :cond_0

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/ae;->compareStack(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/bytedance/crash/anr/c;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "JavaStack"

    const/4 v5, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/anr/k;->setMainStack(Lcom/bytedance/crash/entity/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    const/4 v1, 0x0

    const/4 v6, 0x0

    :cond_0
    if-eq p1, v7, :cond_1

    const-string v3, ""

    const-string v4, "NativeStack"

    const/4 v5, 0x1

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/anr/k;->setMainStack(Lcom/bytedance/crash/entity/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-object p1

    :cond_1
    const-string p1, "anr_replace_mainstack"

    const-string v1, "OnlyJavaStack"

    invoke-virtual {p0, p1, v1}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    return-object v0
.end method

.method public static setAppMemFeature(Lcom/bytedance/crash/entity/b;)V
    .locals 10

    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "app_memory_info"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "memory_info"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v1, :cond_0

    const-string v2, "max_memory"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    const-string v4, "free_memory"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "total_memory"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v1, v2, v8

    if-lez v1, :cond_0

    sub-long/2addr v6, v4

    const-wide/16 v4, 0x64

    mul-long v6, v6, v4

    div-long/2addr v6, v2

    long-to-float v1, v6

    const-string v2, "java_heap_usage"

    invoke-virtual {p0, v2, v1}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;F)Lcom/bytedance/crash/entity/b;

    :cond_0
    if-eqz v0, :cond_1

    const-string v1, "totalPss"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    const-string v2, "total_pss"

    invoke-virtual {p0, v2, v0, v1}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    :cond_1
    return-void
.end method

.method public static setMainStack(Lcom/bytedance/crash/entity/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 5

    const-string v0, "data"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-object v2, v1

    :catch_1
    invoke-static {v1, v1}, Lcom/bytedance/crash/anr/k;->a(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    :goto_0
    if-eqz p4, :cond_0

    :try_start_2
    const-string p4, "mainStackFromTrace"

    invoke-virtual {v3, p4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p4, "crash_lib_uuid"

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/bytedance/crash/util/NativeTools;->getSoUUID(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {v2, p4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    const-string p1, "main_stack_2nd"

    const-string p4, "\n"

    invoke-virtual {p2, p4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/entity/b;->addCustomLong(Ljava/lang/String;Ljava/util/List;)Lcom/bytedance/crash/entity/b;

    if-eqz p5, :cond_1

    const-string p1, "anr_replace_mainstack"

    invoke-virtual {p0, p1, p3}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_1
    return-void
.end method

.method public static startAnrInfoMonitor(Ljava/io/File;)V
    .locals 2

    const-string v0, "start new anrInfo Monitor"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/bytedance/crash/anr/k$3;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/anr/k$3;-><init>(Ljava/io/File;)V

    const-string/jumbo p0, "worker_anr_monitor"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static startAnrObserver(Ljava/io/File;)V
    .locals 3

    sget-boolean v0, Lcom/bytedance/crash/anr/k;->i:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "newAnr start"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/anr/k;->i:Z

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "proc/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance p0, Lcom/bytedance/crash/anr/k$2;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xfff

    invoke-direct {p0, v1, v2, v0}, Lcom/bytedance/crash/anr/k$2;-><init>(Ljava/lang/String;ILjava/io/File;)V

    sput-object p0, Lcom/bytedance/crash/anr/k;->h:Landroid/os/FileObserver;

    invoke-virtual {p0}, Landroid/os/FileObserver;->startWatching()V

    return-void
.end method
