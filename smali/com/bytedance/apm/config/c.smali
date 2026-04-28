.class public Lcom/bytedance/apm/config/c;
.super Ljava/lang/Object;
.source "ApmInitConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/config/c$a;
    }
.end annotation


# instance fields
.field private a:I

.field private b:Z

.field private c:Z

.field private d:J

.field private e:J

.field private f:Lcom/bytedance/apm/trace/a;

.field private g:Z

.field private h:J

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:I

.field private m:J

.field private n:Lcom/bytedance/apm/config/b;

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:Z

.field private r:Lcom/bytedance/apm/launch/f;

.field private s:Z

.field private t:Lcom/bytedance/apm/alog/f;

.field private u:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/apm/config/c$a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->a(Lcom/bytedance/apm/config/c$a;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/config/c;->a:I

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->b(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->c:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->c(Lcom/bytedance/apm/config/c$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/c;->d:J

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->d(Lcom/bytedance/apm/config/c$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/c;->e:J

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->e(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/trace/a;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->f:Lcom/bytedance/apm/trace/a;

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->f(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->g:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->g(Lcom/bytedance/apm/config/c$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/c;->h:J

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->h(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->i:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->i(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->j:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->j(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->k:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->k(Lcom/bytedance/apm/config/c$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/config/c;->m:J

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->l(Lcom/bytedance/apm/config/c$a;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/config/c;->l:I

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->m(Lcom/bytedance/apm/config/c$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->o:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->n(Lcom/bytedance/apm/config/c$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->p:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->o(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/config/b;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->n:Lcom/bytedance/apm/config/b;

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->p(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/launch/f;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->r:Lcom/bytedance/apm/launch/f;

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->q(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->s:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->r(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setDebugMode(Z)V

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->s(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    invoke-static {v0}, Lcom/bytedance/apm/c;->setInternalTest(Z)V

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->t(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->q:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->u(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/alog/f;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->t:Lcom/bytedance/apm/alog/f;

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->v(Lcom/bytedance/apm/config/c$a;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c;->b:Z

    invoke-static {p1}, Lcom/bytedance/apm/config/c$a;->w(Lcom/bytedance/apm/config/c$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c;->u:Z

    return-void
.end method

.method public static builder()Lcom/bytedance/apm/config/c$a;
    .locals 2

    new-instance v0, Lcom/bytedance/apm/config/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/bytedance/apm/config/c$a;-><init>(Lcom/bytedance/apm/config/c$1;)V

    return-object v0
.end method


# virtual methods
.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->u:Z

    return v0
.end method

.method public getActivityLeakDetectConfig()Lcom/bytedance/apm/config/b;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/c;->n:Lcom/bytedance/apm/config/b;

    return-object v0
.end method

.method public getAlogUploadStrategy()Lcom/bytedance/apm/alog/f;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/c;->t:Lcom/bytedance/apm/alog/f;

    return-object v0
.end method

.method public getCacheBufferCount()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/config/c;->a:I

    return v0
.end method

.method public getEvilMethodThresholdMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c;->h:J

    return-wide v0
.end method

.method public getIgnoreNetMonitorUserAgentLabel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/c;->o:Ljava/lang/String;

    return-object v0
.end method

.method public getLaunchConfig()Lcom/bytedance/apm/launch/f;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/c;->r:Lcom/bytedance/apm/launch/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/apm/launch/f$a;

    invoke-direct {v0}, Lcom/bytedance/apm/launch/f$a;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/f$a;->build()Lcom/bytedance/apm/launch/f;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/config/c;->r:Lcom/bytedance/apm/launch/f;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/config/c;->r:Lcom/bytedance/apm/launch/f;

    return-object v0
.end method

.method public getMaxValidLaunchTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c;->e:J

    return-wide v0
.end method

.method public getMaxValidPageLoadTimeMs()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c;->d:J

    return-wide v0
.end method

.method public getProcessName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/c;->p:Ljava/lang/String;

    return-object v0
.end method

.method public getTraceExtraCollectTimeMs()J
    .locals 5

    invoke-static {}, Lcom/bytedance/apm/launch/b;->getInstance()Lcom/bytedance/apm/launch/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/b;->getConfig()Lcom/bytedance/apm/launch/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/launch/f;->getMaxCollectTimeMs()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/apm/config/c;->m:J

    return-wide v0
.end method

.method public getTraceExtraFlag()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/config/c;->l:I

    return v0
.end method

.method public getTraceListener()Lcom/bytedance/apm/trace/a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/config/c;->f:Lcom/bytedance/apm/trace/a;

    return-object v0
.end method

.method public isDeviceInfoOnPerfDataEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->q:Z

    return v0
.end method

.method public isEnableBinderMonitor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->k:Z

    return v0
.end method

.method public isFullFpsTracer()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->j:Z

    return v0
.end method

.method public isLimitEvilMethodDepth()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->i:Z

    return v0
.end method

.method public isReportCacheException()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->b:Z

    return v0
.end method

.method public isReportEvilMethodSwitch()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->g:Z

    return v0
.end method

.method public isViewIdmonitorPageSwitch()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->c:Z

    return v0
.end method

.method public setCacheBufferCount(I)V
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/config/c;->a:I

    return-void
.end method

.method public setEvilMethodThresholdMs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/c;->h:J

    return-void
.end method

.method public setMaxValidPageLoadTimeMs(J)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/c;->d:J

    return-void
.end method

.method public setReportEvilMethodSwitch(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c;->g:Z

    return-void
.end method

.method public setTraceListener(Lcom/bytedance/apm/trace/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c;->f:Lcom/bytedance/apm/trace/a;

    return-void
.end method

.method public setViewIdmonitorPageSwitch(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c;->c:Z

    return-void
.end method

.method public supportMultiFrameRate()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c;->s:Z

    return v0
.end method
