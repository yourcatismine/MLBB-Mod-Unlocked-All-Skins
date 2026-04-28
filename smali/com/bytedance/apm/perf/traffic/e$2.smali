.class Lcom/bytedance/apm/perf/traffic/e$2;
.super Ljava/lang/Object;
.source "NewTrafficStatisticsImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/e;->onStatusChange(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/perf/traffic/e;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/perf/traffic/e;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/e$2;->a:Lcom/bytedance/apm/perf/traffic/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/e$2;->a:Lcom/bytedance/apm/perf/traffic/e;

    invoke-static {v0}, Lcom/bytedance/apm/perf/traffic/e;->b(Lcom/bytedance/apm/perf/traffic/e;)V

    return-void
.end method
