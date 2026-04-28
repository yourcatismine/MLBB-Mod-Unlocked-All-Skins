.class Lcom/bytedance/apm/block/k$3;
.super Ljava/lang/Object;
.source "StackThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/d;

.field final synthetic b:Lcom/bytedance/apm/block/k;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    iput-object p2, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-wide v0, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-wide v2, v2, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->f(Lcom/bytedance/apm/block/k;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const-string v0, "serious_block_monitor"

    invoke-static {v0}, Lcom/bytedance/apm/samplers/c;->getPerfSecondStageSwitch(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-wide v2, v2, Lcom/bytedance/apm/block/d;->g:J

    iget-object v4, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-wide v4, v4, Lcom/bytedance/apm/block/d;->h:J

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/bytedance/monitor/collector/o;->dumpInfos(JJ)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->x:Lorg/json/JSONObject;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-boolean v0, v0, Lcom/bytedance/apm/block/d;->l:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-object v0, v0, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-boolean v0, v0, Lcom/bytedance/apm/block/d;->m:Z

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    const-string v1, "Invalid Stack\n"

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;

    :cond_2
    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-wide v0, v0, Lcom/bytedance/apm/block/d;->h:J

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-wide v2, v2, Lcom/bytedance/apm/block/d;->g:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->f(Lcom/bytedance/apm/block/k;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-boolean v0, v0, Lcom/bytedance/apm/block/d;->j:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->g(Lcom/bytedance/apm/block/k;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-object v1, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v1}, Lcom/bytedance/apm/block/k;->e(Lcom/bytedance/apm/block/k;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->w:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    invoke-static {}, Lcom/bytedance/apm/perf/f;->getInstance()Lcom/bytedance/apm/perf/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/f;->getCpuInfo()Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->v:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->j:Z

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-object v0, v0, Lcom/bytedance/apm/block/d;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/s;->parseMessageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    iget-object v3, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-boolean v3, v3, Lcom/bytedance/apm/block/d;->d:Z

    iget-object v4, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    invoke-static {v2, v3, v4, v0}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/k;ZLcom/bytedance/apm/block/d;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    iget-boolean v2, v2, Lcom/bytedance/apm/block/d;->j:Z

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->h(Lcom/bytedance/apm/block/k;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->g(Lcom/bytedance/apm/block/k;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    iget-object v3, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    invoke-static {v2, v3, v0, v1}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;Ljava/lang/String;Z)V

    :cond_4
    iget-object v1, p0, Lcom/bytedance/apm/block/k$3;->b:Lcom/bytedance/apm/block/k;

    iget-object v2, p0, Lcom/bytedance/apm/block/k$3;->a:Lcom/bytedance/apm/block/d;

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/k;Lcom/bytedance/apm/block/d;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
