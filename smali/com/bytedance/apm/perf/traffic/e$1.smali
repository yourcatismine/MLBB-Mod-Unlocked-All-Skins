.class Lcom/bytedance/apm/perf/traffic/e$1;
.super Ljava/lang/Object;
.source "NewTrafficStatisticsImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/perf/traffic/e;->init()V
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

    iput-object p1, p0, Lcom/bytedance/apm/perf/traffic/e$1;->a:Lcom/bytedance/apm/perf/traffic/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/e$1;->a:Lcom/bytedance/apm/perf/traffic/e;

    invoke-static {v2, v0, v1}, Lcom/bytedance/apm/perf/traffic/e;->a(Lcom/bytedance/apm/perf/traffic/e;J)J

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/e$1;->a:Lcom/bytedance/apm/perf/traffic/e;

    invoke-static {v2}, Lcom/bytedance/apm/perf/traffic/e;->a(Lcom/bytedance/apm/perf/traffic/e;)J

    move-result-wide v2

    rem-long v2, v0, v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/bytedance/apm/perf/traffic/e$1;->a:Lcom/bytedance/apm/perf/traffic/e;

    invoke-static {v2}, Lcom/bytedance/apm/perf/traffic/e;->a(Lcom/bytedance/apm/perf/traffic/e;)J

    move-result-wide v2

    add-long/2addr v2, v0

    iget-object v10, p0, Lcom/bytedance/apm/perf/traffic/e$1;->a:Lcom/bytedance/apm/perf/traffic/e;

    const/4 v9, 0x1

    move-object v4, v10

    move-wide v5, v0

    move-wide v7, v2

    invoke-static/range {v4 .. v9}, Lcom/bytedance/apm/perf/traffic/e;->a(Lcom/bytedance/apm/perf/traffic/e;JJI)J

    move-result-wide v4

    invoke-static {v10, v4, v5}, Lcom/bytedance/apm/perf/traffic/e;->b(Lcom/bytedance/apm/perf/traffic/e;J)J

    iget-object v10, p0, Lcom/bytedance/apm/perf/traffic/e$1;->a:Lcom/bytedance/apm/perf/traffic/e;

    const/4 v9, 0x0

    move-object v4, v10

    move-wide v5, v0

    invoke-static/range {v4 .. v9}, Lcom/bytedance/apm/perf/traffic/e;->a(Lcom/bytedance/apm/perf/traffic/e;JJI)J

    move-result-wide v0

    invoke-static {v10, v0, v1}, Lcom/bytedance/apm/perf/traffic/e;->c(Lcom/bytedance/apm/perf/traffic/e;J)J

    return-void
.end method
