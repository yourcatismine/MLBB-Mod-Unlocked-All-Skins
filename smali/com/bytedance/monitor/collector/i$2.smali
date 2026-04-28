.class Lcom/bytedance/monitor/collector/i$2;
.super Ljava/lang/Object;
.source "LooperDispatchMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/i;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/monitor/collector/i;

.field private b:J

.field private c:J

.field private d:I

.field private e:I

.field private f:I


# direct methods
.method constructor <init>(Lcom/bytedance/monitor/collector/i;)V
    .locals 2

    iput-object p1, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i$2;->b:J

    const/4 p1, -0x1

    iput p1, p0, Lcom/bytedance/monitor/collector/i$2;->d:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/monitor/collector/i$2;->e:I

    iput p1, p0, Lcom/bytedance/monitor/collector/i$2;->f:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v2}, Lcom/bytedance/monitor/collector/i;->c(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/i$b;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/i$b;->a()Lcom/bytedance/monitor/collector/i$a;

    move-result-object v2

    iget v3, p0, Lcom/bytedance/monitor/collector/i$2;->d:I

    iget-object v4, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v4}, Lcom/bytedance/monitor/collector/i;->d(Lcom/bytedance/monitor/collector/i;)I

    move-result v4

    if-ne v3, v4, :cond_0

    iget v3, p0, Lcom/bytedance/monitor/collector/i$2;->e:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/bytedance/monitor/collector/i$2;->e:I

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    iput v3, p0, Lcom/bytedance/monitor/collector/i$2;->e:I

    iput v3, p0, Lcom/bytedance/monitor/collector/i$2;->f:I

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/i$2;->c:J

    :goto_0
    iget-object v3, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v3}, Lcom/bytedance/monitor/collector/i;->d(Lcom/bytedance/monitor/collector/i;)I

    move-result v3

    iput v3, p0, Lcom/bytedance/monitor/collector/i$2;->d:I

    iget v3, p0, Lcom/bytedance/monitor/collector/i$2;->e:I

    if-lez v3, :cond_2

    iget v4, p0, Lcom/bytedance/monitor/collector/i$2;->f:I

    sub-int/2addr v3, v4

    invoke-static {}, Lcom/bytedance/monitor/collector/i;->c()I

    move-result v4

    if-lt v3, v4, :cond_2

    iget-wide v3, p0, Lcom/bytedance/monitor/collector/i$2;->b:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_2

    iget-wide v3, p0, Lcom/bytedance/monitor/collector/i$2;->c:J

    sub-long v3, v0, v3

    invoke-static {}, Lcom/bytedance/monitor/collector/i;->d()I

    move-result v5

    int-to-long v5, v5

    cmp-long v7, v3, v5

    if-ltz v7, :cond_2

    iget-object v3, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v3}, Lcom/bytedance/monitor/collector/i;->e(Lcom/bytedance/monitor/collector/i;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {}, Lcom/bytedance/monitor/collector/i;->e()Lcom/bytedance/monitor/collector/h;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v3}, Lcom/bytedance/monitor/collector/i;->f(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/h;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/bytedance/monitor/collector/h;->getStackTrace(Ljava/lang/Thread;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/bytedance/monitor/collector/i$a;->f:Ljava/lang/String;

    goto :goto_1

    :cond_1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/monitor/collector/s;->stackToString([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/bytedance/monitor/collector/i$a;->f:Ljava/lang/String;

    :goto_1
    iget v3, p0, Lcom/bytedance/monitor/collector/i$2;->e:I

    iput v3, p0, Lcom/bytedance/monitor/collector/i$2;->f:I

    :cond_2
    iget-object v3, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v3}, Lcom/bytedance/monitor/collector/i;->e(Lcom/bytedance/monitor/collector/i;)Z

    move-result v3

    iput-boolean v3, v2, Lcom/bytedance/monitor/collector/i$a;->d:Z

    iget-wide v3, p0, Lcom/bytedance/monitor/collector/i$2;->b:J

    sub-long v3, v0, v3

    invoke-static {}, Lcom/bytedance/monitor/collector/i;->f()I

    move-result v5

    int-to-long v5, v5

    sub-long/2addr v3, v5

    iput-wide v3, v2, Lcom/bytedance/monitor/collector/i$a;->c:J

    iput-wide v0, v2, Lcom/bytedance/monitor/collector/i$a;->a:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/bytedance/monitor/collector/i$2;->b:J

    sub-long/2addr v3, v0

    iput-wide v3, v2, Lcom/bytedance/monitor/collector/i$a;->b:J

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/i;->d(Lcom/bytedance/monitor/collector/i;)I

    move-result v0

    iput v0, v2, Lcom/bytedance/monitor/collector/i$a;->e:I

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/i;->h(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/apm/thread/d;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v1}, Lcom/bytedance/monitor/collector/i;->g(Lcom/bytedance/monitor/collector/i;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/monitor/collector/i;->f()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v0, v1, v3, v4}, Lcom/bytedance/apm/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/bytedance/monitor/collector/i$2;->a:Lcom/bytedance/monitor/collector/i;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/i;->c(Lcom/bytedance/monitor/collector/i;)Lcom/bytedance/monitor/collector/i$b;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/bytedance/monitor/collector/i$b;->a(Lcom/bytedance/monitor/collector/i$a;)V

    return-void
.end method
