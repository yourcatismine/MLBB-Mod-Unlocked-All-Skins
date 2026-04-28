.class public Lcom/bytedance/crash/anr/c;
.super Ljava/lang/Object;
.source "ANRManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/anr/c$a;
    }
.end annotation


# static fields
.field public static final ANR_INFO:Ljava/lang/String; = "anr_info"

.field public static final ANR_TIME:Ljava/lang/String; = "anr_time"

.field public static final ANR_TYPE:Ljava/lang/String; = "anrType"

.field public static final BACKGROUND_CHECK_INTERVAL:J = 0x7d0L

.field public static final CURRENT_MESSAGE:Ljava/lang/String; = "current_message"

.field public static final DUMP_TRACE:Ljava/lang/String; = "dump_trace"

.field public static final ERR_ANR_INFO:Ljava/lang/String; = "invalid"

.field public static final HISTORY_MESSAGE:Ljava/lang/String; = "history_message"

.field public static final IS_ANR:Ljava/lang/String; = "is_anr"

.field public static final IS_REMOTE_PROCESS:Ljava/lang/String; = "is_remote_process"

.field public static final NORMAL:Ljava/lang/String; = "normal"

.field public static final PACKAGE:Ljava/lang/String; = "package"

.field public static final PENDING_MESSAGES:Ljava/lang/String; = "pending_messages"

.field public static final PID:Ljava/lang/String; = "pid"

.field public static final SIG_CATCHER_KILL_TIME:J = 0x7d0L

.field public static final TRACE_AFTER:Ljava/lang/String; = "trace_after"

.field public static final TRACE_LAST:Ljava/lang/String; = "trace_last"

.field public static final TRACE_ONLY:Ljava/lang/String; = "trace_only"

.field public static final USE_TMP_TRACE_TIME:J = 0x88b8L

.field static a:Ljava/util/regex/Pattern; = null

.field public static anrTimeFromAnrinfo:J = 0x0L

.field static b:Ljava/lang/String; = ""

.field public static mTmpDstateCount:J = 0x0L

.field public static mTmpThreadCount:J = 0x0L

.field private static final n:I = 0x2

.field private static volatile p:Z


# instance fields
.field private c:Lcom/bytedance/crash/anr/e;

.field private final d:Landroid/content/Context;

.field private volatile e:Z

.field private f:J

.field private g:Ljava/io/File;

.field private h:Z

.field private final i:Ljava/lang/Object;

.field private final j:Lcom/bytedance/crash/anr/i;

.field private k:J

.field private l:Lcom/bytedance/crash/anr/c$a;

.field private m:I

.field private o:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/anr/c;->f:J

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/bytedance/crash/anr/c;->h:Z

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/bytedance/crash/anr/c;->i:Ljava/lang/Object;

    new-instance v2, Lcom/bytedance/crash/anr/i;

    invoke-direct {v2}, Lcom/bytedance/crash/anr/i;-><init>()V

    iput-object v2, p0, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    iput-wide v0, p0, Lcom/bytedance/crash/anr/c;->k:J

    new-instance v0, Lcom/bytedance/crash/anr/c$a;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/anr/c$a;-><init>(Lcom/bytedance/crash/anr/c;)V

    iput-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iput-object p1, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lcom/bytedance/crash/anr/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x64

    const/16 v0, 0x12c

    invoke-static {p1, v0}, Lcom/bytedance/crash/anr/m;->startMainLooperMonitor(II)V

    return-void
.end method

