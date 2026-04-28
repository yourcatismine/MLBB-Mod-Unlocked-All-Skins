.class public Lcom/bytedance/apm/perf/j;
.super Lcom/bytedance/apm/perf/a;
.source "ThreadCollector.java"


# static fields
.field public static final KEY_CPU_COUNT:Ljava/lang/String; = "cpu_count"

.field public static final KEY_JAVA_THREAD_COUNT:Ljava/lang/String; = "java_thread_count"

.field public static final KEY_THREAD_DETAIL:Ljava/lang/String; = "thread_detail"

.field public static final KEY_THREAD_SCENE:Ljava/lang/String; = "scene"

.field public static final KEY_TOTAL_THREAD_COUNT:Ljava/lang/String; = "total_thread_count"

.field private static final c:I

.field private static final d:J = 0x124f80L

.field private static final e:I = 0x12c

.field private static final f:J = 0xaL

.field private static g:Z

.field private static h:I

.field private static j:Z

.field private static k:Z


# instance fields
.field private i:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lcom/bytedance/apm/perf/j;->c:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/perf/j;->g:Z

    const/16 v1, 0x12c

    sput v1, Lcom/bytedance/apm/perf/j;->h:I

    sput-boolean v0, Lcom/bytedance/apm/perf/j;->j:Z

    sput-boolean v0, Lcom/bytedance/apm/perf/j;->k:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    const-wide/32 v0, 0x927c0

    iput-wide v0, p0, Lcom/bytedance/apm/perf/j;->i:J

    const-string v0, "thread"

    iput-object v0, p0, Lcom/bytedance/apm/perf/j;->a:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ljava/lang/String;IILjava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/bytedance/apm/perf/j;->b(Ljava/lang/String;IILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static b(Ljava/lang/String;IILjava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-lez p1, :cond_0

    :try_start_0
    const-string v1, "total_thread_count"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    const-string p1, "java_thread_count"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "scene"

    invoke-virtual {v0, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "thread_detail"

    invoke-virtual {v0, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    const-string p0, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string p0, "cpu_count"

    sget p1, Lcom/bytedance/apm/perf/j;->c:I

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p0, "process_name"

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method static synthetic g()I
    .locals 1

    sget v0, Lcom/bytedance/apm/perf/j;->h:I

    return v0
.end method

.method static synthetic h()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/perf/j;->g:Z

    return v0
.end method

.method private i()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/apm/perf/j;->reportThreadCount(Ljava/lang/String;Z)I

    return-void
.end method

.method public static reportThreadCount(Ljava/lang/String;Z)I
    .locals 11

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/proc/self/task/"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v2

    move-object v7, v2

    :goto_1
    invoke-virtual {v7}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v7}, Ljava/lang/ThreadGroup;->getParent()Ljava/lang/ThreadGroup;

    move-result-object v7

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    new-array v8, v2, [I

    invoke-virtual {v7}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v2

    aput v2, v8, v0

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v9

    new-instance v10, Lcom/bytedance/apm/perf/j$1;

    move-object v2, v10

    move v3, p1

    move-object v4, v8

    move-object v5, p0

    move v6, v1

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/apm/perf/j$1;-><init>(Z[ILjava/lang/String;ILjava/lang/ThreadGroup;)V

    invoke-virtual {v9, v10}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    shl-int/lit8 p0, v1, 0x10

    aget p1, v8, v0

    add-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->a(Lorg/json/JSONObject;)V

    const-string v0, "enable_thread_collect"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/bytedance/apm/perf/j;->j:Z

    const-string v0, "enable_upload"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    sput-boolean v1, Lcom/bytedance/apm/perf/j;->k:Z

    const-string v0, "thread_count_threshold"

    const/16 v1, 0x12c

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/bytedance/apm/perf/j;->h:I

    const-string v0, "collect_interval"

    const-wide/16 v1, 0xa

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    mul-long v0, v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm/perf/j;->i:J

    return-void
.end method

.method protected a()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected b()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/perf/j;->i:J

    return-wide v0
.end method

.method public onReady()V
    .locals 1

    invoke-super {p0}, Lcom/bytedance/apm/perf/a;->onReady()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/perf/j;->g:Z

    return-void
.end method

.method protected onStart()V
    .locals 5

    invoke-super {p0}, Lcom/bytedance/apm/perf/a;->onStart()V

    sget-boolean v0, Lcom/bytedance/apm/perf/j;->j:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/apm/perf/j;->k:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/apm/c;->getInitTimeStamp()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x124f80

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/j;->i()V

    :cond_0
    return-void
.end method
