.class Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;
.super Landroid/view/View;
.source "MonitorFPS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/article/common/monitor/MonitorFPS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FPSRecordView"
.end annotation


# instance fields
.field private mCounter:I

.field private mStartTime:J

.field final synthetic this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;


# direct methods
.method public constructor <init>(Lcom/bytedance/article/common/monitor/MonitorFPS;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mStartTime:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mCounter:I

    return-void
.end method

.method static synthetic access$002(Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mStartTime:J

    return-wide p1
.end method

.method static synthetic access$102(Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mCounter:I

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mStartTime:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mStartTime:J

    const/4 p1, 0x0

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mCounter:I

    :cond_0
    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->c(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->c(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$c;

    move-result-object p1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/bytedance/article/common/monitor/MonitorFPS$c;->onFrame(J)V

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mStartTime:J

    sub-long/2addr v0, v2

    invoke-static {}, Lcom/bytedance/article/common/monitor/MonitorFPS;->c()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    iget p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mCounter:I

    int-to-double v2, p1

    long-to-double v0, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    invoke-static {}, Lcom/bytedance/article/common/monitor/MonitorFPS;->b()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->d(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$b;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->d(Lcom/bytedance/article/common/monitor/MonitorFPS;)Lcom/bytedance/article/common/monitor/MonitorFPS$b;

    move-result-object p1

    invoke-interface {p1, v2, v3}, Lcom/bytedance/article/common/monitor/MonitorFPS$b;->fpsCallBack(D)V

    :cond_2
    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-static {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->e(Lcom/bytedance/article/common/monitor/MonitorFPS;)Ljava/lang/String;

    move-result-object p1

    double-to-float v0, v2

    invoke-static {p1, v0}, Lcom/bytedance/article/common/monitor/MonitorFPS;->a(Ljava/lang/String;F)V

    iget-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->this$0:Lcom/bytedance/article/common/monitor/MonitorFPS;

    invoke-virtual {p1}, Lcom/bytedance/article/common/monitor/MonitorFPS;->stop()V

    :cond_3
    iget p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mCounter:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$FPSRecordView;->mCounter:I

    return-void
.end method
