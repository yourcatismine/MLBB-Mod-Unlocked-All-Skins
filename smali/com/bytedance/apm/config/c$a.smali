.class public final Lcom/bytedance/apm/config/c$a;
.super Ljava/lang/Object;
.source "ApmInitConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/config/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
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

.field private l:Ljava/lang/String;

.field private m:I

.field private n:J

.field private o:Ljava/lang/String;

.field private p:Z

.field private q:Z

.field private r:Z

.field private s:Lcom/bytedance/apm/config/b;

.field private t:Lcom/bytedance/apm/launch/f;

.field private u:Z

.field private v:Lcom/bytedance/apm/alog/f;

.field private w:Z


# direct methods
.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c$a;->r:Z

    const/16 v1, 0x3e8

    iput v1, p0, Lcom/bytedance/apm/config/c$a;->a:I

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c$a;->c:Z

    const-wide/16 v1, 0x4e20

    iput-wide v1, p0, Lcom/bytedance/apm/config/c$a;->d:J

    const-wide/16 v1, 0x3a98

    iput-wide v1, p0, Lcom/bytedance/apm/config/c$a;->e:J

    iput-boolean v0, p0, Lcom/bytedance/apm/config/c$a;->g:Z

    const-wide/16 v1, 0x3e8

    iput-wide v1, p0, Lcom/bytedance/apm/config/c$a;->h:J

    iput v0, p0, Lcom/bytedance/apm/config/c$a;->m:I

    const-wide/16 v0, 0x7530

    iput-wide v0, p0, Lcom/bytedance/apm/config/c$a;->n:J

    new-instance v0, Lcom/bytedance/apm/alog/c;

    invoke-direct {v0}, Lcom/bytedance/apm/alog/c;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/config/c$a;->v:Lcom/bytedance/apm/alog/f;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/config/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/config/c$a;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/config/c$a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/config/c$a;->a:I

    return p0
.end method

.method static synthetic b(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->c:Z

    return p0
.end method

.method static synthetic c(Lcom/bytedance/apm/config/c$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c$a;->d:J

    return-wide v0
.end method

.method static synthetic d(Lcom/bytedance/apm/config/c$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c$a;->e:J

    return-wide v0
.end method

.method static synthetic e(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/trace/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/c$a;->f:Lcom/bytedance/apm/trace/a;

    return-object p0
.end method

.method static synthetic f(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->g:Z

    return p0
.end method

.method static synthetic g(Lcom/bytedance/apm/config/c$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c$a;->h:J

    return-wide v0
.end method

.method static synthetic h(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->i:Z

    return p0
.end method

.method static synthetic i(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->j:Z

    return p0
.end method

.method static synthetic j(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->k:Z

    return p0
.end method

.method static synthetic k(Lcom/bytedance/apm/config/c$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/config/c$a;->n:J

    return-wide v0
.end method

.method static synthetic l(Lcom/bytedance/apm/config/c$a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/config/c$a;->m:I

    return p0
.end method

.method static synthetic m(Lcom/bytedance/apm/config/c$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/c$a;->o:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic n(Lcom/bytedance/apm/config/c$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/c$a;->l:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic o(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/config/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/c$a;->s:Lcom/bytedance/apm/config/b;

    return-object p0
.end method

.method static synthetic p(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/launch/f;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/c$a;->t:Lcom/bytedance/apm/launch/f;

    return-object p0
.end method

.method static synthetic q(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->u:Z

    return p0
.end method

.method static synthetic r(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->p:Z

    return p0
.end method

.method static synthetic s(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->q:Z

    return p0
.end method

.method static synthetic t(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->r:Z

    return p0
.end method

.method static synthetic u(Lcom/bytedance/apm/config/c$a;)Lcom/bytedance/apm/alog/f;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/config/c$a;->v:Lcom/bytedance/apm/alog/f;

    return-object p0
.end method

.method static synthetic v(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->b:Z

    return p0
.end method

.method static synthetic w(Lcom/bytedance/apm/config/c$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/config/c$a;->w:Z

    return p0
.end method


# virtual methods
.method public a(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->w:Z

    return-object p0
.end method

.method public binderMonitor(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->k:Z

    return-object p0
.end method

.method public build()Lcom/bytedance/apm/config/c;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/config/c;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/config/c;-><init>(Lcom/bytedance/apm/config/c$a;)V

    return-object v0
.end method

.method public cacheBufferCount(I)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/config/c$a;->a:I

    return-object p0
.end method

.method public debugMode(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->p:Z

    return-object p0
.end method

.method public detectActivityLeak(Lcom/bytedance/apm/config/b;)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c$a;->s:Lcom/bytedance/apm/config/b;

    return-object p0
.end method

.method public enableDeviceInfoOnPerfData(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->r:Z

    return-object p0
.end method

.method public evilMethodThresholdMs(J)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/c$a;->h:J

    return-object p0
.end method

.method public fullFpsTracer(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->j:Z

    return-object p0
.end method

.method public ignoreNetMonitorUserAgentLabel(Ljava/lang/String;)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c$a;->o:Ljava/lang/String;

    return-object p0
.end method

.method public isInternalTest()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/config/c$a;->q:Z

    return v0
.end method

.method public launchInitConfig(Lcom/bytedance/apm/launch/f;)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c$a;->t:Lcom/bytedance/apm/launch/f;

    return-object p0
.end method

.method public limitEvilMethodDepth(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->i:Z

    return-object p0
.end method

.method public maxValidLaunchTimeMs(J)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/c$a;->e:J

    return-object p0
.end method

.method public maxValidPageLoadTimeMs(J)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/config/c$a;->d:J

    return-object p0
.end method

.method public pageTraceListener(Lcom/bytedance/apm/trace/a;)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c$a;->f:Lcom/bytedance/apm/trace/a;

    return-object p0
.end method

.method public processName(Ljava/lang/String;)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c$a;->l:Ljava/lang/String;

    return-object p0
.end method

.method public reportCacheExceptionEnable(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->b:Z

    return-object p0
.end method

.method public reportEvilMethodSwitch(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->g:Z

    return-object p0
.end method

.method public setAlogUploadStrategy(Lcom/bytedance/apm/alog/f;)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/config/c$a;->v:Lcom/bytedance/apm/alog/f;

    return-object p0
.end method

.method public setInternalTest(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->q:Z

    return-object p0
.end method

.method public supportMultiFrameRate(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->u:Z

    return-object p0
.end method

.method public traceExtraCollectTimeMs(J)Lcom/bytedance/apm/config/c$a;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-wide p1, p0, Lcom/bytedance/apm/config/c$a;->n:J

    return-object p0
.end method

.method public traceExtraFlag(I)Lcom/bytedance/apm/config/c$a;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput p1, p0, Lcom/bytedance/apm/config/c$a;->m:I

    return-object p0
.end method

.method public viewIdMonitorPageSwitch(Z)Lcom/bytedance/apm/config/c$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/config/c$a;->c:Z

    return-object p0
.end method
