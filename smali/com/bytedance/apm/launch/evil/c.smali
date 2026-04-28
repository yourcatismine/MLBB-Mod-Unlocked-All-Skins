.class public Lcom/bytedance/apm/launch/evil/c;
.super Ljava/lang/Object;
.source "LaunchLockDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/launch/evil/c$a;
    }
.end annotation


# static fields
.field public static final LAUNCH_LOCK_WITH_OWNER_KEY:Ljava/lang/String; = "is_launch_lock"

.field public static final ONE_MIN_TAG:Ljava/lang/String; = "is_launch_lock_one_min"

.field private static final a:Ljava/lang/String; = "&#&"

.field private static final b:Ljava/lang/String; = "raw_dump_info"

.field private static volatile c:Z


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

.method static synthetic a(Lcom/bytedance/apm/launch/evil/c$a;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/bytedance/apm/launch/evil/c;->b(Lcom/bytedance/apm/launch/evil/c$a;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/launch/evil/c;->c:Z

    return v0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/launch/evil/c;->c:Z

    return p0
.end method

.method public static advanceReportOneMinLockData()V
    .locals 3

    sget-boolean v0, Lcom/bytedance/apm/launch/evil/c;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/launch/evil/c;->c:Z

    new-instance v1, Lcom/bytedance/apm/launch/evil/c$1;

    invoke-direct {v1}, Lcom/bytedance/apm/launch/evil/c$1;-><init>()V

    const-string v2, "is_launch_lock_one_min"

    invoke-static {v1, v0, v2}, Lcom/bytedance/apm/launch/evil/c;->reportLockInfo(Lcom/bytedance/apm/trace/f$a;ZLjava/lang/String;)V

    return-void
.end method

.method private static b(Lcom/bytedance/apm/launch/evil/c$a;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 10

    const-string v0, "stack"

    const-string v1, "\n"

    const-string v2, "-Owner Stack: \n-at "

    const-string v3, "ms\n-Block Stack \nat "

    const-string v4, "LockInfo:\n-Lock Time "

    invoke-virtual {p0}, Lcom/bytedance/apm/launch/evil/c$a;->a()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_0

    return-object v6

    :cond_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v7, "timestamp"

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->b(Lcom/bytedance/apm/launch/evil/c$a;)J

    move-result-wide v8

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "crash_time"

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->b(Lcom/bytedance/apm/launch/evil/c$a;)J

    move-result-wide v8

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "is_main_process"

    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v7, "process_name"

    invoke-static {}, Lcom/bytedance/apm/c;->getCurrentProcessName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "block_duration"

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->a(Lcom/bytedance/apm/launch/evil/c$a;)J

    move-result-wide v8

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "raw_dump_info"

    invoke-virtual {v5, v7, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->a(Lcom/bytedance/apm/launch/evil/c$a;)J

    move-result-wide v7

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->c(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->d(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->d(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\t"

    const-string v7, ""

    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v3, "-Owner Thread: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->e(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->f(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->f(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/bytedance/apm/launch/evil/c$a;->f(Lcom/bytedance/apm/launch/evil/c$a;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "event_type"

    const-string p1, "lag"

    invoke-virtual {v5, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {}, Lcom/bytedance/apm6/perf/base/e;->getInstance()Lcom/bytedance/apm6/perf/base/e;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bytedance/apm6/perf/base/e;->getPerfFiltersJson()Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "block_stack_type"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "true"

    invoke-virtual {p0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "filters"

    invoke-virtual {v5, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return-object v6
.end method

.method public static reportLockInfo(Lcom/bytedance/apm/trace/f$a;ZLjava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/o;->closeLockStackFetch()V

    :cond_0
    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm/launch/evil/c$3;

    invoke-direct {v0, p2, p0}, Lcom/bytedance/apm/launch/evil/c$3;-><init>(Ljava/lang/String;Lcom/bytedance/apm/trace/f$a;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/monitor/collector/o;->dumpLockInfo(Lcom/bytedance/monitor/collector/o$b;)V

    return-void
.end method

.method public static reportLockInfoAfterOneMin()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/b;->getMonitorConfig()Lcom/bytedance/apm/trace/b$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/trace/b$a;->isDetectOneMinLock()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/bytedance/apm/internal/a;->getSwitch(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/thread/a;->getDefaultMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/launch/evil/c$2;

    invoke-direct {v1}, Lcom/bytedance/apm/launch/evil/c$2;-><init>()V

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
