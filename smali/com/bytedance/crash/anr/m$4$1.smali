.class Lcom/bytedance/crash/anr/m$4$1;
.super Ljava/lang/Thread;
.source "LooperMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/anr/m$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/anr/m$4;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/anr/m$4;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/anr/m$4$1;->a:Lcom/bytedance/crash/anr/m$4;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-super {p0}, Ljava/lang/Thread;->run()V

    :goto_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/anr/m;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/bytedance/crash/anr/d;->noRun()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {}, Lcom/bytedance/crash/anr/m;->m()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/bytedance/crash/anr/m;->e(J)J

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/anr/m;->n()J

    move-result-wide v2

    sub-long v2, v0, v2

    invoke-static {}, Lcom/bytedance/crash/anr/m;->o()J

    move-result-wide v4

    div-long/2addr v2, v4

    invoke-static {v2, v3}, Lcom/bytedance/crash/anr/m;->f(J)J

    invoke-static {}, Lcom/bytedance/crash/anr/m;->n()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {}, Lcom/bytedance/crash/anr/m;->o()J

    move-result-wide v2

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x5f

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    invoke-static {}, Lcom/bytedance/crash/anr/m;->p()J

    invoke-static {}, Lcom/bytedance/crash/anr/m;->o()J

    move-result-wide v2

    const/4 v4, 0x1

    shl-long/2addr v2, v4

    :goto_1
    sub-long/2addr v2, v0

    goto :goto_2

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/anr/m;->o()J

    move-result-wide v2

    goto :goto_1

    :goto_2
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_2
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/crash/anr/m;->a(Z)Z

    return-void
.end method
