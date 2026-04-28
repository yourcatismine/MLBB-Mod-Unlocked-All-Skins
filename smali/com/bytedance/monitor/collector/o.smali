.class public Lcom/bytedance/monitor/collector/o;
.super Ljava/lang/Object;
.source "PerfMonitorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/monitor/collector/o$b;,
        Lcom/bytedance/monitor/collector/o$a;
    }
.end annotation


# static fields
.field static volatile a:Z

.field private static c:Lcom/bytedance/monitor/collector/o$a;

.field private static volatile d:Lcom/bytedance/monitor/collector/o;


# instance fields
.field protected b:Lcom/bytedance/apm/thread/d;

.field private final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/b;",
            ">;"
        }
    .end annotation
.end field

.field private volatile f:Z

.field private volatile g:Z

.field private volatile h:Z

.field private volatile i:Z

.field private volatile j:Z

.field private volatile k:Z

.field private volatile l:Z

.field private m:Z

.field private n:Lcom/bytedance/monitor/collector/BinderMonitor;

.field private o:Lcom/bytedance/monitor/collector/p;

.field private p:Lcom/bytedance/monitor/collector/c;

.field private q:Lcom/bytedance/monitor/collector/i;

.field private r:Lcom/bytedance/monitor/collector/f;

.field private s:Lcom/bytedance/monitor/collector/g;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->f:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->g:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->h:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->i:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->k:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->l:Z

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->m:Z

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    new-instance v1, Lcom/bytedance/monitor/collector/o$1;

    invoke-direct {v1, p0}, Lcom/bytedance/monitor/collector/o$1;-><init>(Lcom/bytedance/monitor/collector/o;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/monitor/collector/o;
    .locals 2

    sget-object v0, Lcom/bytedance/monitor/collector/o;->d:Lcom/bytedance/monitor/collector/o;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/monitor/collector/o;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/monitor/collector/o;->d:Lcom/bytedance/monitor/collector/o;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/monitor/collector/o;

    invoke-direct {v1}, Lcom/bytedance/monitor/collector/o;-><init>()V

    sput-object v1, Lcom/bytedance/monitor/collector/o;->d:Lcom/bytedance/monitor/collector/o;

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
    sget-object v0, Lcom/bytedance/monitor/collector/o;->d:Lcom/bytedance/monitor/collector/o;

    return-object v0
.end method

.method public static isSoLoaded()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z

    return v0
.end method

.method public static declared-synchronized loadLibrary(Landroid/content/Context;)Z
    .locals 2

    const-class v0, Lcom/bytedance/monitor/collector/o;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/monitor/collector/o;->a:Z

    if-nez v1, :cond_1

    sget-object v1, Lcom/bytedance/monitor/collector/o;->c:Lcom/bytedance/monitor/collector/o$a;

    if-eqz v1, :cond_0

    const-string p0, "monitorcollector-lib"

    invoke-interface {v1, p0}, Lcom/bytedance/monitor/collector/o$a;->loadLibrary(Ljava/lang/String;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/monitor/collector/o;->a:Z

    goto :goto_0

    :cond_0
    const-string v1, "monitorcollector-lib"

    invoke-static {p0, v1}, Lcom/bytedance/monitor/util/jni/b;->loadLibrary(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    sput-boolean p0, Lcom/bytedance/monitor/collector/o;->a:Z

    :goto_0
    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->init()I

    :cond_1
    sget-boolean p0, Lcom/bytedance/monitor/collector/o;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static setSoLoader(Lcom/bytedance/monitor/collector/o$a;)V
    .locals 0

    sput-object p0, Lcom/bytedance/monitor/collector/o;->c:Lcom/bytedance/monitor/collector/o$a;

    return-void
.end method


# virtual methods
.method a()V
    .locals 4

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    invoke-static {}, Lcom/bytedance/apm/c;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    invoke-interface {v2}, Lcom/bytedance/monitor/collector/f;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v2

    invoke-interface {v2}, Lcom/bytedance/monitor/collector/f$a;->getNativeReference()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Lcom/bytedance/monitor/collector/g;->init(Landroid/content/Context;J)V

    invoke-virtual {p0}, Lcom/bytedance/monitor/collector/o;->startStackSampling()V

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->l:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f$a;->getNativeReference()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/monitor/collector/MonitorJni;->setAlogInstance(J)V

    :cond_2
    :goto_0
    return-void
.end method

.method a(Lcom/bytedance/monitor/collector/g;)V
    .locals 1

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->k:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, Lcom/bytedance/monitor/collector/g;->enableEvilMethodCollect(Z)V

    :cond_1
    return-void
.end method

.method public addCollector(Lcom/bytedance/monitor/collector/b;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->g:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/b;->start()V

    :cond_0
    return-void
.end method

.method declared-synchronized b()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->h:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f$a;->getNativeReference()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/monitor/collector/MonitorJni;->setAlogInstance(J)V

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->b:Lcom/bytedance/apm/thread/d;

    if-nez v0, :cond_2

    new-instance v0, Lcom/bytedance/apm/thread/d;

    const-string v1, "hyper_mode"

    invoke-direct {v0, v1}, Lcom/bytedance/apm/thread/d;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/monitor/collector/o;->b:Lcom/bytedance/apm/thread/d;

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->start()V

    :cond_2
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/g;->start()V

    :cond_3
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->startHyperMonitor()V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/b;->a()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->h:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method declared-synchronized c()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->stopHyperMonitor()V

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/g;->stop()V

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/b;->b()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->h:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public declared-synchronized closeLockStackFetch()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->m:Z

    invoke-static {v0}, Lcom/bytedance/monitor/collector/LockMonitorManager;->setOpenFetchStack(Z)V

    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_1

    :try_start_2
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doCloseLockStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_1
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public destory()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/b;->destroy()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public dumpBinderInfo()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/monitor/collector/BinderMonitor$a;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->n:Lcom/bytedance/monitor/collector/BinderMonitor;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/BinderMonitor;->getBinderInfoListCopy()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public dumpInfoToALog(JJJ)V
    .locals 9

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->h:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/bytedance/monitor/collector/b;

    instance-of v1, v2, Lcom/bytedance/monitor/collector/i;

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move-wide v3, p1

    move-wide v5, p3

    move-wide v7, p5

    invoke-virtual/range {v2 .. v8}, Lcom/bytedance/monitor/collector/b;->a(JJJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public dumpInfos()Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/b;->dumpInfo()Landroid/util/Pair;

    move-result-object v2

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-object v0
.end method

.method public dumpInfos(JJ)Lorg/json/JSONObject;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/bytedance/monitor/collector/o;->dumpInfos(JJZ)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public dumpInfos(JJZ)Lorg/json/JSONObject;
    .locals 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/b;

    if-eqz p5, :cond_0

    instance-of v3, v2, Lcom/bytedance/monitor/collector/i;

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/b;->dumpInfosRange(JJ)Landroid/util/Pair;

    move-result-object v2

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public dumpInfosAsMap()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/b;->dumpInfo()Landroid/util/Pair;

    move-result-object v2

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-object v0
.end method

.method public dumpLockInfo(Lcom/bytedance/monitor/collector/o$b;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/monitor/collector/o$2;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/monitor/collector/o$2;-><init>(Lcom/bytedance/monitor/collector/o;Lcom/bytedance/monitor/collector/o$b;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    return-void
.end method

.method public dumpSortedStackTrace(JJ)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/g;->dumpStack(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/monitor/collector/q;->getStackString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public dumpStackTrace(JJ)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/bytedance/monitor/collector/g;->dumpStack(JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFrameCallback()Lcom/bytedance/monitor/collector/i$c;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->q:Lcom/bytedance/monitor/collector/i;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/bytedance/monitor/collector/i;->f:Lcom/bytedance/monitor/collector/i$c;

    :goto_0
    return-object v0
.end method

.method public getLastMessageItem()Lcom/bytedance/monitor/collector/i$e;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->q:Lcom/bytedance/monitor/collector/i;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/i;->getLastItem()Lcom/bytedance/monitor/collector/i$e;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getLogInstance()Lcom/bytedance/monitor/collector/f$a;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v0

    return-object v0
.end method

.method public getLooperDispatchMonitor()Lcom/bytedance/monitor/collector/i;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->q:Lcom/bytedance/monitor/collector/i;

    return-object v0
.end method

.method public getThreadWithHandler()Lcom/bytedance/apm/thread/d;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->b:Lcom/bytedance/apm/thread/d;

    return-object v0
.end method

.method public init(Landroid/content/Context;Lcom/bytedance/monitor/collector/m;)V
    .locals 5

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->f:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->f:Z

    if-eqz v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    invoke-static {p1}, Lcom/bytedance/monitor/collector/o;->loadLibrary(Landroid/content/Context;)Z

    move-result p1

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->isEnableStackSampling()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->k:Z

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    iget-boolean v3, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    if-nez v3, :cond_2

    iget-boolean v3, p0, Lcom/bytedance/monitor/collector/o;->k:Z

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    invoke-interface {v0, v3}, Lcom/bytedance/monitor/collector/g;->enableEvilMethodCollect(Z)V

    :cond_3
    if-eqz p1, :cond_5

    invoke-static {}, Lcom/bytedance/monitor/collector/p;->init()V

    new-instance p1, Lcom/bytedance/monitor/collector/p;

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->getRunMode()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/bytedance/monitor/collector/p;-><init>(I)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o;->o:Lcom/bytedance/monitor/collector/p;

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->isEnableBinder()Z

    move-result p1

    if-eqz p1, :cond_4

    new-instance p1, Lcom/bytedance/monitor/collector/BinderMonitor;

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->getRunMode()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/bytedance/monitor/collector/BinderMonitor;-><init>(I)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o;->n:Lcom/bytedance/monitor/collector/BinderMonitor;

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/BinderMonitor;->c()V

    :cond_4
    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->isEnableAtrace()Z

    move-result p1

    if-eqz p1, :cond_5

    new-instance p1, Lcom/bytedance/monitor/collector/c;

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->getRunMode()I

    move-result v0

    invoke-direct {p1, v0}, Lcom/bytedance/monitor/collector/c;-><init>(I)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o;->p:Lcom/bytedance/monitor/collector/c;

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->getAtraceTag()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/bytedance/monitor/collector/c;->enableAtrace(J)V

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->isEnableLock()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/bytedance/monitor/collector/o;->p:Lcom/bytedance/monitor/collector/c;

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/c;->enableLock()V

    :cond_5
    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->isEnableLooperMonitor()Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Lcom/bytedance/monitor/collector/i;

    invoke-virtual {p2}, Lcom/bytedance/monitor/collector/m;->getRunMode()I

    move-result p2

    invoke-direct {p1, p2, v1}, Lcom/bytedance/monitor/collector/i;-><init>(IZ)V

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o;->q:Lcom/bytedance/monitor/collector/i;

    :cond_6
    iput-boolean v2, p0, Lcom/bytedance/monitor/collector/o;->f:Z

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public declared-synchronized initALogInstance()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->l:Z

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f;->getLogInstance()Lcom/bytedance/monitor/collector/f$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/f$a;->getNativeReference()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/monitor/collector/MonitorJni;->setAlogInstance(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public onReady()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->i:Z

    return-void
.end method

.method public declared-synchronized openLockStackFetch()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->m:Z

    invoke-static {v0}, Lcom/bytedance/monitor/collector/LockMonitorManager;->setOpenFetchStack(Z)V

    sget-boolean v0, Lcom/bytedance/monitor/collector/o;->a:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_1

    :try_start_2
    invoke-static {}, Lcom/bytedance/monitor/collector/MonitorJni;->doOpenLockStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_1
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public refreshMonitorConfig(I)V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/b;

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, Lcom/bytedance/monitor/collector/b;->refreshConfig(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public removeCollector(Lcom/bytedance/monitor/collector/b;)V
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Lcom/bytedance/monitor/collector/b;->destroy()V

    :cond_0
    return-void
.end method

.method public setEvilMethodEnable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/monitor/collector/o;->j:Z

    return-void
.end method

.method public setHyperMonitor(Lcom/bytedance/monitor/collector/f;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/monitor/collector/o;->r:Lcom/bytedance/monitor/collector/f;

    return-void
.end method

.method public setProcALogMode(Z)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->o:Lcom/bytedance/monitor/collector/p;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/bytedance/monitor/collector/p;->setALogCollectMode(Z)V

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v1}, Lcom/bytedance/monitor/collector/b;->start()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->g:Z

    return-void
.end method

.method public startStackSampling()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->k:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/g;->start()V

    :cond_0
    return-void
.end method

.method public stop()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/monitor/collector/o;->e:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/monitor/collector/b;

    invoke-virtual {v2}, Lcom/bytedance/monitor/collector/b;->stop()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iput-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->g:Z

    return-void
.end method

.method public stopStackSampling()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/monitor/collector/o;->k:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/monitor/collector/o;->s:Lcom/bytedance/monitor/collector/g;

    invoke-interface {v0}, Lcom/bytedance/monitor/collector/g;->stop()V

    :cond_0
    return-void
.end method
