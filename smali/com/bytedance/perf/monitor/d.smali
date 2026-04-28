.class public Lcom/bytedance/perf/monitor/d;
.super Lcom/bytedance/apm/block/a;
.source "EvilMethodTracer.java"

# interfaces
.implements Lcom/bytedance/apm/block/e;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/perf/monitor/d$a;
    }
.end annotation


# static fields
.field public static final EVIL_METHOD_ANALYSE_EXCEPTION:Ljava/lang/String; = "evil_method_analyse_exception"

.field public static final EVIL_METHOD_BEGIN:Ljava/lang/String; = "evil_method_begin"

.field public static final EVIL_METHOD_DATA_NULL:Ljava/lang/String; = "evil_method_data_null"

.field public static final EVIL_METHOD_END:Ljava/lang/String; = "evil_method_end"

.field public static final EVIL_METHOD_SECTION:Ljava/lang/String; = "evil_method_section"

.field public static final EVIL_METHOD_TRACING:Ljava/lang/String; = "evil_method_tracing"

.field private static final a:Ljava/lang/String; = "EvilMethodTracer"

.field private static final b:Ljava/lang/String; = "method_tracer"

.field private static final c:J = 0x12cL

.field private static d:Lcom/bytedance/perf/monitor/d;

.field private static e:Lcom/bytedance/perf/monitor/e;

.field public static isEvilMethodTraceEnable:Z

.field public static isMethodTraced:Z

.field private static l:J

.field private static volatile m:Z


# instance fields
.field private volatile f:Z

.field private g:Lcom/bytedance/apm/block/trace/h$a;

.field private h:Lcom/bytedance/apm/block/trace/h$a;

.field private volatile i:Ljava/lang/String;

