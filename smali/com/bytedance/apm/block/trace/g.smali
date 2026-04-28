.class public Lcom/bytedance/apm/block/trace/g;
.super Ljava/lang/Object;
.source "MainThreadMonitor.java"

# interfaces
.implements Lcom/bytedance/apm/block/trace/b;
.implements Lcom/bytedance/services/apm/api/IActivityLifeObserver;


# static fields
.field public static final CALLBACK_INPUT:I = 0x0

.field private static final c:Ljava/lang/String; = "MainThreadMonitor"

.field private static final d:Ljava/lang/String; = "addCallbackLocked"

.field private static final e:Ljava/lang/String; = "FRAME_CALLBACK_TOKEN"

.field private static final s:Lcom/bytedance/apm/block/trace/g;


# instance fields
.field final a:Lcom/bytedance/apm/thread/d;

.field b:Ljava/lang/Runnable;

.field private volatile f:Z

.field private g:[J

.field private final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm/block/a;",
            ">;"
        }
    .end annotation
.end field

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Ljava/lang/Object;

.field private m:[Ljava/lang/Object;

.field public final mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

.field private n:[J

.field private o:Ljava/lang/reflect/Method;

.field private p:Landroid/view/Choreographer;

.field private q:Z

.field private r:J

.field private t:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/apm/block/trace/g;

    invoke-direct {v0}, Lcom/bytedance/apm/block/trace/g;-><init>()V

    sput-object v0, Lcom/bytedance/apm/block/trace/g;->s:Lcom/bytedance/apm/block/trace/g;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm/block/trace/f;

    invoke-direct {v0}, Lcom/bytedance/apm/block/trace/f;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/g;->mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

    const/4 v0, 0x4

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/g;->g:[J

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->i:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->j:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->k:Z

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->q:Z

    new-instance v0, Lcom/bytedance/apm/thread/d;

    const-string v1, "looper_monitor"

    invoke-direct {v0, v1}, Lcom/bytedance/apm/thread/d;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/bytedance/apm/block/trace/g;->r:J

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->start()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g;->l:Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/block/trace/g;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/apm/block/trace/g;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g;->o:Ljava/lang/reflect/Method;

    return-object p1
.end method

.method private varargs a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a()V
    .locals 20

    move-object/from16 v6, p0

    iget-boolean v14, v6, Lcom/bytedance/apm/block/trace/g;->j:Z

    iget-boolean v0, v6, Lcom/bytedance/apm/block/trace/g;->i:Z

    if-eqz v0, :cond_2

    if-eqz v14, :cond_2

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/apm/block/trace/g;->c()V

    sget-wide v4, Lcom/bytedance/monitor/collector/a;->uptime:J

    iget-wide v2, v6, Lcom/bytedance/apm/block/trace/g;->r:J

    iget-object v0, v6, Lcom/bytedance/apm/block/trace/g;->n:[J

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->getFrameCallback()Lcom/bytedance/monitor/collector/i$c;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/monitor/collector/o;->getInstance()Lcom/bytedance/monitor/collector/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/monitor/collector/o;->getFrameCallback()Lcom/bytedance/monitor/collector/i$c;

    move-result-object v0

    iget-object v1, v6, Lcom/bytedance/apm/block/trace/g;->n:[J

    invoke-interface {v0, v1}, Lcom/bytedance/monitor/collector/i$c;->doFrame([J)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/e;->getInstance()Lcom/bytedance/apm/block/trace/e;

    move-result-object v0

    iget-object v1, v6, Lcom/bytedance/apm/block/trace/g;->n:[J

    invoke-virtual {v0, v1, v4, v5}, Lcom/bytedance/apm/block/trace/e;->doFrame([JJ)V

    :cond_1
    iget-object v7, v6, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    new-instance v8, Lcom/bytedance/apm/block/trace/g$2;

    move-object v0, v8

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/apm/block/trace/g$2;-><init>(Lcom/bytedance/apm/block/trace/g;JJ)V

    invoke-virtual {v7, v8}, Lcom/bytedance/apm/thread/d;->post(Ljava/lang/Runnable;)Z

    :cond_2
    iget-object v0, v6, Lcom/bytedance/apm/block/trace/g;->g:[J

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    const/4 v3, 0x1

    aput-wide v1, v0, v3

    iget-object v0, v6, Lcom/bytedance/apm/block/trace/g;->g:[J

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->cpuTime:J

    const/4 v4, 0x3

    aput-wide v1, v0, v4

    iget-object v0, v6, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_4

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/apm/block/a;

    invoke-virtual {v7}, Lcom/bytedance/apm/block/a;->isDispatchBegin()Z

    move-result v8

    if-eqz v8, :cond_3

    iget-object v8, v6, Lcom/bytedance/apm/block/trace/g;->g:[J

    aget-wide v9, v8, v2

    const/4 v11, 0x2

    aget-wide v11, v8, v11

    aget-wide v15, v8, v3

    aget-wide v17, v8, v4

    move-wide v8, v9

    move-wide v10, v11

    move-wide v12, v15

    move/from16 v19, v14

    move-wide/from16 v14, v17

    move/from16 v16, v19

    invoke-virtual/range {v7 .. v16}, Lcom/bytedance/apm/block/a;->dispatchEnd(JJJJZ)V

    goto :goto_1

    :cond_3
    move/from16 v19, v14

    :goto_1
    add-int/lit8 v5, v5, 0x1

    move/from16 v14, v19

    goto :goto_0

    :cond_4
    iget-object v0, v6, Lcom/bytedance/apm/block/trace/g;->mainThreadInfo:Lcom/bytedance/apm/block/trace/f;

    invoke-virtual {v0}, Lcom/bytedance/apm/block/trace/f;->reset()V

    iput-boolean v2, v6, Lcom/bytedance/apm/block/trace/g;->k:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/block/trace/g;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/apm/block/trace/g;->a(Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized a(Ljava/lang/Runnable;)V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->q:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_1

    monitor-exit p0

    return-void

    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->l:Ljava/lang/Object;

    monitor-enter v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    iget-object v1, p0, Lcom/bytedance/apm/block/trace/g;->o:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/bytedance/apm/block/trace/g;->m:[Ljava/lang/Object;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const-wide/16 v5, -0x1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v3

    const/4 v3, 0x1

    aput-object p1, v4, v3

    const/4 p1, 0x2

    const/4 v5, 0x0

    aput-object v5, v4, p1

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v3, p0, Lcom/bytedance/apm/block/trace/g;->q:Z

    :cond_2
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catch_0
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private a(Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->k:Z

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->g:[J

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->g:[J

    const/4 v1, 0x2

    sget-wide v4, Lcom/bytedance/monitor/collector/a;->cpuTime:J

    aput-wide v4, v0, v1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    :goto_0
    if-ge v3, v1, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/apm/block/a;

    invoke-virtual {v2}, Lcom/bytedance/apm/block/a;->isDispatchBegin()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2, p1}, Lcom/bytedance/apm/block/a;->dispatchBegin(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z

    return p0
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;[J)[J
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g;->n:[J

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/block/trace/g;[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g;->m:[Ljava/lang/Object;

    return-object p1
.end method

.method static synthetic b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/apm/block/trace/g;->b(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private b(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    :try_start_0
    const-class v0, Ljava/lang/Class;

    const-string v1, "getDeclaredField"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p2, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/reflect/Field;

    invoke-virtual {p2, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->j:Z

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/block/trace/g;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/block/trace/g;->a()V

    return-void
.end method

.method static synthetic c(Lcom/bytedance/apm/block/trace/g;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    return-object p0
.end method

.method private c()V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->b:Ljava/lang/Runnable;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/trace/g;->a(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->j:Z

    return-void
.end method

.method static synthetic d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/g;->p:Landroid/view/Choreographer;

    return-object p0
.end method

.method static synthetic e(Lcom/bytedance/apm/block/trace/g;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/g;->l:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic f(Lcom/bytedance/apm/block/trace/g;)[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/g;->m:[Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic g(Lcom/bytedance/apm/block/trace/g;)[J
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/block/trace/g;->n:[J

    return-object p0
.end method

.method public static getMonitor()Lcom/bytedance/apm/block/trace/g;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/g;->s:Lcom/bytedance/apm/block/trace/g;

    return-object v0
.end method

.method static synthetic h(Lcom/bytedance/apm/block/trace/g;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/apm/block/trace/g;->k:Z

    return p0
.end method

.method public static varargs reflectHideMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    :try_start_0
    const-class v0, Ljava/lang/Class;

    const-string v1, "getDeclaredMethod"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, [Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    aput-object p2, v1, v6

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Method;

    invoke-virtual {p0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public addObserver(Lcom/bytedance/apm/block/a;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/apm/block/trace/g;->onStart()V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public doInputCallbackHook()V
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x16

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/g;->n:[J

    if-nez v1, :cond_0

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    iput-wide v1, p0, Lcom/bytedance/apm/block/trace/g;->r:J

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    aget-wide v2, v1, v2

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    iput-wide v2, p0, Lcom/bytedance/apm/block/trace/g;->r:J

    goto :goto_0

    :cond_1
    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    iput-wide v1, p0, Lcom/bytedance/apm/block/trace/g;->r:J

    :goto_0
    invoke-direct {p0}, Lcom/bytedance/apm/block/trace/g;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->q:Z

    return-void

    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->q:Z

    throw v1
.end method

.method public getThreadWithHandler()Lcom/bytedance/apm/thread/d;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->a:Lcom/bytedance/apm/thread/d;

    return-object v0
.end method

.method public init()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->t:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_1

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    invoke-static {}, Lcom/bytedance/monitor/collector/j;->init()V

    new-instance v0, Lcom/bytedance/apm/block/trace/g$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/block/trace/g$1;-><init>(Lcom/bytedance/apm/block/trace/g;)V

    invoke-static {v0}, Lcom/bytedance/monitor/collector/j;->setFirstListener(Lcom/bytedance/monitor/collector/a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->t:Z

    return-void

    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "must be init in main thread!"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public isAlive()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z

    return v0
.end method

.method public isInit()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->t:Z

    return v0
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    :try_start_0
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p2, v0, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance p2, Lcom/bytedance/apm/block/trace/g$4;

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    invoke-direct {p2, p0, v0}, Lcom/bytedance/apm/block/trace/g$4;-><init>(Lcom/bytedance/apm/block/trace/g;Landroid/view/Window$Callback;)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public onActivityPause(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResume(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 1

    iget-object p1, p0, Lcom/bytedance/apm/block/trace/g;->p:Landroid/view/Choreographer;

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-boolean p1, p0, Lcom/bytedance/apm/block/trace/g;->i:Z

    if-eqz p1, :cond_1

    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g;->p:Landroid/view/Choreographer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p1

    new-instance v0, Lcom/bytedance/apm/block/trace/g$3;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/block/trace/g$3;-><init>(Lcom/bytedance/apm/block/trace/g;)V

    invoke-virtual {p1, v0}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public declared-synchronized onStart()V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcessSimple()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->t:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z

    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->i:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->b:Ljava/lang/Runnable;

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/trace/g;->a(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :cond_3
    :try_start_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "never init!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized onStop()V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/c;->isMainProcess()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->t:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/apm/block/trace/g;->f:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :cond_2
    :try_start_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "MainThreadMonitor is never init!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public removeObserver(Lcom/bytedance/apm/block/a;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/bytedance/apm/block/trace/g;->h:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/apm/block/trace/g;->onStop()V

    :cond_0
    return-void
.end method

.method public setFullFpsTracer(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/apm/block/trace/g;->i:Z

    return-void
.end method
