.class public Lcom/bytedance/apm/perf/i;
.super Ljava/lang/Object;
.source "TemperatureDataManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/perf/i$a;
    }
.end annotation


# instance fields
.field private a:Landroid/content/BroadcastReceiver;

.field private b:Landroid/content/IntentFilter;

.field private c:Z

.field private d:F

.field private e:I

.field private f:I


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/bytedance/apm/perf/i;->a()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/perf/TemperatureDataManager$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/perf/i;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/i;F)F
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/perf/i;->d:F

    return p1
.end method

.method static synthetic a(Lcom/bytedance/apm/perf/i;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/perf/i;->e:I

    return p1
.end method

.method private a()V
    .locals 2

    new-instance v0, Lcom/bytedance/apm/perf/TemperatureDataManager$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/perf/TemperatureDataManager$1;-><init>(Lcom/bytedance/apm/perf/i;)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/i;->a:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/perf/i;->b:Landroid/content/IntentFilter;

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/perf/i;I)I
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/perf/i;->f:I

    return p1
.end method

.method public static getInstance()Lcom/bytedance/apm/perf/i;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/perf/i$a;->a()Lcom/bytedance/apm/perf/i;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getPlugged()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/perf/i;->f:I

    return v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/perf/i;->e:I

    return v0
.end method

.method public getTemperature()F
    .locals 1

    iget v0, p0, Lcom/bytedance/apm/perf/i;->d:F

    return v0
.end method

.method public isRegistered()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/perf/i;->c:Z

    return v0
.end method

.method public declared-synchronized registerTemperatureReceiver()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/perf/i;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/apm/perf/i;->c:Z

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/i;->a:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/bytedance/apm/perf/i;->b:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized unRegisterTemperatureReceiver()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/perf/i;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/perf/i;->a:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/perf/i;->c:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
