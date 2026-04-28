.class public Lcom/bytedance/framwork/core/sdklib/net/a;
.super Ljava/lang/Object;
.source "DefaultLogSendImpl.java"

# interfaces
.implements Lcom/bytedance/framwork/core/sdklib/net/b;


# instance fields
.field a:Lcom/bytedance/framwork/core/sdklog/a;

.field b:Ljava/lang/String;

.field c:I

.field volatile d:J

.field e:Z

.field f:I

.field g:Landroid/content/Context;

.field h:Ljava/lang/String;

.field i:I

.field volatile j:J

.field volatile k:J

.field l:Ljava/lang/String;

.field private m:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    iput-object p2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->g:Landroid/content/Context;

    new-instance v4, Lcom/bytedance/framwork/core/sdklib/net/a$1;

    invoke-direct {v4, p0, p2}, Lcom/bytedance/framwork/core/sdklib/net/a$1;-><init>(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V

    new-instance v5, Lcom/bytedance/framwork/core/sdklib/net/a$2;

    invoke-direct {v5, p0, p2}, Lcom/bytedance/framwork/core/sdklib/net/a$2;-><init>(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V

    new-instance v0, Lcom/bytedance/framwork/core/sdklib/net/a$3;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    move-object v1, v0

    move-object v2, p0

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/framwork/core/sdklib/net/a$3;-><init>(Lcom/bytedance/framwork/core/sdklib/net/a;Landroid/content/Context;Lcom/bytedance/framwork/core/sdklog/a$b;Lcom/bytedance/framwork/core/sdklog/a$c;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->a:Lcom/bytedance/framwork/core/sdklog/a;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdklib/net/a;)J
    .locals 2

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method private a()V
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-wide/32 v2, 0x493e0

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    goto :goto_0

    :cond_1
    if-ne v0, v1, :cond_2

    const-wide/32 v2, 0xdbba0

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    const-wide/32 v3, 0x1b7740

    if-ne v0, v2, :cond_3

    iput-wide v3, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    goto :goto_0

    :cond_3
    iput-wide v3, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    :goto_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setCollectDelay(J)V

    return-void
.end method

.method private a(J)V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    iput-wide p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->k:J

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {p1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object p1

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->k:J

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setCollectDelay(J)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdklib/net/a;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(J)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdklib/net/a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/framwork/core/sdklib/net/a;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->l:Ljava/lang/String;

    return-void
.end method

.method private b()V
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-wide/16 v2, 0x7530

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    goto :goto_0

    :cond_1
    if-ne v0, v1, :cond_2

    const-wide/32 v2, 0xea60

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    const-wide/32 v2, 0x1d4c0

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    if-ne v0, v2, :cond_4

    const-wide/32 v2, 0x3a980

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    goto :goto_0

    :cond_4
    const-wide/32 v2, 0x493e0

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    iget v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    :goto_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setCollectDelay(J)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/framwork/core/sdklib/net/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->c()V

    return-void
.end method

.method private c()V
    .locals 4

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->restoreCollectDelay()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setStopCollect(Z)V

    iput v1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->f:I

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    iput v1, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->i:I

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    iput-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->k:J

    return-void
.end method

.method static synthetic c(Lcom/bytedance/framwork/core/sdklib/net/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->d()V

    return-void
.end method

.method private d()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->a()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setStopCollect(Z)V

    return-void
.end method

.method static synthetic d(Lcom/bytedance/framwork/core/sdklib/net/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->e()V

    return-void
.end method

.method private e()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setStopCollect(Z)V

    return-void
.end method

.method static synthetic e(Lcom/bytedance/framwork/core/sdklib/net/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->f()V

    return-void
.end method

.method private f()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->a()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->setStopCollect(Z)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->deleteAllLogs()V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitorUtils;->getInstance(Ljava/lang/String;)Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdkmonitor/SDKMonitor;->dropAllData()V

    return-void
.end method

.method static synthetic f(Lcom/bytedance/framwork/core/sdklib/net/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->a()V

    return-void
.end method

.method private g()J
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->m:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    iget-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->d:J

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->j:J

    :goto_0
    iget-wide v2, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->k:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    goto :goto_1

    :cond_2
    iget-wide v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->k:J

    :goto_1
    return-wide v0
.end method

.method static synthetic g(Lcom/bytedance/framwork/core/sdklib/net/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/net/a;->b()V

    return-void
.end method


# virtual methods
.method public logStopCollectSwitch()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public send(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->a:Lcom/bytedance/framwork/core/sdklog/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/framwork/core/sdklog/a;->enqueue(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public setLastSuccessChannel(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/net/a;->a:Lcom/bytedance/framwork/core/sdklog/a;

    invoke-virtual {v0, p1}, Lcom/bytedance/framwork/core/sdklog/a;->setLastSuccessChannel(Ljava/lang/String;)V

    return-void
.end method
