.class Lcom/bytedance/perf/monitor/d$2;
.super Ljava/lang/Object;
.source "EvilMethodTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/perf/monitor/d;->dispatchBegin(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[J

.field final synthetic b:J

.field final synthetic c:Lcom/bytedance/perf/monitor/d;


# direct methods
.method constructor <init>(Lcom/bytedance/perf/monitor/d;[JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/perf/monitor/d$2;->c:Lcom/bytedance/perf/monitor/d;

    iput-object p2, p0, Lcom/bytedance/perf/monitor/d$2;->a:[J

    iput-wide p3, p0, Lcom/bytedance/perf/monitor/d$2;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Lcom/bytedance/perf/monitor/d$2;->a:[J

    const/4 v2, 0x1

    sget-wide v3, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-static {v1, v0, v2, v3, v4}, Lcom/bytedance/perf/collector/a;->structuredDataToStack([JLjava/util/LinkedList;ZJ)V

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/bytedance/perf/collector/a;->simplyTrimStack(Ljava/util/List;I)V

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/o;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/4 v3, 0x2

    if-gt v2, v3, :cond_1

    return-void

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "in,"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, p0, Lcom/bytedance/perf/monitor/d$2;->b:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "method_tracer"

    invoke-interface {v1, v3, v2}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/block/trace/i;

    invoke-virtual {v2}, Lcom/bytedance/apm/block/trace/i;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Lcom/bytedance/monitor/collector/f$a;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-void
.end method
