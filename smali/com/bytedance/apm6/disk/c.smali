.class public Lcom/bytedance/apm6/disk/c;
.super Ljava/lang/Object;
.source "DiskCollector.java"


# static fields
.field private static a:Lcom/bytedance/apm6/disk/c; = null

.field private static final c:Ljava/lang/String; = "monitor_config"

.field private static final d:Ljava/lang/String; = "check_disk_last_time"


# instance fields
.field private b:Lcom/bytedance/apm6/disk/config/a;

.field private volatile e:Z

.field private volatile f:Z

.field private g:Lcom/bytedance/apm6/util/timetask/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/disk/c;

    invoke-direct {v0}, Lcom/bytedance/apm6/disk/c;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/disk/c;->a:Lcom/bytedance/apm6/disk/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/disk/c;)Lcom/bytedance/apm6/disk/config/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/c;->b:Lcom/bytedance/apm6/disk/config/a;

    return-object p0
.end method

.method private declared-synchronized a()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/disk/c;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/bytedance/apm6/disk/c;->b:Lcom/bytedance/apm6/disk/config/a;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/bytedance/apm6/disk/config/a;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm6/disk/c;->b:Lcom/bytedance/apm6/disk/config/a;

    invoke-virtual {v0}, Lcom/bytedance/apm6/disk/config/a;->isSample()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_2

    monitor-exit p0

    return-void

    :cond_2
    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lcom/bytedance/apm6/disk/c;->f:Z

    new-instance v0, Lcom/bytedance/apm6/disk/c$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm6/disk/c$1;-><init>(Lcom/bytedance/apm6/disk/c;)V

    iput-object v0, p0, Lcom/bytedance/apm6/disk/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/disk/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic b(Lcom/bytedance/apm6/disk/c;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/disk/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm6/disk/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/disk/c;->a:Lcom/bytedance/apm6/disk/c;

    return-object v0
.end method


# virtual methods
.method public init()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm6/disk/c;->e:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/disk/c;->e:Z

    const-class v0, Lcom/bytedance/apm6/disk/config/b;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/disk/config/b;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bytedance/apm6/disk/config/b;->getConfig()Lcom/bytedance/apm6/disk/config/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/disk/c;->updateConfig(Lcom/bytedance/apm6/disk/config/a;)V

    :cond_1
    return-void
.end method

.method public setDiskCheckListener(Lcom/bytedance/apm/listener/e;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/disk/e;->getInstance()Lcom/bytedance/apm6/disk/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/apm6/disk/e;->setListener(Lcom/bytedance/apm/listener/e;)V

    return-void
.end method

.method public declared-synchronized updateConfig(Lcom/bytedance/apm6/disk/config/a;)V
    .locals 3

    const-string v0, "updateConfig:"

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm6/disk/c;->b:Lcom/bytedance/apm6/disk/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "APM-Disk"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    iget-boolean p1, p0, Lcom/bytedance/apm6/disk/c;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_2

    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    const-class p1, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {p1}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/apm6/service/lifecycle/a;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Lcom/bytedance/apm6/disk/c;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :cond_4
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
