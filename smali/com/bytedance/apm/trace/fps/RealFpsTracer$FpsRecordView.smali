.class Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;
.super Landroid/view/View;
.source "RealFpsTracer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/trace/fps/RealFpsTracer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FpsRecordView"
.end annotation


# instance fields
.field private mCounter:I

.field private mStartTime:J

.field final synthetic this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/trace/fps/RealFpsTracer;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mStartTime:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mCounter:I

    return-void
.end method

.method static synthetic access$002(Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mStartTime:J

    return-wide p1
.end method

.method static synthetic access$302(Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mCounter:I

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mStartTime:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mStartTime:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mCounter:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mCounter:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mCounter:I

    :goto_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->k(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$d;

    move-result-object p1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm/trace/fps/FpsTracer$d;->onFrame(J)V

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mStartTime:J

    sub-long/2addr v0, v2

    invoke-static {}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->a()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    iget p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->mCounter:I

    int-to-double v2, p1

    long-to-double v0, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    invoke-static {}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->b()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->l(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->l(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Lcom/bytedance/apm/trace/fps/FpsTracer$c;

    move-result-object p1

    invoke-interface {p1, v2, v3}, Lcom/bytedance/apm/trace/fps/FpsTracer$c;->fpsCallBack(D)V

    :cond_2
    invoke-static {}, Lcom/bytedance/apm/trace/fps/a;->getInstance()Lcom/bytedance/apm/trace/fps/a;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {v0}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->e(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)Ljava/lang/String;

    move-result-object v0

    double-to-float v1, v2

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/apm/trace/fps/a;->aggregate(Ljava/lang/String;F)V

    iget-object p1, p0, Lcom/bytedance/apm/trace/fps/RealFpsTracer$FpsRecordView;->this$0:Lcom/bytedance/apm/trace/fps/RealFpsTracer;

    invoke-static {p1}, Lcom/bytedance/apm/trace/fps/RealFpsTracer;->m(Lcom/bytedance/apm/trace/fps/RealFpsTracer;)V

    :cond_3
    return-void
.end method
