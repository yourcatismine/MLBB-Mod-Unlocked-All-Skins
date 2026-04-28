.class Lcom/bytedance/apm/perf/methodtrace/a$2;
.super Ljava/lang/Object;
.source "MethodTraceManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/methodtrace/a;->stopTrace()V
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

    iput-object p1, p0, Lcom/bytedance/apm/perf/methodtrace/a$2;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/methodtrace/a$2;->a:Lcom/bytedance/apm/perf/methodtrace/a;

    invoke-static {v0}, Lcom/bytedance/apm/perf/methodtrace/a;->d(Lcom/bytedance/apm/perf/methodtrace/a;)V

    return-void
.end method
