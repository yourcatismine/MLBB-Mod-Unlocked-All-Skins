.class public Lcom/bytedance/apm6/fd/c;
.super Ljava/lang/Object;
.source "FdCollector.java"


# static fields
.field private static final a:J = 0x124f80L

.field private static b:Lcom/bytedance/apm6/fd/c;


# instance fields
.field private c:Lcom/bytedance/apm6/fd/config/a;

.field private volatile d:Z

.field private volatile e:Z

.field private volatile f:Z

.field private g:Lcom/bytedance/apm6/util/timetask/a;

.field private h:Lcom/bytedance/services/apm/api/IFdCheck;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm6/fd/c;

    invoke-direct {v0}, Lcom/bytedance/apm6/fd/c;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/fd/c;->b:Lcom/bytedance/apm6/fd/c;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/fd/c;->f:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/fd/c;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/fd/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm6/fd/c;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/fd/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    return-object p1
.end method

.method private declared-synchronized a()V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/fd/c;->f:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c;->c:Lcom/bytedance/apm6/fd/config/a;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/apm6/fd/config/a;->isSampled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/apm6/fd/c;->e:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/fd/c;->e:Z

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    new-instance v7, Lcom/bytedance/apm6/fd/c$2;

    const-wide/16 v3, 0x0

    iget-object v1, p0, Lcom/bytedance/apm6/fd/c;->c:Lcom/bytedance/apm6/fd/config/a;

    invoke-virtual {v1}, Lcom/bytedance/apm6/fd/config/a;->getCollectIntervalMs()J

    move-result-wide v5

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/apm6/fd/c$2;-><init>(Lcom/bytedance/apm6/fd/c;JJ)V

    invoke-virtual {v0, v7}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic a(Lcom/bytedance/apm6/fd/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm6/fd/c;->f:Z

    return p1
.end method

.method private b()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c;->c:Lcom/bytedance/apm6/fd/config/a;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-class v0, Lcom/bytedance/apm6/service/lifecycle/a;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/service/lifecycle/a;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bytedance/apm6/service/lifecycle/a;->isForeground()Z

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0}, Lcom/bytedance/apm6/fd/c;->c()I

    move-result v1

    if-lez v1, :cond_2

    int-to-long v2, v1

    iget-object v4, p0, Lcom/bytedance/apm6/fd/c;->c:Lcom/bytedance/apm6/fd/config/a;

    invoke-virtual {v4}, Lcom/bytedance/apm6/fd/config/a;->getFdCountThreshold()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-gez v6, :cond_2

    new-instance v2, Lcom/bytedance/apm6/fd/d;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3, v0}, Lcom/bytedance/apm6/fd/d;-><init>(ILjava/util/List;Z)V

    invoke-static {v2}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/bytedance/apm6/fd/c;->d()Lcom/bytedance/services/apm/api/IFdCheck;

    move-result-object v2

    if-nez v2, :cond_3

    return-void

    :cond_3
    new-instance v3, Lcom/bytedance/apm6/fd/d;

    invoke-interface {v2}, Lcom/bytedance/services/apm/api/IFdCheck;->getFdList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v3, v1, v2, v0}, Lcom/bytedance/apm6/fd/d;-><init>(ILjava/util/List;Z)V

    invoke-static {v3}, Lcom/bytedance/apm6/monitor/b;->record(Lcom/bytedance/apm6/monitor/c;)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/fd/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/fd/c;->a()V

    return-void
.end method

.method private c()I
    .locals 4

    const-string v0, "/proc/"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    :try_start_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/fd"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v0, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic c(Lcom/bytedance/apm6/fd/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/fd/c;->b()V

    return-void
.end method

.method private d()Lcom/bytedance/services/apm/api/IFdCheck;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm6/fd/c;->h:Lcom/bytedance/services/apm/api/IFdCheck;

    if-nez v0, :cond_0

    const-class v0, Lcom/bytedance/services/apm/api/IFdCheck;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/apm/api/IFdCheck;

    iput-object v0, p0, Lcom/bytedance/apm6/fd/c;->h:Lcom/bytedance/services/apm/api/IFdCheck;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/fd/c;->h:Lcom/bytedance/services/apm/api/IFdCheck;

    return-object v0
.end method

.method public static getInstance()Lcom/bytedance/apm6/fd/c;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/fd/c;->b:Lcom/bytedance/apm6/fd/c;

    return-object v0
.end method


# virtual methods
.method public init()V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/apm6/fd/c;->d:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/fd/c;->d:Z

    const-class v0, Lcom/bytedance/apm6/fd/config/b;

    invoke-static {v0}, Lcom/bytedance/apm6/service/d;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/apm6/fd/config/b;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bytedance/apm6/fd/config/b;->getConfig()Lcom/bytedance/apm6/fd/config/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/apm6/fd/c;->updateConfig(Lcom/bytedance/apm6/fd/config/a;)V

    :cond_1
    new-instance v0, Lcom/bytedance/apm6/fd/c$1;

    const-wide/32 v1, 0x124f80

    invoke-direct {v0, p0, v1, v2}, Lcom/bytedance/apm6/fd/c$1;-><init>(Lcom/bytedance/apm6/fd/c;J)V

    iput-object v0, p0, Lcom/bytedance/apm6/fd/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/fd/c;->g:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    return-void
.end method

.method public declared-synchronized updateConfig(Lcom/bytedance/apm6/fd/config/a;)V
    .locals 3

    const-string v0, "updateConfig:"

    monitor-enter p0

    if-nez p1, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_0
    iput-object p1, p0, Lcom/bytedance/apm6/fd/c;->c:Lcom/bytedance/apm6/fd/config/a;

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "APM-FD"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-direct {p0}, Lcom/bytedance/apm6/fd/c;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