.method private static a(Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/16 v1, 0x100

    const/16 v2, 0x80

    invoke-static {v1, v2, p1}, Lcom/bytedance/crash/util/q;->splitArray(IILorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "thread_name"

    invoke-static {v0, v1, p0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "thread_stack"

    invoke-static {v0, p0, p1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private static a(Lorg/json/JSONArray;Ljava/lang/String;Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Lorg/json/JSONObject;
    .locals 21

    move-object/from16 v15, p0

    move-object/from16 v1, p1

    const-string v2, "NPTH_CATCH"

    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v16, 0x0

    if-ltz v0, :cond_e

    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_9

    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/anr/c;->a(Lorg/json/JSONArray;)[I

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v3, v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catchall_0
    move-object/from16 v3, v16

    :goto_0
    const/4 v4, 0x3

    new-array v5, v4, [J

    fill-array-data v5, :array_0

    const/4 v6, 0x0

    const-string v0, "0"

    move-object v7, v0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1
    const/4 v0, 0x6

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ge v9, v0, :cond_6

    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v9, v0, :cond_6

    invoke-virtual {v15, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_1

    goto/16 :goto_2

    :cond_1
    :try_start_1
    const-string v12, "sysTid="

    invoke-virtual {v0, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const-string v13, " "

    if-ltz v12, :cond_2

    add-int/lit8 v12, v12, 0x7

    :try_start_2
    invoke-virtual {v0, v13, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v14

    invoke-virtual {v0, v12, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    :cond_2
    const-string v12, "nice="

    invoke-virtual {v0, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x5

    :try_start_3
    invoke-virtual {v0, v13, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v14

    invoke-virtual {v0, v12, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_3
    :try_start_4
    const-string v12, "state="

    invoke-virtual {v0, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    if-ltz v12, :cond_4

    add-int/lit8 v12, v12, 0x6

    invoke-virtual {v0, v13, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v14

    invoke-virtual {v0, v12, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    const-string v14, "D"

    if-ne v12, v14, :cond_4

    sget-wide v17, Lcom/bytedance/crash/anr/c;->mTmpDstateCount:J

    const-wide/16 v19, 0x1

    add-long v17, v17, v19

    sput-wide v17, Lcom/bytedance/crash/anr/c;->mTmpDstateCount:J

    :cond_4
    const-string v12, "schedstat=("

    invoke-virtual {v0, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    if-ltz v12, :cond_5

    add-int/lit8 v12, v12, 0xb

    const-string v14, ")"

    invoke-virtual {v0, v14, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v14

    invoke-virtual {v0, v12, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v12, v0

    if-ne v12, v4, :cond_5

    aget-object v12, v0, v6

    invoke-static {v12}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    aput-wide v12, v5, v6

    aget-object v12, v0, v11

    invoke-static {v12}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    aput-wide v12, v5, v11

    aget-object v0, v0, v10

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    aput-wide v11, v5, v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v10

    invoke-virtual {v10, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    :cond_6
    const-string v0, "main"

    const/4 v2, -0x1

    if-eqz p4, :cond_a

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    if-eqz p3, :cond_9

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "main"

    if-eqz v3, :cond_7

    aget v1, v3, v6

    move v9, v1

    goto :goto_3

    :cond_7
    const/4 v9, -0x1

    :goto_3
    if-eqz v3, :cond_8

    aget v1, v3, v11

    move v12, v1

    goto :goto_4

    :cond_8
    const/4 v12, -0x1

    :goto_4
    aget-wide v13, v5, v6

    aget-wide v16, v5, v11

    aget-wide v18, v5, v10

    move-object/from16 v1, p3

    move-object v2, v0

    move-object v3, v4

    move-object v4, v7

    move-object/from16 v5, p0

    move v6, v9

    move v7, v12

    move-wide v9, v13

    move-wide/from16 v11, v16

    move-wide/from16 v13, v18

    invoke-virtual/range {v1 .. v14}, Lcom/bytedance/crash/anr/i;->onFindTraceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;IIIJJJ)V

    :cond_9
    invoke-static/range {p0 .. p0}, Lcom/bytedance/crash/anr/c;->b(Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    :cond_a
    invoke-static {v1, v15}, Lcom/bytedance/crash/anr/c;->a(Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v4

    move-object/from16 v9, p2

    invoke-virtual {v9, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :try_start_5
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const/16 v0, 0x28

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    invoke-virtual {v1, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_5

    :cond_b
    move-object v0, v1

    :goto_5
    move-object v4, v0

    goto :goto_6

    :catchall_2
    nop

    move-object v4, v1

    :goto_6
    if-eqz p3, :cond_e

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_c

    aget v1, v3, v6

    move v9, v1

    goto :goto_7

    :cond_c
    const/4 v9, -0x1

    :goto_7
    if-eqz v3, :cond_d

    aget v1, v3, v11

    move v12, v1

    goto :goto_8

    :cond_d
    const/4 v12, -0x1

    :goto_8
    aget-wide v13, v5, v6

    aget-wide v17, v5, v11

    aget-wide v19, v5, v10

    move-object/from16 v1, p3

    move-object v2, v7

    move-object v3, v0

    move-object/from16 v5, p0

    move v6, v9

    move v7, v12

    move-wide v9, v13

    move-wide/from16 v11, v17

    move-wide/from16 v13, v19

    invoke-virtual/range {v1 .. v14}, Lcom/bytedance/crash/anr/i;->onFindTraceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONArray;IIIJJJ)V

    :cond_e
    :goto_9
    return-object v16

    nop

    :array_0
    .array-data 8
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method private a(J)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object v0, v0, Lcom/bytedance/crash/anr/c$a;->g:Lorg/json/JSONArray;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpDispatchingMessageAsJson()Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/crash/anr/c$a;->b:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-static {}, Lcom/bytedance/crash/anr/m;->dumpMsgAsJson()Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/crash/anr/c$a;->g:Lorg/json/JSONArray;

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    const/16 v1, 0x64

    invoke-static {v1, p1, p2}, Lcom/bytedance/crash/anr/m;->dumpPendingMessagesAsJson(IJ)Lorg/json/JSONArray;

    move-result-object p1

    iput-object p1, v0, Lcom/bytedance/crash/anr/c$a;->f:Lorg/json/JSONArray;

    return-void
.end method

.method private a(JLorg/json/JSONArray;)V
    .locals 4

    if-nez p3, :cond_2

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-boolean v0, v0, Lcom/bytedance/crash/anr/c$a;->k:Z

    if-nez v0, :cond_2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->supportAnrDump()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {}, Lcom/bytedance/crash/util/u;->getTraceFile()Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "anr_trace"

    invoke-static {v1, v0}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v2

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/crash/util/NativeTools;->anrDump(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iput-wide v2, v0, Lcom/bytedance/crash/anr/c$a;->j:J

    :cond_0
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "after_trace"

    invoke-static {v1, v0}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p3

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, p3}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object p3, v0

    goto :goto_0

    :catch_0
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    goto :goto_0

    :cond_1
    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bytedance/crash/anr/c$a;->k:Z

    if-eqz p3, :cond_6

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iput-object p3, v0, Lcom/bytedance/crash/anr/c$a;->c:Lorg/json/JSONArray;

    iget-object p3, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p3, Lcom/bytedance/crash/anr/c$a;->e:J

    iget-object p3, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-wide v2, p3, Lcom/bytedance/crash/anr/c$a;->e:J

    iput-wide v2, p0, Lcom/bytedance/crash/anr/c;->f:J

    invoke-direct {p0, p1, p2}, Lcom/bytedance/crash/anr/c;->a(J)V

    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    iput-object p2, p1, Lcom/bytedance/crash/anr/c$a;->h:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    iget-object p2, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object p2, p2, Lcom/bytedance/crash/anr/c$a;->h:Lorg/json/JSONObject;

    invoke-static {p1, p2}, Lcom/bytedance/crash/util/b;->getMemoryInfo(Landroid/content/Context;Lorg/json/JSONObject;)V

    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-static {}, Lcom/bytedance/crash/anr/c;->backGroundAnr()Z

    move-result p2

    iput-boolean p2, p1, Lcom/bytedance/crash/anr/c$a;->i:Z

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, Lcom/bytedance/crash/anr/c;->h:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object p1, p1, Lcom/bytedance/crash/anr/c$a;->c:Lorg/json/JSONArray;

    iget-object p2, p0, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-static {p1, p2, v1}, Lcom/bytedance/crash/anr/c;->parseTraceInfo(Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Landroid/util/Pair;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object p3, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lorg/json/JSONObject;

    iput-object p3, p2, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    iget-object p2, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONObject;

    iput-object p1, p2, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    nop

    :goto_2
    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object p1, p1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-static {}, Lcom/bytedance/crash/anr/f;->getMainThreadAnrTrace()Lorg/json/JSONObject;

    move-result-object p2

    iput-object p2, p1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    :cond_4
    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object p1, p1, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    const/4 p2, 0x0

    invoke-static {p2}, Lcom/bytedance/crash/util/ae;->getAllStackTraces(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    iput-object p2, p1, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;

    :cond_5
    invoke-static {}, Lcom/bytedance/crash/util/i;->doAllNativeDumps()V

    :cond_6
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

.method private a()Z
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableBackgroundKilledAnr()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/assembly/a;->isForeground()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/runtime/assembly/a;->backgroundTime()J

    move-result-wide v2

    const-wide/16 v4, 0x7d0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    return v1
.end method

.method private a(JLorg/json/JSONArray;J)Z
    .locals 4

    if-eqz p3, :cond_1

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bytedance/crash/anr/c$a;->l:Z

    const-wide/16 v2, 0x0

    cmp-long v0, p4, v2

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iput-wide p4, v0, Lcom/bytedance/crash/anr/c$a;->j:J

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/crash/anr/c;->a(JLorg/json/JSONArray;)V

    invoke-direct {p0}, Lcom/bytedance/crash/anr/c;->a()Z

    move-result p1

    xor-int/2addr p1, v1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic a(Lcom/bytedance/crash/anr/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/crash/anr/c;->h:Z

    return p0
.end method

.method private static a(Lorg/json/JSONArray;)[I
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "utm="

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_0
    const/4 v3, -0x1

    :goto_1
    if-lez v3, :cond_2

    sget-object p0, Lcom/bytedance/crash/anr/c;->a:Ljava/util/regex/Pattern;

    if-nez p0, :cond_1

    const-string p0, "[^0-9]+"

    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/anr/c;->a:Ljava/util/regex/Pattern;

    :cond_1
    sget-object p0, Lcom/bytedance/crash/anr/c;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    array-length v1, p0

    const/4 v3, 0x2

    if-lt v1, v3, :cond_3

    const/4 v1, 0x1

    :try_start_0
    aget-object v4, p0, v1

    invoke-static {v4}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v5, 0x3

    new-array v5, v5, [I

    aput v4, v5, v0

    aput p0, v5, v1

    add-int/2addr v4, p0

    aput v4, v5, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v5

    :catchall_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Err stack line: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private b()Ljava/io/File;
    .locals 6

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->o:Ljava/io/File;

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/bytedance/crash/constants/a;->HAS_SIGNAL_ANR:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v3}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ":"

    const-string v5, "_"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/crash/anr/c;->o:Ljava/io/File;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->o:Ljava/io/File;

    return-object v0
.end method

.method private b(J)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static b(Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 7

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/16 v1, 0x100

    const/16 v2, 0x80

    invoke-static {v1, v2, p0}, Lcom/bytedance/crash/util/q;->splitArray(IILorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "thread_number"

    invoke-static {v0, v2, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    sput-object v3, Lcom/bytedance/crash/anr/c;->b:Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v6, "  | "

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    const-string v6, "\"main\" "

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/anr/c;->b:Ljava/lang/String;

    const-string p0, "mainStackFromTrace"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v0
.end method

.method public static backGroundAnr()Z
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isApplicationBackground(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/runtime/assembly/a;->backgroundTime()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method

.method private c(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x64

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const-string p1, "0 - 100ms"

    return-object p1

    :cond_0
    const-wide/16 v0, 0x1f4

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    const-string p1, "100mss - 500ms"

    return-object p1

    :cond_1
    const-wide/16 v0, 0x3e8

    cmp-long v2, p1, v0

    if-gez v2, :cond_2

    const-string p1, "500ms - 1s"

    return-object p1

    :cond_2
    const-wide/16 v0, 0x1388

    cmp-long v2, p1, v0

    if-gez v2, :cond_3

    const-string p1, "1s - 5s"

    return-object p1

    :cond_3
    const-wide/16 v0, 0x2710

    cmp-long v2, p1, v0

    if-gez v2, :cond_4

    const-string p1, "5s - 10s"

    return-object p1

    :cond_4
    const-wide/16 v0, 0x4e20

    cmp-long v2, p1, v0

    if-gez v2, :cond_5

    const-string p1, "10s - 20s"

    return-object p1

    :cond_5
    const-string p1, "20s - "

    return-object p1
.end method

.method private c()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->g:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/anr/c;->g:Ljava/io/File;

    :cond_0
    return-void
.end method

.method private d()Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableKilledAnr()Z

    move-result v0

    return v0
.end method

.method public static doParseAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/anr/i;)V
    .locals 37

    move-object/from16 v10, p1

    const-string v0, "\n"

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x3

    new-array v13, v12, [F

    fill-array-data v13, :array_0

    array-length v14, v11

    const-string v16, "unknown"

    const/4 v8, 0x1

    const/4 v0, 0x0

    move-object/from16 v2, v16

    move-object v3, v2

    move-object v5, v3

    move-object/from16 v17, v5

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/16 v18, 0x1

    :goto_0
    if-ge v9, v14, :cond_4a

    aget-object v15, v11, v9

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v19

    if-eqz v19, :cond_0

    move-object/from16 v23, v2

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    const/4 v2, 0x3

    const/4 v13, 0x1

    move v14, v4

    const/4 v4, 0x0

    goto/16 :goto_25

    :cond_0
    const-string v12, ""

    if-eqz v7, :cond_46

    move/from16 v20, v0

    const-string v0, "/"

    move/from16 v21, v1

    const/4 v1, 0x2

    if-eq v7, v8, :cond_2b

    if-eq v7, v1, :cond_2a

    const/4 v8, 0x3

    if-eq v7, v8, :cond_1

    move-object/from16 v23, v2

    :goto_1
    move-object/from16 v26, v3

    move-object v3, v5

    move v15, v6

    move/from16 v24, v7

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    const/4 v2, 0x3

    const/4 v13, 0x1

    move v14, v4

    :goto_2
    const/4 v4, 0x0

    goto/16 :goto_21

    :cond_1
    const-string v8, "\\s"

    invoke-virtual {v15, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    move-object/from16 v23, v2

    array-length v2, v8

    if-ge v2, v1, :cond_2

    goto :goto_1

    :cond_2
    const-string v2, "CPU"

    const/16 v24, 0x0

    aget-object v1, v8, v24

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "usage"

    move-object/from16 v24, v5

    const/4 v2, 0x1

    aget-object v5, v8, v2

    invoke-virtual {v1, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    add-int/lit8 v6, v6, 0x1

    const-string v0, "ago"

    invoke-virtual {v15, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v18, 0x1

    goto :goto_3

    :cond_3
    const-string v0, "later"

    invoke-virtual {v15, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v18, 0x0

    :cond_4
    :goto_3
    array-length v0, v8

    const/4 v1, 0x6

    if-lt v0, v1, :cond_5

    const/4 v0, 0x3

    aget-object v1, v8, v0

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x5

    aget-object v5, v8, v1

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    :try_start_0
    aget-object v4, v8, v0

    invoke-virtual {v4, v2, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v1, v8, v1

    invoke-virtual {v1, v2, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    nop

    const/4 v0, 0x0

    const/4 v4, 0x0

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_4
    array-length v1, v8

    const/16 v2, 0xc

    if-lt v1, v2, :cond_7

    const/4 v1, 0x7

    aget-object v2, v8, v1

    const-string v5, "("

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/16 v2, 0xb

    aget-object v2, v8, v2

    const-string v5, ")"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    sget-wide v25, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    const-wide/16 v27, 0x0

    cmp-long v2, v25, v27

    if-nez v2, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v1, v8, v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v12, 0x1

    invoke-virtual {v1, v12, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    aget-object v1, v8, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/util/e;->getDateMsInstance()Ljava/text/DateFormat;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    sput-wide v1, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v18, :cond_6

    move v12, v4

    int-to-long v4, v0

    add-long/2addr v1, v4

    :try_start_2
    sput-wide v1, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    goto :goto_5

    :cond_6
    move v12, v4

    int-to-long v4, v0

    sub-long/2addr v1, v4

    sput-wide v1, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_1
    move v12, v4

    :catchall_2
    sput-wide v27, Lcom/bytedance/crash/anr/c;->anrTimeFromAnrinfo:J

    goto :goto_5

    :cond_7
    move v12, v4

    :goto_5
    move v8, v7

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    move/from16 v0, v20

    move/from16 v1, v21

    move-object/from16 v5, v24

    const/4 v2, 0x3

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v13, 0x1

    move v14, v12

    goto/16 :goto_24

    :cond_8
    move-object/from16 v24, v5

    :cond_9
    const/4 v1, 0x1

    aget-object v2, v8, v1

    const-string v1, "TOTAL:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a

    const/4 v2, 0x2

    invoke-virtual {v15, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v2, 0x20

    if-eq v5, v2, :cond_a

    const/4 v2, 0x1

    goto :goto_6

    :cond_a
    const/4 v2, 0x0

    :goto_6
    const/4 v5, 0x0

    :goto_7
    aget-object v12, v8, v5

    move/from16 v26, v6

    const-string v6, "%"

    invoke-virtual {v12, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_c

    add-int/lit8 v5, v5, 0x1

    array-length v12, v8

    if-lt v5, v12, :cond_b

    goto :goto_8

    :cond_b
    move/from16 v6, v26

    goto :goto_7

    :cond_c
    :goto_8
    const/4 v12, 0x1

    add-int/2addr v5, v12

    array-length v12, v8

    if-lt v5, v12, :cond_d

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    move/from16 v15, v26

    const/4 v2, 0x3

    const/4 v13, 0x1

    move-object/from16 v26, v3

    move v14, v4

    move-object/from16 v3, v24

    const/4 v4, 0x0

    move/from16 v24, v7

    goto/16 :goto_21

    :cond_d
    if-eqz v1, :cond_e

    const/4 v0, 0x0

    const-string v12, "TOTAL"

    move/from16 v28, v7

    move/from16 v29, v9

    move-object v7, v12

    move-object/from16 v15, v23

    move-object v12, v0

    goto :goto_9

    :cond_e
    aget-object v12, v8, v5

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v27

    move/from16 v28, v7

    move/from16 v29, v9

    const/4 v7, 0x1

    add-int/lit8 v9, v27, -0x1

    const/4 v7, 0x0

    invoke-virtual {v12, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v7, v0

    const/4 v9, 0x1

    if-gt v7, v9, :cond_f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "err cmdLine: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "err"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    move/from16 v15, v26

    move/from16 v22, v29

    const/4 v2, 0x3

    const/4 v13, 0x1

    move-object/from16 v26, v3

    move v14, v4

    move-object/from16 v3, v24

    move/from16 v24, v28

    goto/16 :goto_2

    :cond_f
    const/4 v7, 0x0

    aget-object v12, v0, v7

    aget-object v0, v0, v9

    move-object v7, v0

    if-eqz v2, :cond_10

    move-object v15, v7

    goto :goto_9

    :cond_10
    move-object/from16 v15, v23

    :goto_9
    add-int/lit8 v5, v5, 0x1

    const/high16 v0, -0x40800000    # -1.0f

    move v0, v5

    move-object/from16 v31, v11

    const/high16 v5, -0x40800000    # -1.0f

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v23, -0x40800000    # -1.0f

    const/high16 v27, -0x40800000    # -1.0f

    const/high16 v30, -0x40800000    # -1.0f

    :goto_a
    array-length v11, v8

    if-ge v0, v11, :cond_19

    aget-object v11, v8, v0

    invoke-virtual {v11, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_11

    goto/16 :goto_e

    :cond_11
    add-int/lit8 v11, v0, 0x1

    move-object/from16 v32, v6

    array-length v6, v8

    if-lt v11, v6, :cond_12

    goto/16 :goto_e

    :cond_12
    :try_start_3
    aget-object v6, v8, v0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v33
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move/from16 v34, v14

    const/16 v22, 0x1

    add-int/lit8 v14, v33, -0x1

    move-object/from16 v33, v13

    const/4 v13, 0x0

    :try_start_4
    invoke-virtual {v6, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    aget-object v11, v8, v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v13

    sparse-switch v13, :sswitch_data_0

    goto :goto_b

    :sswitch_0
    const-string v13, "user"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    const/4 v11, 0x0

    goto :goto_c

    :sswitch_1
    const-string v13, "irq"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    const/4 v11, 0x3

    goto :goto_c

    :sswitch_2
    const-string v13, "kernel"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    const/4 v11, 0x1

    goto :goto_c

    :sswitch_3
    const-string v13, "iowait"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    const/4 v11, 0x2

    goto :goto_c

    :sswitch_4
    const-string v13, "softirq"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v11, :cond_13

    const/4 v11, 0x4

    goto :goto_c

    :cond_13
    :goto_b
    const/4 v11, -0x1

    :goto_c
    if-eqz v11, :cond_18

    const/4 v13, 0x1

    if-eq v11, v13, :cond_17

    const/4 v13, 0x2

    if-eq v11, v13, :cond_16

    const/4 v13, 0x3

    if-eq v11, v13, :cond_15

    const/4 v13, 0x4

    if-eq v11, v13, :cond_14

    goto :goto_d

    :cond_14
    move/from16 v27, v6

    goto :goto_d

    :cond_15
    move/from16 v23, v6

    goto :goto_d

    :cond_16
    move v5, v6

    goto :goto_d

    :cond_17
    move/from16 v30, v6

    goto :goto_d

    :cond_18
    move v9, v6

    goto :goto_d

    :catchall_3
    move-object/from16 v33, v13

    move/from16 v34, v14

    :catchall_4
    :goto_d
    add-int/lit8 v0, v0, 0x3

    move-object/from16 v6, v32

    move-object/from16 v13, v33

    move/from16 v14, v34

    goto/16 :goto_a

    :cond_19
    :goto_e
    move-object/from16 v33, v13

    move/from16 v34, v14

    :goto_f
    array-length v6, v8

    if-ge v0, v6, :cond_21

    add-int/lit8 v6, v0, 0x1

    array-length v11, v8

    if-lt v6, v11, :cond_1a

    goto :goto_13

    :cond_1a
    :try_start_5
    aget-object v11, v8, v6

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v13

    const v14, 0x62db5b9

    if-eq v13, v14, :cond_1c

    const v14, 0x63167b5

    if-eq v13, v14, :cond_1b

    goto :goto_10

    :cond_1b
    const-string v13, "minor"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1d

    const/4 v11, 0x0

    goto :goto_11

    :cond_1c
    const-string v13, "major"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1d

    const/4 v11, 0x1

    goto :goto_11

    :cond_1d
    :goto_10
    const/4 v11, -0x1

    :goto_11
    if-eqz v11, :cond_1f

    const/4 v13, 0x1

    if-eq v11, v13, :cond_1e

    goto :goto_12

    :cond_1e
    aget-object v0, v8, v0

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    long-to-float v0, v13

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_20

    move/from16 v21, v0

    goto :goto_12

    :cond_1f
    aget-object v0, v8, v0

    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    long-to-float v0, v13

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eqz v11, :cond_20

    move/from16 v20, v0

    goto :goto_12

    :catchall_5
    nop

    :cond_20
    :goto_12
    move v0, v6

    goto :goto_f

    :cond_21
    :goto_13
    if-eqz v1, :cond_24

    if-eqz v18, :cond_22

    int-to-long v11, v4

    move-object/from16 v0, p1

    move v1, v9

    move/from16 v2, v30

    move-object v13, v3

    move v3, v5

    move v14, v4

    move/from16 v4, v23

    move-object/from16 v8, v24

    move/from16 v5, v27

    move/from16 v9, v26

    move/from16 v6, v20

    move/from16 v24, v28

    move/from16 v7, v21

    move-object/from16 v35, v8

    move-object/from16 v26, v13

    move-object/from16 v28, v15

    move/from16 v22, v29

    const/4 v13, 0x1

    move v15, v9

    move-wide v8, v11

    invoke-virtual/range {v0 .. v9}, Lcom/bytedance/crash/anr/i;->onFindCpuTotalAgo(FFFFFFFJ)V

    goto/16 :goto_14

    :cond_22
    move v14, v4

    move-object/from16 v35, v24

    move/from16 v24, v28

    move/from16 v22, v29

    const/4 v13, 0x1

    move-object/from16 v28, v15

    move/from16 v15, v26

    move-object/from16 v26, v3

    if-ne v15, v13, :cond_23

    int-to-long v11, v14

    move-object/from16 v0, p1

    move v1, v9

    move/from16 v2, v30

    move v3, v5

    move/from16 v4, v23

    move/from16 v5, v27

    move/from16 v6, v20

    move/from16 v7, v21

    move-wide v8, v11

    invoke-virtual/range {v0 .. v9}, Lcom/bytedance/crash/anr/i;->onFindCpuTotalLater(FFFFFFFJ)V

    goto/16 :goto_14

    :cond_23
    const/4 v0, 0x2

    if-ne v15, v0, :cond_29

    int-to-long v11, v14

    move-object/from16 v0, p1

    move v1, v9

    move/from16 v2, v30

    move v3, v5

    move/from16 v4, v23

    move/from16 v5, v27

    move/from16 v6, v20

    move/from16 v7, v21

    move-wide v8, v11

    invoke-virtual/range {v0 .. v9}, Lcom/bytedance/crash/anr/i;->onFindCpuTotalLater2(FFFFFFFJ)V

    goto :goto_14

    :cond_24
    move v14, v4

    move-object/from16 v35, v24

    move/from16 v24, v28

    move/from16 v22, v29

    const/4 v13, 0x1

    move-object/from16 v28, v15

    move/from16 v15, v26

    move-object/from16 v26, v3

    if-eqz v18, :cond_25

    move/from16 v5, v30

    invoke-virtual {v10, v12, v7, v9, v5}, Lcom/bytedance/crash/anr/i;->onFindCpuAgo(Ljava/lang/String;Ljava/lang/String;FF)V

    goto :goto_14

    :cond_25
    move/from16 v5, v30

    if-ne v15, v13, :cond_27

    if-eqz v2, :cond_26

    invoke-virtual {v10, v12, v7, v9, v5}, Lcom/bytedance/crash/anr/i;->onFindCpuProcessLater(Ljava/lang/String;Ljava/lang/String;FF)V

    goto :goto_14

    :cond_26
    move-object/from16 v0, p1

    move-object v1, v12

    move-object/from16 v2, v28

    move-object v3, v7

    move v4, v9

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/anr/i;->onFindCpuThreadLater(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FF)V

    goto :goto_14

    :cond_27
    const/4 v0, 0x2

    if-ne v15, v0, :cond_29

    if-eqz v2, :cond_28

    invoke-virtual {v10, v12, v7, v9, v5}, Lcom/bytedance/crash/anr/i;->onFindCpuProcessLater2(Ljava/lang/String;Ljava/lang/String;FF)V

    goto :goto_14

    :cond_28
    move-object/from16 v0, p1

    move-object v1, v12

    move-object/from16 v2, v28

    move-object v3, v7

    move v4, v9

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/crash/anr/i;->onFindCpuThreadLater2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FF)V

    :cond_29
    :goto_14
    move v6, v15

    move/from16 v0, v20

    move/from16 v1, v21

    move/from16 v8, v24

    move-object/from16 v3, v26

    move-object/from16 v23, v28

    goto :goto_15

    :cond_2a
    move-object/from16 v23, v2

    move-object/from16 v26, v3

    move-object/from16 v35, v5

    move/from16 v24, v7

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    move-object v1, v15

    const/4 v13, 0x1

    move v14, v4

    move v15, v6

    goto/16 :goto_1e

    :cond_2b
    move-object/from16 v23, v2

    move-object/from16 v26, v3

    move-object/from16 v35, v5

    move/from16 v24, v7

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    move-object v1, v15

    const/4 v13, 0x1

    move v14, v4

    move v15, v6

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "appfreeze"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const-string v0, "AppFreeze"

    invoke-virtual {v10, v0}, Lcom/bytedance/crash/anr/i;->onFindReason(Ljava/lang/String;)V

    const/16 v8, 0xa

    move v6, v15

    move/from16 v0, v20

    move/from16 v1, v21

    move-object/from16 v3, v26

    :goto_15
    move-object/from16 v5, v35

    const/4 v2, 0x3

    const/4 v4, 0x0

    goto/16 :goto_23

    :cond_2c
    const-string v3, "shortmsg"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "reason:"

    if-eqz v3, :cond_2d

    const/4 v8, 0x0

    goto :goto_16

    :cond_2d
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_45

    const/4 v8, 0x1

    :goto_16
    const-string v3, "input dispatch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_35

    const-string v3, "keyDispatchingTimedOut"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2e

    goto/16 :goto_18

    :cond_2e
    const-string v3, "broadcast of intent"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "null"

    if-eqz v3, :cond_30

    const-string v2, "Broadcast of Intent"

    move-object/from16 v3, v35

    :try_start_6
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_40

    const-string/jumbo v4, "{"

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v13

    const-string/jumbo v5, "}"

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    if-le v5, v13, :cond_2f

    array-length v5, v4

    sub-int/2addr v5, v13

    aget-object v3, v4, v5

    :cond_2f
    invoke-virtual {v10, v3}, Lcom/bytedance/crash/anr/i;->onFindTag(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto/16 :goto_1c

    :catchall_6
    nop

    goto/16 :goto_1c

    :cond_30
    move-object/from16 v3, v35

    const-string v5, "executing service"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_33

    :try_start_7
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    const-string v2, "service "

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x8

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :try_start_8
    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    if-le v4, v13, :cond_31

    array-length v4, v3

    sub-int/2addr v4, v13

    aget-object v2, v3, v4

    :cond_31
    invoke-virtual {v10, v2}, Lcom/bytedance/crash/anr/i;->onFindTag(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_17

    :catchall_7
    nop

    goto :goto_17

    :catchall_8
    nop

    :cond_32
    move-object v2, v3

    :goto_17
    move-object/from16 v36, v5

    move-object v5, v2

    move-object/from16 v2, v36

    goto/16 :goto_1d

    :cond_33
    const-string v4, "service.startforeground"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_34

    const-string v2, "not call Service.startForeground"

    goto/16 :goto_1c

    :cond_34
    move-object v5, v3

    move-object/from16 v2, v16

    goto/16 :goto_1d

    :cond_35
    :goto_18
    move-object/from16 v3, v35

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "Input dispatching timed out"

    if-eqz v4, :cond_3f

    const-string v4, "no window has focus but there is a focused application"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3d

    const-string v4, "does not have a focused window"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_36

    goto :goto_19

    :cond_36
    const-string/jumbo v4, "waiting to send non-key event because the touched window has not finished"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_37

    const-string v17, "non-key event not finished"

    goto :goto_1a

    :cond_37
    const-string/jumbo v4, "waiting to send key event because the focused window has not finished"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_38

    const-string v17, "key event not finished"

    goto :goto_1a

    :cond_38
    const-string/jumbo v4, "window is paused"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_39

    goto :goto_1b

    :cond_39
    const-string/jumbo v4, "window\u2019s input channel is not registered"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3a

    const-string v17, "input channel not registered"

    goto :goto_1a

    :cond_3a
    const-string/jumbo v4, "window\u2019s input connection is"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3b

    const-string/jumbo v17, "window being removed"

    goto :goto_1a

    :cond_3b
    const-string/jumbo v4, "window\u2019s input channel is full"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3c

    const-string v17, "input channel is full"

    goto :goto_1a

    :cond_3c
    const-string v4, "is not responding. waited"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3e

    const-string v17, "activity is not responding"

    goto :goto_1a

    :cond_3d
    :goto_19
    const-string v17, "no focused window"

    :cond_3e
    :goto_1a
    move-object/from16 v4, v17

    :goto_1b
    invoke-virtual {v10, v4}, Lcom/bytedance/crash/anr/i;->onFindInputTimeoutType(Ljava/lang/String;)V

    move-object/from16 v17, v4

    :cond_3f
    move-object v2, v5

    :cond_40
    :goto_1c
    move-object v5, v3

    :goto_1d
    invoke-virtual {v10, v2}, Lcom/bytedance/crash/anr/i;->onFindReason(Ljava/lang/String;)V

    if-eqz v8, :cond_41

    move v6, v15

    move/from16 v0, v20

    move/from16 v1, v21

    move-object/from16 v3, v26

    const/4 v2, 0x3

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x2

    goto/16 :goto_24

    :cond_41
    :goto_1e
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Load:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-virtual {v1, v2, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x3

    if-ne v2, v1, :cond_43

    const/4 v1, 0x0

    :goto_1f
    array-length v3, v0

    if-ge v1, v3, :cond_42

    aget-object v3, v0, v1

    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    aput v3, v33, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_42
    const/4 v4, 0x0

    aget v0, v33, v4

    aget v1, v33, v13

    const/4 v3, 0x2

    aget v3, v33, v3

    invoke-virtual {v10, v0, v1, v3}, Lcom/bytedance/crash/anr/i;->onFindLoad(FFF)V

    goto :goto_20

    :cond_43
    const/4 v4, 0x0

    :goto_20
    move v6, v15

    move/from16 v0, v20

    move/from16 v1, v21

    move-object/from16 v3, v26

    const/4 v7, 0x4

    const/4 v8, 0x3

    goto/16 :goto_24

    :cond_44
    const/4 v2, 0x3

    const/4 v4, 0x0

    goto/16 :goto_22

    :cond_45
    move-object/from16 v3, v35

    const/4 v2, 0x3

    goto/16 :goto_2

    :cond_46
    move/from16 v20, v0

    move/from16 v21, v1

    move-object/from16 v23, v2

    move-object/from16 v26, v3

    move-object v3, v5

    move/from16 v24, v7

    move/from16 v22, v9

    move-object/from16 v31, v11

    move-object/from16 v33, v13

    move/from16 v34, v14

    move-object v1, v15

    const/4 v2, 0x3

    const/4 v13, 0x1

    move v14, v4

    move v15, v6

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_47

    invoke-virtual {v0, v1, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/bytedance/crash/anr/i;->onFindTag(Ljava/lang/String;)V

    move-object v5, v0

    move v6, v15

    move/from16 v0, v20

    move/from16 v1, v21

    move-object/from16 v3, v26

    const/4 v7, 0x4

    const/4 v8, 0x1

    goto :goto_24

    :cond_47
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "processName:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_48

    invoke-virtual {v0, v1, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v5, v3

    move v6, v15

    move/from16 v1, v21

    move/from16 v8, v24

    const/4 v7, 0x4

    move-object v3, v0

    move/from16 v0, v20

    goto :goto_24

    :cond_48
    :goto_21
    move-object v5, v3

    :goto_22
    move v6, v15

    move/from16 v0, v20

    move/from16 v1, v21

    move/from16 v8, v24

    move-object/from16 v3, v26

    :goto_23
    const/4 v7, 0x4

    :goto_24
    if-lt v8, v7, :cond_49

    goto :goto_26

    :cond_49
    move v7, v8

    :goto_25
    add-int/lit8 v9, v22, 0x1

    move v4, v14

    move-object/from16 v2, v23

    move-object/from16 v11, v31

    move-object/from16 v13, v33

    move/from16 v14, v34

    const/4 v8, 0x1

    const/4 v12, 0x3

    goto/16 :goto_0

    :cond_4a
    :goto_26
    invoke-virtual/range {p1 .. p1}, Lcom/bytedance/crash/anr/i;->endFindAnrInfo()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7955c402 -> :sswitch_4
        -0x467f6465 -> :sswitch_3
        -0x43a4b3c3 -> :sswitch_2
        0x19868 -> :sswitch_1
        0x36ebcb -> :sswitch_0
    .end sparse-switch

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method private e()Z
    .locals 7

    const-string v0, "test9876"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v2}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1

    return v1

    :cond_1
    iget-object v2, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v2}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    const-string v0, "test_once"

    invoke-static {v0}, Lcom/bytedance/crash/anr/f;->testAnrInfo(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    return v0

    :catchall_0
    :cond_2
    return v1
.end method

.method public static getCrashTimeRange(J)Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v0

    sub-long/2addr p0, v0

    const-wide/16 v0, 0x7530

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    const-string p0, "0 - 30s"

    return-object p0

    :cond_0
    const-wide/32 v0, 0xea60

    cmp-long v2, p0, v0

    if-gez v2, :cond_1

    const-string p0, "30s - 1min"

    return-object p0

    :cond_1
    const-wide/32 v0, 0x1d4c0

    cmp-long v2, p0, v0

    if-gez v2, :cond_2

    const-string p0, "1min - 2min"

    return-object p0

    :cond_2
    const-wide/32 v0, 0x493e0

    cmp-long v2, p0, v0

    if-gez v2, :cond_3

    const-string p0, "2min - 5min"

    return-object p0

    :cond_3
    const-wide/32 v0, 0x927c0

    cmp-long v2, p0, v0

    if-gez v2, :cond_4

    const-string p0, "5min - 10min"

    return-object p0

    :cond_4
    const-wide/32 v0, 0x1b7740

    cmp-long v2, p0, v0

    if-gez v2, :cond_5

    const-string p0, "10min - 30min"

    return-object p0

    :cond_5
    const-wide/32 v0, 0x36ee80

    cmp-long v2, p0, v0

    if-gez v2, :cond_6

    const-string p0, "30min - 1h"

    return-object p0

    :cond_6
    const-string p0, "1h - "

    return-object p0
.end method

.method public static getHistoryMsgCostAvg(Lorg/json/JSONArray;)[J
    .locals 10

    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v4, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_2

    invoke-virtual {p0, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "type"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0x8

    if-ne v8, v9, :cond_1

    invoke-virtual {p0, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "cpuDuration"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v1, v8

    invoke-virtual {p0, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "duration"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    int-to-long v8, v8

    add-long/2addr v4, v8

    add-int/lit8 v7, v7, 0x1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    if-lez v7, :cond_3

    int-to-long v6, v7

    div-long/2addr v1, v6

    aput-wide v1, v0, v3

    div-long/2addr v4, v6

    const/4 p0, 0x1

    aput-wide v4, v0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-object v0

    nop

    :array_0
    .array-data 8
        0x0
        0x0
    .end array-data
.end method

.method public static parseTraceInfo(Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Landroid/util/Pair;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Lcom/bytedance/crash/anr/i;",
            "Z)",
            "Landroid/util/Pair<",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v0, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const/4 v4, 0x0

    move-object v6, v0

    move-object v7, v6

    const/4 v5, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_e

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-static {v3, v6, v1, p1, p2}, Lcom/bytedance/crash/anr/c;->a(Lorg/json/JSONArray;Ljava/lang/String;Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_1

    move-object v7, v6

    :cond_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_2

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    :cond_2
    move-object v6, v0

    goto/16 :goto_4

    :cond_3
    const/4 v9, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v9, :cond_7

    goto/16 :goto_4

    :cond_4
    const-string v10, "DALVIK THREADS"

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    const-string v10, "suspend"

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    const-string v10, "\""

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :cond_6
    :goto_1
    const/4 v5, 0x1

    :cond_7
    const-string v10, " prio="

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-static {v3, v6, v1, p1, p2}, Lcom/bytedance/crash/anr/c;->a(Lorg/json/JSONArray;Ljava/lang/String;Lorg/json/JSONArray;Lcom/bytedance/crash/anr/i;Z)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_8

    move-object v7, v6

    :cond_8
    const/16 v6, 0x22

    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->indexOf(II)I

    move-result v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    if-eqz p2, :cond_a

    const-string v11, "main"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    goto :goto_2

    :cond_9
    move-object v6, v10

    goto :goto_3

    :cond_a
    :goto_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "  ("

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x2

    invoke-virtual {v8, v6, v10}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    add-int/2addr v6, v9

    invoke-virtual {v8, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " )"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-lez v9, :cond_b

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    :cond_b
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :cond_c
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :cond_d
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_e
    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lcom/bytedance/crash/anr/i;->endFindTraceInfo()V

    :cond_f
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_10

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "thread_all_count"

    invoke-static {v0, p1, p0}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "thread_stacks"

    invoke-static {v0, p0, v1}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    int-to-long p0, p0

    sput-wide p0, Lcom/bytedance/crash/anr/c;->mTmpThreadCount:J

    :cond_10
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v7, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method


# virtual methods
.method public buildAndSendData(Lorg/json/JSONArray;J)Z
    .locals 16

    move-object/from16 v7, p0

    invoke-static {}, Lcom/bytedance/crash/anr/d;->noRun()Z

    move-result v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    move-object/from16 v1, p0

    move-wide v2, v8

    move-object/from16 v4, p1

    move-wide/from16 v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/anr/c;->a(JLorg/json/JSONArray;J)Z

    move-result v1

    iget-object v2, v7, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/bytedance/crash/anr/f;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "normal"

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    if-eqz v1, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    const-wide/32 v10, 0x88b8

    const/4 v12, 0x0

    if-nez v1, :cond_2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v12

    const/4 v13, 0x0

    goto :goto_6

    :cond_2
    :goto_1
    iget-object v1, v7, Lcom/bytedance/crash/anr/c;->i:Ljava/lang/Object;

    monitor-enter v1

    if-nez v5, :cond_3

    const/4 v13, 0x1

    goto :goto_2

    :cond_3
    const/4 v13, 0x0

    :goto_2
    :try_start_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    iget-object v1, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-boolean v1, v1, Lcom/bytedance/crash/anr/c$a;->k:Z

    if-eqz v1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    move-object/from16 p2, v4

    iget-wide v3, v7, Lcom/bytedance/crash/anr/c;->f:J

    sub-long/2addr v14, v3

    cmp-long v1, v14, v10

    if-gtz v1, :cond_7

    if-eqz v5, :cond_4

    const-string v1, "trace_only"

    goto :goto_3

    :cond_4
    const-string v1, "trace_last"

    :goto_3
    move-object v4, v1

    if-eqz v5, :cond_5

    const-string v1, "found foreground ANR signal"

    goto :goto_4

    :cond_5
    const-string v1, "found ANR with signal"

    :goto_4
    invoke-static {v1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    move-object/from16 p2, v4

    :cond_7
    iget-object v1, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-boolean v1, v1, Lcom/bytedance/crash/anr/c$a;->k:Z

    if-eqz v1, :cond_8

    iget-object v1, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-virtual {v1}, Lcom/bytedance/crash/anr/c$a;->a()V

    :cond_8
    invoke-direct {v7, v8, v9, v12}, Lcom/bytedance/crash/anr/c;->a(JLorg/json/JSONArray;)V

    const-string v1, "found ANR without signal"

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    move-object/from16 v4, p2

    :goto_5
    iget-object v1, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    if-nez v5, :cond_9

    new-instance v3, Lcom/bytedance/crash/anr/c$a;

    invoke-direct {v3, v7}, Lcom/bytedance/crash/anr/c$a;-><init>(Lcom/bytedance/crash/anr/c;)V

    iput-object v3, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    :cond_9
    :goto_6
    if-nez v5, :cond_c

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object v0, v0, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    if-eqz v0, :cond_a

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, v7, Lcom/bytedance/crash/anr/c;->f:J

    sub-long/2addr v0, v2

    cmp-long v2, v0, v10

    if-lez v2, :cond_a

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/c$a;->a()V

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/i;->a()V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/anr/c;->c()V

    return v6

    :cond_a
    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    iget-object v0, v0, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    if-eqz v0, :cond_b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, v7, Lcom/bytedance/crash/anr/c;->f:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v4, v0, v2

    if-lez v4, :cond_b

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->getResendSigquit()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/anr/c;->b()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    :cond_b
    return v6

    :cond_c
    if-eqz v1, :cond_1c

    :try_start_1
    iget-object v3, v1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    const-string v10, "pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v11

    invoke-virtual {v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v3, v1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    const-string v10, "package"

    iget-object v11, v7, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, v1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    const-string v10, "is_remote_process"

    invoke-virtual {v3, v10, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v3, v1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    const-string v10, "is_new_stack"

    const/16 v11, 0xa

    invoke-virtual {v3, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v3, Lcom/bytedance/crash/entity/b;

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    invoke-direct {v3, v10}, Lcom/bytedance/crash/entity/b;-><init>(Lorg/json/JSONObject;)V

    const-string v10, "data"

    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    invoke-virtual {v11}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "is_anr"

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v3, v10, v14}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "anrType"

    invoke-virtual {v3, v10, v4}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "history_message"

    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->g:Lorg/json/JSONArray;

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "current_message"

    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->b:Lorg/json/JSONObject;

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "pending_messages"

    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->f:Lorg/json/JSONArray;

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "anr_time"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "crash_time"

    iget-wide v14, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "crash_time_readable"

    iget-wide v14, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    invoke-direct {v7, v14, v15}, Lcom/bytedance/crash/anr/c;->b(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v10, v1, Lcom/bytedance/crash/anr/c$a;->h:Lorg/json/JSONObject;

    invoke-virtual {v3, v10}, Lcom/bytedance/crash/entity/b;->expandCustom(Lorg/json/JSONObject;)V

    const-string v10, "anr_info"

    if-eqz v5, :cond_d

    const-string v11, "invalid"

    goto :goto_7

    :cond_d
    move-object v11, v2

    :goto_7
    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "all_thread_stacks"

    if-nez v5, :cond_f

    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;

    if-eqz v11, :cond_e

    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;

    invoke-virtual {v11}, Lorg/json/JSONObject;->length()I

    move-result v11

    if-nez v11, :cond_f

    :cond_e
    invoke-static {v12}, Lcom/bytedance/crash/util/ae;->getAllStackTraces(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    goto :goto_8

    :cond_f
    iget-object v11, v1, Lcom/bytedance/crash/anr/c$a;->d:Lorg/json/JSONObject;

    :goto_8
    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/d;->getInstance()Lcom/bytedance/crash/runtime/assembly/d;

    move-result-object v10

    sget-object v11, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-virtual {v10, v11, v3}, Lcom/bytedance/crash/runtime/assembly/d;->assemblyCrash(Lcom/bytedance/crash/CrashType;Lcom/bytedance/crash/entity/b;)Lcom/bytedance/crash/entity/b;

    move-result-object v3

    const-string v10, "is_background"

    iget-boolean v11, v1, Lcom/bytedance/crash/anr/c$a;->i:Z

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "logcat"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "has_dump"

    const-string v11, "true"

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v10, "npth_trace_cost"

    iget-wide v11, v1, Lcom/bytedance/crash/anr/c$a;->j:J

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    iget-wide v10, v7, Lcom/bytedance/crash/anr/c;->k:J

    const-wide/16 v14, 0x0

    cmp-long v12, v10, v14

    if-lez v12, :cond_10

    const-string v12, "last_anr_interval"

    sub-long/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v12, v8}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_9

    :cond_10
    const-string v8, "last_anr_interval"

    const-string v9, "none"

    invoke-virtual {v3, v8, v9}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    :goto_9
    const-string v8, "crash_uuid"

    iget-wide v9, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    sget-object v11, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {v9, v10, v11, v6, v6}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v8, "jiffy"

    invoke-static {}, Lcom/bytedance/crash/runtime/o$a;->getJiffyMills()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "filters"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_11

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "filters"

    invoke-virtual {v3, v9, v8}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_11
    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v9}, Lcom/bytedance/crash/entity/e;->expandFilter(Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    const-string v9, "anrType"

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "crash_length"

    iget-wide v9, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    invoke-static {v9, v10}, Lcom/bytedance/crash/anr/c;->getCrashTimeRange(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "disable_looper_monitor"

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableLooperMonitor()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "sdk_version"

    const-string v9, "3.1.6-rc.68-g.oversea"

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "memory_leak"

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->isMemoryLeak()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "fd_leak"

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->isFdLeak()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "threads_leak"

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->isThreadLeak()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "is_64_devices"

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->is64BitDevice()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "is_64_runtime"

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v9

    invoke-virtual {v9}, Lcom/bytedance/crash/util/NativeTools;->is64BitRuntime()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "is_x86_devices"

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->isX86Device()Z

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "is_root"

    invoke-static {}, Lcom/bytedance/crash/nativecrash/e;->checkRoot()Z

    move-result v9

    if-eqz v9, :cond_12

    const-string v9, "true"

    goto :goto_a

    :cond_12
    const-string v9, "false"

    :goto_a
    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "anr_no_run"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "crash_after_crash"

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->hasCrash()Z

    move-result v4

    if-eqz v4, :cond_13

    const-string v4, "true"

    goto :goto_b

    :cond_13
    const-string v4, "false"

    :goto_b
    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "from_file"

    invoke-static {}, Lcom/bytedance/crash/anr/f;->isLastAnrFromFile()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "has_dump"

    const-string v4, "true"

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "from_kill"

    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "last_resume_activity"

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/crash/runtime/assembly/a;->getLastResumeActivity()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "start_uuid"

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "npth_trace_cost"

    iget-wide v9, v1, Lcom/bytedance/crash/anr/c$a;->j:J

    invoke-direct {v7, v9, v10}, Lcom/bytedance/crash/anr/c;->c(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v5, :cond_14

    :try_start_3
    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-static {v2, v0}, Lcom/bytedance/crash/anr/c;->doParseAnrInfo(Ljava/lang/String;Lcom/bytedance/crash/anr/i;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_c

    :catchall_0
    move-exception v0

    :try_start_4
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v4

    const-string v9, "NPTH_CATCH"

    invoke-virtual {v4, v9, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c

    :cond_14
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/anr/c;->d()Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "aid"

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v4

    const-string v9, "aid"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getHeader()Lcom/bytedance/crash/entity/Header;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/entity/Header;->getHeaderJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "aid"

    const/16 v9, 0x7da

    invoke-virtual {v0, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_15
    :goto_c
    const-string v0, "use_time"

    iget-wide v9, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v11

    sub-long/2addr v9, v11

    const-wide/16 v11, 0x3e8

    div-long/2addr v9, v11

    invoke-virtual {v3, v0, v9, v10}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v0, "dstate_count"

    sget-wide v9, Lcom/bytedance/crash/anr/c;->mTmpDstateCount:J

    invoke-virtual {v3, v0, v9, v10}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v0, "thread_all_count"

    sget-wide v9, Lcom/bytedance/crash/anr/c;->mTmpThreadCount:J

    invoke-virtual {v3, v0, v9, v10}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    iget-object v0, v1, Lcom/bytedance/crash/anr/c$a;->g:Lorg/json/JSONArray;

    invoke-static {v0}, Lcom/bytedance/crash/anr/c;->getHistoryMsgCostAvg(Lorg/json/JSONArray;)[J

    move-result-object v0

    const-string v4, "history_message_cpu_avg"

    aget-wide v9, v0, v6

    invoke-virtual {v3, v4, v9, v10}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    const-string v4, "history_message_wall_avg"

    const/4 v9, 0x1

    aget-wide v9, v0, v9

    invoke-virtual {v3, v4, v9, v10}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;J)Lcom/bytedance/crash/entity/b;

    iget-object v0, v1, Lcom/bytedance/crash/anr/c$a;->h:Lorg/json/JSONObject;

    const-string v4, "sys_memory_info"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :try_start_5
    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "features_num"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v4

    const-string v9, "features_str"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v0, :cond_16

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "features_num"

    invoke-virtual {v3, v9, v0}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_16
    if-nez v4, :cond_17

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "features_str"

    invoke-virtual {v3, v9, v4}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_17
    if-eqz v5, :cond_18

    iget-object v2, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v2, v8}, Lcom/bytedance/crash/anr/i;->a(Lorg/json/JSONObject;)V

    iget-object v2, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v2, v0}, Lcom/bytedance/crash/anr/i;->c(Lorg/json/JSONObject;)V

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v0, v4}, Lcom/bytedance/crash/anr/i;->b(Lorg/json/JSONObject;)V

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/crash/anr/i;->d(Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/crash/upload/g;->getJavaUploadUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    iget-object v4, v7, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    iget-wide v8, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    sget-object v1, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    invoke-static {v8, v9, v1, v6, v6}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, v7, Lcom/bytedance/crash/anr/c;->g:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {}, Lcom/bytedance/crash/upload/g;->isCrashEncrypt()Z

    move-result v4

    invoke-static {v2, v1, v0, v3, v4}, Lcom/bytedance/crash/util/m;->writeCrashFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Z)Ljava/lang/String;

    goto/16 :goto_d

    :cond_18
    iget-object v5, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v5}, Lcom/bytedance/crash/anr/i;->endAll()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    iput-wide v9, v7, Lcom/bytedance/crash/anr/c;->k:J

    const-string v5, "top_cpu_process_name"

    iget-object v9, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v9}, Lcom/bytedance/crash/anr/i;->getTopProcessName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v5, v9}, Lcom/bytedance/crash/entity/b;->addFeature(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    const-string v5, "anr_atribute"

    iget-object v9, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v9}, Lcom/bytedance/crash/anr/i;->b()Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v3, v5, v9}, Lcom/bytedance/crash/entity/b;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v5, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v5, v8}, Lcom/bytedance/crash/anr/i;->a(Lorg/json/JSONObject;)V

    iget-object v5, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v5, v0}, Lcom/bytedance/crash/anr/i;->c(Lorg/json/JSONObject;)V

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v0, v4}, Lcom/bytedance/crash/anr/i;->b(Lorg/json/JSONObject;)V

    iget-object v0, v7, Lcom/bytedance/crash/anr/c;->j:Lcom/bytedance/crash/anr/i;

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/bytedance/crash/anr/i;->d(Lorg/json/JSONObject;)V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/anr/c;->c()V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableForceAnrBlock()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-static {}, Lcom/bytedance/apm/block/j;->notifyANR()V

    :cond_19
    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/alog/a;->flushData()V

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v0

    iget-wide v4, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    iget-object v9, v7, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v9}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v4, v5, v9}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-string v4, "alogFiles"

    invoke-virtual {v3, v4, v0}, Lcom/bytedance/crash/entity/b;->addCustomLong(Ljava/lang/String;Ljava/util/List;)Lcom/bytedance/crash/entity/b;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :try_start_6
    iget-object v4, v7, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/i;->dumpAnrTrace(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v9, 0x400

    cmp-long v11, v4, v9

    if-lez v11, :cond_1a

    const-string v4, "has_system_traces"

    const-string v5, "true"

    invoke-virtual {v3, v4, v5}, Lcom/bytedance/crash/entity/b;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    :cond_1a
    :try_start_7
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsLeakFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsRoutineFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/bytedance/crash/nativecrash/g;->getLeakThreads(Ljava/io/File;Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v4

    const-string v5, "leak_threads_count"

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v5, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_1b

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/util/u;->getNativeCrashThreadsLeakResultFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5, v4, v6}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Lorg/json/JSONArray;Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    :cond_1b
    :try_start_8
    iget-object v4, v7, Lcom/bytedance/crash/anr/c;->d:Landroid/content/Context;

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/bytedance/crash/util/u;->getNativeCrashFdsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/bytedance/crash/util/k;->changeContentOfFDsFile(Ljava/io/File;Ljava/io/File;)V

    iget-object v4, v1, Lcom/bytedance/crash/anr/c$a;->a:Lorg/json/JSONObject;

    const-string v5, "mainStackFromTrace"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/entity/c;->onAnr(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    invoke-static {v2}, Lcom/bytedance/crash/anr/c;->a(Ljava/lang/String;)V

    iget-wide v5, v1, Lcom/bytedance/crash/anr/c$a;->e:J

    invoke-virtual {v3}, Lcom/bytedance/crash/entity/b;->getJson()Lorg/json/JSONObject;

    move-result-object v2

    new-instance v3, Lcom/bytedance/crash/anr/c$1;

    invoke-direct {v3, v7, v5, v6, v0}, Lcom/bytedance/crash/anr/c$1;-><init>(Lcom/bytedance/crash/anr/c;JLjava/util/List;)V

    invoke-static {v2, v4, v3}, Lcom/bytedance/crash/upload/e;->upload(Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/bytedance/crash/entity/a$a;)Z

    invoke-static {v1}, Lcom/bytedance/crash/anr/j;->a(Lcom/bytedance/crash/anr/c$a;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_d

    :catchall_4
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1c
    :goto_d
    return v13

    :catchall_5
    move-exception v0

    :try_start_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    throw v0
.end method

.method public checkSignalFileExist()V
    .locals 4

    invoke-direct {p0}, Lcom/bytedance/crash/anr/c;->b()Ljava/io/File;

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

    iput v2, p0, Lcom/bytedance/crash/anr/c;->m:I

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

.method public doSignalTrace()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/anr/f;->onSignal()V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->getResendSigquit()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/crash/anr/c;->b()Ljava/io/File;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/crash/anr/c;->m:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->l:Lcom/bytedance/crash/anr/c$a;

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/c$a;->a()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/bytedance/crash/anr/c;->a(J)V

    return-void
.end method

.method public endMonitorAnr()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/anr/c;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/crash/anr/c;->e:Z

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->c:Lcom/bytedance/crash/anr/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/e;->stop()V

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/anr/m;->stopMainLooperMonitor()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/crash/anr/c;->c:Lcom/bytedance/crash/anr/e;

    return-void
.end method

.method public restartAnrWhenCrash()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/anr/c;->c:Lcom/bytedance/crash/anr/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/crash/anr/e;->rePostWhenCrash()V

    :cond_0
    return-void
.end method

.method public startCheck(Lorg/json/JSONArray;J)V
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-class v1, Lcom/bytedance/crash/anr/c;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :catchall_0
    :goto_0
    :try_start_1
    sget-boolean v2, Lcom/bytedance/crash/anr/c;->p:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v2, :cond_0

    :try_start_2
    const-class v2, Lcom/bytedance/crash/anr/c;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :try_start_3
    sput-boolean v2, Lcom/bytedance/crash/anr/c;->p:Z

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/crash/anr/c;->buildAndSendData(Lorg/json/JSONArray;J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const-class p1, Lcom/bytedance/crash/anr/c;

    monitor-enter p1

    :try_start_5
    sput-boolean v0, Lcom/bytedance/crash/anr/c;->p:Z

    const-class p2, Lcom/bytedance/crash/anr/c;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    goto :goto_1

    :catchall_1
    move-exception p2

    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p2

    :catchall_2
    move-exception p1

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object p2

    const-string p3, "NPTH_CATCH"

    invoke-virtual {p2, p3, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    const-class p1, Lcom/bytedance/crash/anr/c;

    monitor-enter p1

    :try_start_9
    sput-boolean v0, Lcom/bytedance/crash/anr/c;->p:Z

    const-class p2, Lcom/bytedance/crash/anr/c;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    :goto_1
    return-void

    :catchall_4
    move-exception p2

    monitor-exit p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    throw p2

    :catchall_5
    move-exception p1

    const-class p2, Lcom/bytedance/crash/anr/c;

    monitor-enter p2

    :try_start_a
    sput-boolean v0, Lcom/bytedance/crash/anr/c;->p:Z

    const-class p3, Lcom/bytedance/crash/anr/c;

    invoke-virtual {p3}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    throw p1

    :catchall_6
    move-exception p1

    :try_start_b
    monitor-exit p2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public startMonitorAnr()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/anr/c;->e:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/bytedance/crash/anr/e;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/anr/e;-><init>(Lcom/bytedance/crash/anr/c;)V

    iput-object v0, p0, Lcom/bytedance/crash/anr/c;->c:Lcom/bytedance/crash/anr/e;

    invoke-static {}, Lcom/bytedance/crash/anr/m;->restartLooperMonitor()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/crash/anr/c;->f:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/anr/c;->e:Z

    return-void
.end method
