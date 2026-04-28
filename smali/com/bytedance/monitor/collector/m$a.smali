.class public Lcom/bytedance/monitor/collector/m$a;
.super Ljava/lang/Object;
.source "MonitorConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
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
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/monitor/collector/m$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/m$a;->a:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/monitor/collector/m$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/m$a;->b:Z

    return p0
.end method

.method static synthetic c(Lcom/bytedance/monitor/collector/m$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/m$a;->d:Z

    return p0
.end method

.method static synthetic d(Lcom/bytedance/monitor/collector/m$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/m$a;->c:Z

    return p0
.end method

.method static synthetic e(Lcom/bytedance/monitor/collector/m$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/m$a;->f:J

    return-wide v0
.end method

.method static synthetic f(Lcom/bytedance/monitor/collector/m$a;)I
    .locals 0

    iget p0, p0, Lcom/bytedance/monitor/collector/m$a;->g:I

    return p0
.end method

.method static synthetic g(Lcom/bytedance/monitor/collector/m$a;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/monitor/collector/m$a;->e:Z

    return p0
.end method


# virtual methods
.method public alogRef(J)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/monitor/collector/m$a;->h:J

    return-object p0
.end method

.method public atraceTag(J)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/monitor/collector/m$a;->f:J

    return-object p0
.end method

.method public build()Lcom/bytedance/monitor/collector/m;
    .locals 1

    new-instance v0, Lcom/bytedance/monitor/collector/m;

    invoke-direct {v0, p0}, Lcom/bytedance/monitor/collector/m;-><init>(Lcom/bytedance/monitor/collector/m$a;)V

    return-object v0
.end method

.method public enableAtrace(Z)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/m$a;->a:Z

    return-object p0
.end method

.method public enableBinder(Z)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/m$a;->b:Z

    return-object p0
.end method

.method public enableLock(Z)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/m$a;->c:Z

    return-object p0
.end method

.method public enableLooperMonitor(Z)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/m$a;->d:Z

    return-object p0
.end method

.method public enableStackSampling(Z)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/m$a;->e:Z

    return-object p0
.end method

.method public runMode(I)Lcom/bytedance/monitor/collector/m$a;
    .locals 0

    iput p1, p0, Lcom/bytedance/monitor/collector/m$a;->g:I

    return-object p0
.end method
