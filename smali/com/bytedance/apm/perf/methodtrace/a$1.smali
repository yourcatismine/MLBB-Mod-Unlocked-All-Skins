.class Lcom/bytedance/apm/perf/methodtrace/a$1;
.super Ljava/lang/Object;
.source "MethodTraceManager.java"

# interfaces
.implements Lcom/bytedance/monitor/util/thread/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/perf/methodtrace/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/perf/methodtrace/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/methodtrace/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getTaskName()Ljava/lang/String;
    .locals 1

    const-string v0, "TraceWrapper-Sampling"

    return-object v0
.end method

.method public getTaskType()Lcom/bytedance/monitor/util/thread/b;
    .locals 1

    sget-object v0, Lcom/bytedance/monitor/util/thread/b;->TIME_SENSITIVE:Lcom/bytedance/monitor/util/thread/b;

    return-object v0
.end method

.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->a(Lcom/bytedance/apm/perf/methodtrace/a;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->b(Lcom/bytedance/apm/perf/methodtrace/a;)I

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->c(Lcom/bytedance/apm/perf/methodtrace/a;)I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->d(Lcom/bytedance/apm/perf/methodtrace/a;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->e(Lcom/bytedance/apm/perf/methodtrace/a;)V

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->f(Lcom/bytedance/apm/perf/methodtrace/a;)Lcom/bytedance/monitor/util/thread/d;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$1;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->f(Lcom/bytedance/apm/perf/methodtrace/a;)Lcom/bytedance/monitor/util/thread/d;

    move-result-object v0

    const-wide/16 v1, 0x5

    invoke-interface {v0, p0, v1, v2}, Lcom/bytedance/monitor/util/thread/d;->postDelayed(Lcom/bytedance/monitor/util/thread/e;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method
