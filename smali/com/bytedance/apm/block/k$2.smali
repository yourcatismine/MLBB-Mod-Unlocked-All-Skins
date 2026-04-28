.class Lcom/bytedance/apm/block/k$2;
.super Ljava/lang/Object;
.source "StackThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/k;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/k;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->c(Lcom/bytedance/apm/block/k;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v1}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/bytedance/apm/block/d;->o:J

    iget-object v1, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v1}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v1

    iput-object v0, v1, Lcom/bytedance/apm/block/d;->q:[Ljava/lang/StackTraceElement;

    iget-object v0, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm/perf/f;->getInstance()Lcom/bytedance/apm/perf/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/perf/f;->getCpuInfo()Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->v:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v1}, Lcom/bytedance/apm/block/k;->e(Lcom/bytedance/apm/block/k;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->w:Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/bytedance/apm/block/k$2;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/bytedance/apm/block/d;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object v1

    const-string v2, "serious_block_deal_exception"

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/apm/l;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
