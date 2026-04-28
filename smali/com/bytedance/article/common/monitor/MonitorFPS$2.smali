.class Lcom/bytedance/article/common/monitor/MonitorFPS$2;
.super Ljava/lang/Object;
.source "MonitorFPS.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/article/common/monitor/MonitorFPS;->g()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/article/common/monitor/MonitorFPS;

.field private b:J

.field private c:I


# direct methods
.method constructor <init>(Lcom/bytedance/article/common/monitor/MonitorFPS;)V
    .locals 2

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->b:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->c:I

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->b:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iput-wide p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->b:J

    :cond_0
    iget-object v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {v0}, Lcom/bytedance/article/common/monitor/MonitorFPS;->c(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {v0}, Lcom/bytedance/article/common/monitor/MonitorFPS;->c(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    move-result-object v0

    const-wide/32 v1, 0xf4240

    div-long v1, p1, v1

    invoke-interface {v0, v1, v2}, Lcom/bytedance/article/common/monitor/MonitorFPS$c;->onFrame(J)V

    :cond_1
    iget-wide v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->b:J

    sub-long/2addr p1, v0

    invoke-static {}, Lcom/bytedance/article/common/monitor/MonitorFPS;->a()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_3

    iget v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->c:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    mul-long v0, v0, v2

    long-to-double v0, v0

    long-to-double p1, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, p1

    invoke-static {}, Lcom/bytedance/article/common/monitor/MonitorFPS;->b()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    long-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, p1

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->d(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$b;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->d(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$b;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Lcom/bytedance/article/common/monitor/MonitorFPS$b;->fpsCallBack(D)V

    :cond_2
    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->e(Lcom/bytedance/article/common/monitor/MonitorFPS;)Ljava/lang/String;

    move-result-object p1

    double-to-float p2, v0

    invoke-static {p1, p2}, Lcom/bytedance/article/common/monitor/MonitorFPS;->a(Ljava/lang/String;F)V

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->a:Lcom/bytedance/article/common/monitor/MonitorFPS;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/bytedance/article/common/monitor/MonitorFPS;->a(Lcom/bytedance/article/common/monitor/MonitorFPS;Z)Z

    goto :goto_0

    :cond_3
    iget p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$2;->c:I

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :goto_0
    return-void
.end method
