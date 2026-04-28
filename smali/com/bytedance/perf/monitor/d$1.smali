.class Lcom/bytedance/perf/monitor/d$1;
.super Ljava/lang/Object;
.source "EvilMethodTracer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/perf/monitor/d;->onRefresh(ZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/perf/monitor/d;


# direct methods
.method constructor <init>(Lcom/bytedance/perf/monitor/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/perf/monitor/d$1;->a:Lcom/bytedance/perf/monitor/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/g;->getMonitor()Lcom/bytedance/apm/block/trace/g;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/perf/monitor/d$1;->a:Lcom/bytedance/perf/monitor/d;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/block/trace/g;->removeObserver(Lcom/bytedance/apm/block/a;)V

    return-void
.end method
