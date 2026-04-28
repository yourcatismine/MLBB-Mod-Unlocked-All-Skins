.class public Lcom/bytedance/apm6/hub/config/internal/b;
.super Ljava/lang/Object;
.source "ConfigManager.java"


# static fields
.field private static volatile a:Lcom/bytedance/apm6/hub/config/internal/b;


# instance fields
.field private volatile b:Z

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/hub/config/internal/c;",
            ">;"
        }
    .end annotation
.end field

.field private volatile d:Lorg/json/JSONObject;

.field private e:Z

.field private volatile f:Z

.field private g:Lcom/bytedance/apm6/util/timetask/a;

.field private h:Lcom/bytedance/services/slardar/config/IConfigManager;

.field private i:Lcom/bytedance/apm6/util/timetask/a;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->b:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/internal/b;Lcom/bytedance/apm6/util/timetask/a;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/internal/b;->i:Lcom/bytedance/apm6/util/timetask/a;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/internal/b;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->d:Lorg/json/JSONObject;

    return-object p0
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->h:Lcom/bytedance/services/slardar/config/IConfigManager;

    if-nez v0, :cond_0

    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->h:Lcom/bytedance/services/slardar/config/IConfigManager;

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->h:Lcom/bytedance/services/slardar/config/IConfigManager;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v0}, Lcom/bytedance/services/slardar/config/IConfigManager;->queryConfig()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initConfig:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "APM-Config"

    invoke-static {v2, v1}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :try_start_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lorg/json/JSONObject;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm6/hub/config/internal/b;Lorg/json/JSONObject;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/internal/b;->a(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method private a(Lorg/json/JSONObject;Z)V
    .locals 1

    invoke-static {p1}, Lcom/bytedance/apm6/util/f;->isEmpty(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/apm6/hub/config/internal/b;->d:Lorg/json/JSONObject;

    iput-boolean p2, p0, Lcom/bytedance/apm6/hub/config/internal/b;->e:Z

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm6/hub/config/internal/b;->b(Lorg/json/JSONObject;Z)V

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm6/hub/config/internal/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/hub/config/internal/b;->a()V

    return-void
.end method

.method private b(Lorg/json/JSONObject;Z)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->f:Z

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->c:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm6/hub/config/internal/c;

    :try_start_0
    invoke-interface {v1, p1, p2}, Lcom/bytedance/apm6/hub/config/internal/c;->onConfigChanged(Lorg/json/JSONObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm6/hub/config/internal/b;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->g:Lcom/bytedance/apm6/util/timetask/a;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm6/hub/config/internal/b;)Lcom/bytedance/apm6/util/timetask/a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->i:Lcom/bytedance/apm6/util/timetask/a;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/apm6/hub/config/internal/b;
    .locals 2

    sget-object v0, Lcom/bytedance/apm6/hub/config/internal/b;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/apm6/hub/config/internal/b;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm6/hub/config/internal/b;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/apm6/hub/config/internal/b;

    invoke-direct {v1}, Lcom/bytedance/apm6/hub/config/internal/b;-><init>()V

    sput-object v1, Lcom/bytedance/apm6/hub/config/internal/b;->a:Lcom/bytedance/apm6/hub/config/internal/b;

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
    sget-object v0, Lcom/bytedance/apm6/hub/config/internal/b;->a:Lcom/bytedance/apm6/hub/config/internal/b;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized init()V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->b:Z

    invoke-static {}, Lcom/bytedance/apm6/foundation/context/a;->isMainProcess()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/bytedance/apm6/hub/config/internal/b$1;

    const-wide/16 v3, 0x1f4

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/apm6/hub/config/internal/b$1;-><init>(Lcom/bytedance/apm6/hub/config/internal/b;JJ)V

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->g:Lcom/bytedance/apm6/util/timetask/a;

    sget-object v0, Lcom/bytedance/apm6/util/timetask/c;->LIGHT_WEIGHT:Lcom/bytedance/apm6/util/timetask/c;

    invoke-static {v0}, Lcom/bytedance/apm6/util/timetask/b;->getInstance(Lcom/bytedance/apm6/util/timetask/c;)Lcom/bytedance/apm6/util/timetask/b;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm6/hub/config/internal/b;->g:Lcom/bytedance/apm6/util/timetask/a;

    invoke-virtual {v0, v1}, Lcom/bytedance/apm6/util/timetask/b;->sendTask(Lcom/bytedance/apm6/util/timetask/a;)V

    :cond_1
    const-class v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    invoke-static {v0}, Lcom/bytedance/news/common/service/manager/e;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/services/slardar/config/IConfigManager;

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->h:Lcom/bytedance/services/slardar/config/IConfigManager;

    new-instance v1, Lcom/bytedance/apm6/hub/config/internal/b$2;

    invoke-direct {v1, p0}, Lcom/bytedance/apm6/hub/config/internal/b$2;-><init>(Lcom/bytedance/apm6/hub/config/internal/b;)V

    invoke-interface {v0, v1}, Lcom/bytedance/services/slardar/config/IConfigManager;->registerConfigListener(Lcom/bytedance/services/slardar/config/a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public registerConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->c:Ljava/util/List;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->c:Ljava/util/List;

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->c:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    iget-boolean v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->f:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->d:Lorg/json/JSONObject;

    iget-boolean v1, p0, Lcom/bytedance/apm6/hub/config/internal/b;->e:Z

    invoke-interface {p1, v0, v1}, Lcom/bytedance/apm6/hub/config/internal/c;->onConfigChanged(Lorg/json/JSONObject;Z)V

    :cond_3
    return-void
.end method

.method public removeConfigListener(Lcom/bytedance/apm6/hub/config/internal/c;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/hub/config/internal/b;->c:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method
