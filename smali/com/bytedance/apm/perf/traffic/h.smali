.class public Lcom/bytedance/apm/perf/traffic/h;
.super Ljava/lang/Object;
.source "TrafficStatisticWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/traffic/h$a;
    }
.end annotation


# instance fields
.field private a:Lcom/bytedance/apm/perf/traffic/c;


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    new-instance v0, Lcom/bytedance/apm/perf/traffic/e;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/traffic/e;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/bytedance/apm/perf/traffic/f;

    invoke-direct {v0}, Lcom/bytedance/apm/perf/traffic/f;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->init()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/perf/traffic/h$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/traffic/h;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/traffic/h;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/h$a;->a()Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0, p1}, Lcom/bytedance/apm/perf/traffic/c;->onStatusChange(Z)V

    return-void
.end method

.method public getBackBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getBackBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFrontBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getFrontBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMobileBackBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getMobileBackBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMobileBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getMobileBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMobileFrontBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getMobileFrontBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTotalBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getTotalBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getWifiBackBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getWifiBackBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getWifiBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getWifiBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public getWifiFrontBytes()J
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/perf/traffic/h;->a:Lcom/bytedance/apm/perf/traffic/c;

    invoke-interface {v0}, Lcom/bytedance/apm/perf/traffic/c;->getWifiFrontBytes()J

    move-result-wide v0

    return-wide v0
.end method
