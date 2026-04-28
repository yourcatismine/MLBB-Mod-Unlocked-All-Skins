.class public Lcom/bytedance/apm/block/g;
.super Ljava/lang/Object;
.source "FluencyMonitor.java"


# static fields
.field public static final ASCRIBE:I = 0x65

.field public static final NORMAL:I = 0x0

.field public static final OFFLINE:I = 0xb

.field public static final TURNOFF:I = 0x3e9

.field private static volatile a:Lcom/bytedance/apm/block/g;


# instance fields
.field private b:I


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/block/g;->b:I

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/block/g;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/block/g;->a:Lcom/bytedance/apm/block/g;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm/block/g;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/block/g;->a:Lcom/bytedance/apm/block/g;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm/block/g;

    invoke-direct {v1}, Lcom/bytedance/apm/block/g;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/g;->a:Lcom/bytedance/apm/block/g;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/apm/block/g;->a:Lcom/bytedance/apm/block/g;

    return-object v0
.end method

.method public static getMode(I)I
    .locals 1

    const/16 v0, 0xb

    if-eq p0, v0, :cond_2

    const/16 v0, 0x65

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3e9

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x3

    return p0

    :cond_2
    const/4 p0, 0x2

    return p0
.end method

.method public static getMode(Lorg/json/JSONObject;)I
    .locals 3

    const-string v0, "smooth"

    const-string v1, "block_monitor_mode"

    const-string v2, "performance_modules"

    invoke-static {p0, v2, v0, v1}, Lcom/bytedance/apm/util/l;->optInt(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    const/16 v0, 0xb

    if-eq p0, v0, :cond_2

    const/16 v0, 0x65

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3e9

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x3

    return p0

    :cond_2
    const/4 p0, 0x2

    return p0
.end method


# virtual methods
.method public init()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/block/g$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/block/g$1;-><init>(Lcom/bytedance/apm/block/g;)V

    invoke-static {v0}, Lcom/bytedance/apm/npth/a;->addNpthUserData(Lcom/bytedance/apm/npth/a$a;)V

    return-void
.end method

.method public onReady()V
    .locals 1

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->onReady()V

    return-void
.end method

.method public onRefresh(IZ)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/apm/block/g;->getMode(I)I

    move-result p1

    iput p1, p0, Lcom/bytedance/apm/block/g;->b:I

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object p1

    iget p2, p0, Lcom/bytedance/apm/block/g;->b:I

    invoke-virtual {p1, p2}, Lcom/bytedance/monitor/collector/o;->refreshMonitorConfig(I)V

    return-void
.end method