.field private j:[J

.field private k:Z

.field private volatile n:J

.field private o:Lcom/bytedance/perf/monitor/d$a;

.field private p:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/bytedance/perf/monitor/d;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/bytedance/perf/monitor/d;-><init>(ZZ)V

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm/block/a;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->f:Z

    const/4 v1, 0x3

    new-array v1, v1, [J

    iput-object v1, p0, Lcom/bytedance/perf/monitor/d;->j:[J

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/bytedance/perf/monitor/d;->n:J

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/bytedance/perf/monitor/d;->o:Lcom/bytedance/perf/monitor/d$a;

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->p:Z

    iput-boolean p1, p0, Lcom/bytedance/perf/monitor/d;->k:Z

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/perf/monitor/d;->registerConfig()V

    :cond_0
    sget-object p1, Lcom/bytedance/perf/monitor/d;->d:Lcom/bytedance/perf/monitor/d;

    if-nez p1, :cond_1

    sput-object p0, Lcom/bytedance/perf/monitor/d;->d:Lcom/bytedance/perf/monitor/d;

    :cond_1
    return-void
.end method

.method static synthetic a(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/perf/monitor/d;->b(Ljava/lang/String;)V

    return-void
.end method

.method private static b(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/perf/monitor/d$3;

    invoke-direct {v1, p0}, Lcom/bytedance/perf/monitor/d$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static getEvilMethodTracer()Lcom/bytedance/perf/monitor/d;
    .locals 1

    sget-object v0, Lcom/bytedance/perf/monitor/d;->d:Lcom/bytedance/perf/monitor/d;

    return-object v0
.end method

.method public static setBlockListener(Lcom/bytedance/perf/monitor/e;)V
    .locals 0

    sput-object p0, Lcom/bytedance/perf/monitor/d;->e:Lcom/bytedance/perf/monitor/e;

    return-void
.end method

.method public static setEvilThresholdMs(J)V
    .locals 3

    const-wide/16 v0, 0x46

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    const-wide/16 p0, 0x3e8

    :cond_0
    sput-wide p0, Lcom/bytedance/perf/monitor/d;->l:J

    return-void
.end method

.method public static setIsEvilMethodTraceEnable(Z)V
    .locals 0

    sput-boolean p0, Lcom/bytedance/perf/monitor/d;->isEvilMethodTraceEnable:Z

    return-void
.end method


# virtual methods
.method public dispatchBegin(Ljava/lang/String;)V
    .locals 5

    invoke-super {p0, p1}, Lcom/bytedance/apm/block/a;->dispatchBegin(Ljava/lang/String;)V

    const v0, 0xffffe

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/block/trace/h;->i(IJ)V

    sget-wide v0, Lcom/bytedance/monitor/collector/a;->uptime:J

    iget-wide v2, p0, Lcom/bytedance/perf/monitor/d;->n:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/d;->g:Lcom/bytedance/apm/block/trace/h$a;

    iput-object v0, p0, Lcom/bytedance/perf/monitor/d;->h:Lcom/bytedance/apm/block/trace/h$a;

    sget-wide v0, Lcom/bytedance/monitor/collector/a;->uptime:J

    iput-wide v0, p0, Lcom/bytedance/perf/monitor/d;->n:J

    const-string v0, "EvilMethodTracer#dispatchBegin"

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/block/trace/h;->maskIndex(Ljava/lang/String;J)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/perf/monitor/d;->g:Lcom/bytedance/apm/block/trace/h$a;

    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->f:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/perf/monitor/d;->h:Lcom/bytedance/apm/block/trace/h$a;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/perf/monitor/d;->h:Lcom/bytedance/apm/block/trace/h$a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/block/trace/h;->copyData(Lcom/bytedance/apm/block/trace/h$a;)[J

    move-result-object v0

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/monitor/collector/o;->getThreadWithHandler()Lcom/bytedance/apm/thread/d;

    move-result-object v3

    new-instance v4, Lcom/bytedance/perf/monitor/d$2;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/bytedance/perf/monitor/d$2;-><init>(Lcom/bytedance/perf/monitor/d;[JJ)V

    invoke-virtual {v3, v4}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    iput-object p1, p0, Lcom/bytedance/perf/monitor/d;->i:Ljava/lang/String;

    return-void
.end method

.method public dispatchEnd(JJJJZ)V
    .locals 18

    move-object/from16 v10, p0

    move/from16 v0, p9

    invoke-super/range {p0 .. p9}, Lcom/bytedance/apm/block/a;->dispatchEnd(JJJJZ)V

    const v1, 0xffffe

    sget-wide v2, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-static {v1, v2, v3}, Lcom/bytedance/apm/block/trace/h;->o(IJ)V

    iget-object v1, v10, Lcom/bytedance/perf/monitor/d;->o:Lcom/bytedance/perf/monitor/d$a;

    if-eqz v1, :cond_0

    invoke-static {v1, v0}, Lcom/bytedance/perf/monitor/d$a;->a(Lcom/bytedance/perf/monitor/d$a;Z)Z

    iget-object v1, v10, Lcom/bytedance/perf/monitor/d;->o:Lcom/bytedance/perf/monitor/d$a;

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v2

    iget-object v2, v2, Lcom/bytedance/apm/block/trace/g;->mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

    invoke-virtual {v2}, Lcom/bytedance/apm/block/trace/f;->isInputDelayed()Z

    move-result v2

    invoke-static {v1, v2}, Lcom/bytedance/perf/monitor/d$a;->b(Lcom/bytedance/perf/monitor/d$a;Z)Z

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v1

    iget-object v2, v10, Lcom/bytedance/perf/monitor/d;->o:Lcom/bytedance/perf/monitor/d$a;

    invoke-virtual {v1, v2}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    iput-object v1, v10, Lcom/bytedance/perf/monitor/d;->o:Lcom/bytedance/perf/monitor/d$a;

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/block/trace/h;->isAlive()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    sub-long v8, p5, p1

    sget-wide v1, Lcom/bytedance/perf/monitor/d;->l:J

    cmp-long v3, v8, v1

    if-ltz v3, :cond_6

    sget-object v1, Lcom/bytedance/perf/monitor/d;->e:Lcom/bytedance/perf/monitor/e;

    if-eqz v1, :cond_2

    invoke-interface {v1, v8, v9, v0}, Lcom/bytedance/perf/monitor/e;->doBlock(JZ)V

    :cond_2
    const-string v0, "evil_method_begin"

    invoke-static {v0}, Lcom/bytedance/perf/monitor/d;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object v0

    iget-object v1, v10, Lcom/bytedance/perf/monitor/d;->g:Lcom/bytedance/apm/block/trace/h$a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/block/trace/h;->copyData(Lcom/bytedance/apm/block/trace/h$a;)[J

    move-result-object v4

    if-eqz v4, :cond_5

    array-length v0, v4

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x3

    new-array v5, v0, [J

    iget-object v1, v10, Lcom/bytedance/perf/monitor/d;->j:[J

    const/4 v2, 0x0

    invoke-static {v1, v2, v5, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {}, Lcom/bytedance/apm/block/h;->getInjectScene()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v3, v0

    iget-object v12, v10, Lcom/bytedance/perf/monitor/d;->i:Ljava/lang/String;

    new-instance v11, Lcom/bytedance/perf/monitor/d$a;

    move-object v0, v11

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->isForeground()Z

    move-result v2

    sub-long v6, p7, p3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-string/jumbo v15, "uuid"

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/o;->getLastMessageItem()Lcom/bytedance/monitor/collector/i$e;

    move-result-object v16

    move-object/from16 v1, p0

    move-object/from16 v17, v11

    move-wide/from16 v10, p5

    invoke-direct/range {v0 .. v16}, Lcom/bytedance/perf/monitor/d$a;-><init>(Lcom/bytedance/perf/monitor/d;ZLjava/lang/String;[J[JJJJLjava/lang/String;JLjava/lang/String;Lcom/bytedance/monitor/collector/i$e;)V

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    iput-object v1, v0, Lcom/bytedance/perf/monitor/d;->o:Lcom/bytedance/perf/monitor/d$a;

    goto :goto_2

    :cond_5
    :goto_1
    move-object v0, v10

    const-string v1, "evil_method_data_null"

    invoke-static {v1}, Lcom/bytedance/perf/monitor/d;->b(Ljava/lang/String;)V

    return-void

    :cond_6
    move-object v0, v10

    :goto_2
    return-void
.end method

.method public onRefresh(ZJ)V
    .locals 0

    invoke-static {p2, p3}, Lcom/bytedance/perf/monitor/d;->setEvilThresholdMs(J)V

    sput-boolean p1, Lcom/bytedance/perf/monitor/d;->isEvilMethodTraceEnable:Z

    if-nez p1, :cond_0

    new-instance p1, Lcom/bytedance/perf/monitor/d$1;

    invoke-direct {p1, p0}, Lcom/bytedance/perf/monitor/d$1;-><init>(Lcom/bytedance/perf/monitor/d;)V

    invoke-static {p1}, Lcom/bytedance/apm6/util/k;->runOnUiThread(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->getInstance()Lcom/bytedance/apm/block/trace/h;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/apm/block/trace/h;->onStop()V

    :cond_0
    return-void
.end method

.method public registerConfig()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/perf/monitor/d;->m:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/apm/block/f;->addListener(Lcom/bytedance/apm/block/e;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/perf/monitor/d;->m:Z

    return-void
.end method

.method public setLimitDepth(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/perf/monitor/d;->k:Z

    return-void
.end method

.method public declared-synchronized startHyperMode()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->f:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized startTrace()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->p:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v0, Lcom/bytedance/perf/monitor/d;->isEvilMethodTraceEnable:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/bytedance/perf/monitor/d;->isMethodTraced:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/block/trace/g;->addObserver(Lcom/bytedance/apm/block/a;)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->p:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopHyperMode()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->f:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stopTrace()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->p:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v0, Lcom/bytedance/perf/monitor/d;->isEvilMethodTraceEnable:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/block/trace/g;->removeObserver(Lcom/bytedance/apm/block/a;)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/perf/monitor/d;->p:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
