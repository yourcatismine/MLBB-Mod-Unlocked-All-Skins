.class public Lcom/bytedance/monitor/collector/m;
.super Ljava/lang/Object;
.source "MonitorConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/m$a;
    }
.end annotation


# instance fields
.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:J

.field private g:I

.field private h:J


# direct methods
.method public constructor <init>(Lcom/bytedance/monitor/collector/m$a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/m;->h:J

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->a(Lcom/bytedance/monitor/collector/m$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->a:Z

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->b(Lcom/bytedance/monitor/collector/m$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->b:Z

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->c(Lcom/bytedance/monitor/collector/m$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->d:Z

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->d(Lcom/bytedance/monitor/collector/m$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->c:Z

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->e(Lcom/bytedance/monitor/collector/m$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/monitor/collector/m;->f:J

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->f(Lcom/bytedance/monitor/collector/m$a;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/monitor/collector/m;->g:I

    invoke-static {p1}, Lcom/bytedance/monitor/collector/m$a;->g(Lcom/bytedance/monitor/collector/m$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/m;->e:Z

    return-void
.end method


# virtual methods
.method public getAlogRef()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/m;->h:J

    return-wide v0
.end method

.method public getAtraceTag()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/m;->f:J

    return-wide v0
.end method

.method public getRunMode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/monitor/collector/m;->g:I

    return v0
.end method

.method public isEnableAtrace()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->a:Z

    return v0
.end method

.method public isEnableBinder()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->b:Z

    return v0
.end method

.method public isEnableLock()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->c:Z

    return v0
.end method

.method public isEnableLooperMonitor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->d:Z

    return v0
.end method

.method public isEnableStackSampling()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/m;->e:Z

    return v0
.end method
