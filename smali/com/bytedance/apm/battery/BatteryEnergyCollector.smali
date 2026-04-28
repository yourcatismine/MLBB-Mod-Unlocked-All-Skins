.class public Lcom/bytedance/apm/battery/BatteryEnergyCollector;
.super Lcom/bytedance/apm/perf/a;
.source "BatteryEnergyCollector.java"

# interfaces
.implements Lcom/bytedance/apm/battery/internal/c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;,
        Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;,
        Lcom/bytedance/apm/battery/BatteryEnergyCollector$b;
    }
.end annotation


# static fields
.field private static final c:Ljava/lang/String; = "BatteryEnergyCollector"

.field private static final d:I = 0xbb8

.field private static final e:J = 0x1d4c0L


# instance fields
.field private f:Z

.field private g:I

.field private h:J

.field private i:Ljava/lang/String;

.field private j:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;",
            ">;"
        }
    .end annotation
.end field

.field private final k:Ljava/lang/Object;

.field private l:J

.field private m:F

.field private n:J

.field private o:J

.field private p:Z

.field private q:Lcom/bytedance/apm/perf/traffic/h;

.field private r:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private s:Lcom/ss/thor/c;


# direct methods
.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lcom/bytedance/apm/perf/a;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->j:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k:Ljava/lang/Object;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->l:J

    const/4 v2, 0x0

    iput v2, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->m:F

    iput-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->n:J

    iput-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->o:J

    invoke-static {}, Lcom/bytedance/apm/perf/traffic/h;->getInstance()Lcom/bytedance/apm/perf/traffic/h;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->q:Lcom/bytedance/apm/perf/traffic/h;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;-><init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->s:Lcom/ss/thor/c;

    const-string v0, "battery"

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->a(Landroid/content/Context;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;F)F
    .locals 0

    iput p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->m:F

    return p1
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->n:J

    return-wide p1
.end method

.method private a(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;

    invoke-direct {v2, p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$PowerConnectionReceiver;-><init>(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v1, "status"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x5

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->p:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    :cond_2
    iput-boolean v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->p:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/battery/BatteryEnergyCollector;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->p:Z

    return p1
.end method

.method static synthetic b(Lcom/bytedance/apm/battery/BatteryEnergyCollector;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->o:J

    return-wide p1
.end method

.method static synthetic b(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f()Z

    move-result p0

    return p0
.end method

.method static synthetic e(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->p:Z

    return p0
.end method

.method static synthetic f(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g()V

    return-void
.end method

.method static synthetic g(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->l:J

    return-wide v0
.end method

.method private g()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    invoke-static {}, Lcom/ss/thor/b;->stop()V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h()V

    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/battery/BatteryEnergyCollector;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$b;->a()Lcom/bytedance/apm/battery/BatteryEnergyCollector;

    move-result-object v0

    return-object v0
.end method

.method static synthetic h(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Lcom/bytedance/apm/perf/traffic/h;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->q:Lcom/bytedance/apm/perf/traffic/h;

    return-object p0
.end method

.method private h()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->l:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->m:F

    return-void
.end method

.method static synthetic i(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static synthetic j(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J
    .locals 4

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->l:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->l:J

    return-wide v0
.end method

.method static synthetic k(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)F
    .locals 0

    iget p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->m:F

    return p0
.end method

.method static synthetic l(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->n:J

    return-wide v0
.end method

.method static synthetic m(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->o:J

    return-wide v0
.end method

.method static synthetic n(Lcom/bytedance/apm/battery/BatteryEnergyCollector;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->j:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method


# virtual methods
.method protected a(Lorg/json/JSONObject;)V
    .locals 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const-string v0, "energy_enable"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    iput-boolean v2, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f:Z

    if-eqz v2, :cond_1

    const-string v0, "battery_energy_sample_interval"

    const/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g:I

    const-string v0, "battery_energy_upload_interval"

    const-wide/32 v1, 0x1d4c0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h:J

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->unregister(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :goto_0
    return-void
.end method

.method protected a()Z
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected b()J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h:J

    return-wide v0
.end method

.method protected c()V
    .locals 0

    invoke-super {p0}, Lcom/bytedance/apm/perf/a;->c()V

    return-void
.end method

.method public endSceneMonitor(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    invoke-static {}, Lcom/ss/thor/b;->stop()V

    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onBackground(Landroid/app/Activity;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/bytedance/apm/thread/b;->removeTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    iget-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g()V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/apm/perf/a;->onFront(Landroid/app/Activity;)V

    return-void
.end method

.method public onLocRequest(J)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method protected onStart()V
    .locals 8

    invoke-super {p0}, Lcom/bytedance/apm/perf/a;->onStart()V

    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "scene"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "current"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;

    invoke-virtual {v3}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->a()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {v5, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v2, "capacity"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;

    invoke-virtual {v3}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->getCurrentCapacity()J

    move-result-wide v3

    invoke-virtual {v5, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "cpu_time"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;

    invoke-virtual {v3}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->b()J

    move-result-wide v3

    invoke-virtual {v7, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "traffic"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;

    invoke-virtual {v3}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->c()J

    move-result-wide v3

    invoke-virtual {v7, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "loc"

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;

    invoke-virtual {v1}, Lcom/bytedance/apm/battery/BatteryEnergyCollector$a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lcom/bytedance/apm/data/type/f;

    const-string v3, "battery"

    const-string v4, ""

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/apm/data/type/f;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/apm/data/pipeline/a;->getInstance()Lcom/bytedance/apm/data/pipeline/a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/bytedance/apm/data/pipeline/a;->handle(Lcom/bytedance/apm/data/b;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    nop

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method

.method public startSceneMonitor(Ljava/lang/String;)V
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->f()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->p:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->k:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->s:Lcom/ss/thor/c;

    iget v3, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->g:I

    const/4 v4, 0x5

    invoke-static {v1, v2, v4, v3}, Lcom/ss/thor/b;->start(Landroid/content/Context;Lcom/ss/thor/c;II)V

    iget-object v1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/bytedance/apm/thread/b;->addTimeTask(Lcom/bytedance/apm/thread/b$b;)V

    :cond_1
    iput-object p1, p0, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->i:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/apm/battery/BatteryEnergyCollector;->h()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    return-void
.end method
