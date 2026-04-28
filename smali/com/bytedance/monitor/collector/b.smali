.class public abstract Lcom/bytedance/monitor/collector/b;
.super Ljava/lang/Object;
.source "AbsMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/b$a;
    }
.end annotation


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:I

.field protected c:I

.field protected volatile d:Z

.field protected e:Lcom/bytedance/monitor/util/thread/d;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/monitor/collector/b;->b:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/bytedance/monitor/collector/b;->c:I

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/b;->d:Z

    iput-object p2, p0, Lcom/bytedance/monitor/collector/b;->a:Ljava/lang/String;

    iput p1, p0, Lcom/bytedance/monitor/collector/b;->c:I

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/monitor/collector/o;->addCollector(Lcom/bytedance/monitor/collector/b;)V

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/monitor/collector/b;->e:Lcom/bytedance/monitor/util/thread/d;

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/b;->d:Z

    return-void
.end method

.method protected abstract a(I)V
.end method

.method a(JJJ)V
    .locals 0

    return-void
.end method

.method b()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/b;->d:Z

    return-void
.end method

.method destroy()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/bytedance/monitor/collector/b;->b:I

    return-void
.end method

.method dumpInfo()Landroid/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method dumpInfosRange(JJ)Landroid/util/Pair;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getMonitorType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/b;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final refreshConfig(I)V
    .locals 1

    new-instance v0, Lcom/bytedance/monitor/collector/b$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/monitor/collector/b$1;-><init>(Lcom/bytedance/monitor/collector/b;I)V

    const-string p1, "refreshConfig"

    invoke-static {p1, v0}, Lcom/bytedance/monitor/util/thread/c;->wrapLightWeightTask(Ljava/lang/String;Ljava/lang/Runnable;)Lcom/bytedance/monitor/util/thread/e;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/b;->e:Lcom/bytedance/monitor/util/thread/d;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/monitor/util/thread/d;->post(Lcom/bytedance/monitor/util/thread/e;)V

    :cond_0
    return-void
.end method

.method start()V
    .locals 2

    iget v0, p0, Lcom/bytedance/monitor/collector/b;->b:I

    if-ltz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lcom/bytedance/monitor/collector/b;->b:I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "collector has destroyed, can not start."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/bytedance/monitor/collector/b;->b:I

    return-void
.end method
