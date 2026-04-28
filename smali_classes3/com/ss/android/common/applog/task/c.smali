.class public Lcom/ss/android/common/applog/task/c;
.super Ljava/lang/Object;
.source "TaskPresenter.java"


# static fields
.field private static volatile e:Lcom/ss/android/common/applog/task/c; = null

.field private static final g:J = 0x7530L

.field private static final h:J = 0x3a98L

.field private static final i:J = 0x1388L

.field private static final j:I = 0x1

.field private static volatile r:Lcom/ss/android/common/applog/task/a;


# instance fields
.field private a:Z

.field private volatile b:Z

.field private c:Z

.field private d:J

.field private f:Lcom/ss/android/common/applog/task/d;

.field private k:Landroid/os/Handler;

.field private l:Landroid/content/Context;

.field private m:Lcom/ss/android/common/applog/task/b;

.field private final n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ss/android/common/applog/task/d;",
            ">;"
        }
    .end annotation
.end field

.field private o:Z

.field private final p:Ljava/lang/Runnable;

.field private final q:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/c;->a:Z

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/c;->b:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ss/android/common/applog/task/c;->c:Z

    invoke-static {}, Lcom/ss/android/common/applog/TeaUtils;->now()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ss/android/common/applog/task/c;->d:J

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/ss/android/common/applog/task/c;->n:Ljava/util/List;

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/c;->o:Z

    new-instance v0, Lcom/ss/android/common/applog/task/c$3;

    invoke-direct {v0, p0}, Lcom/ss/android/common/applog/task/c$3;-><init>(Lcom/ss/android/common/applog/task/c;)V

    iput-object v0, p0, Lcom/ss/android/common/applog/task/c;->p:Ljava/lang/Runnable;

    new-instance v0, Lcom/ss/android/common/applog/task/c$4;

    invoke-direct {v0, p0}, Lcom/ss/android/common/applog/task/c$4;-><init>(Lcom/ss/android/common/applog/task/c;)V

    iput-object v0, p0, Lcom/ss/android/common/applog/task/c;->q:Ljava/lang/Runnable;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/task/c;->l:Landroid/content/Context;

    new-instance v0, Lcom/ss/android/common/applog/task/b;

    invoke-direct {v0, p1}, Lcom/ss/android/common/applog/task/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/ss/android/common/applog/task/c;->m:Lcom/ss/android/common/applog/task/b;

    return-void
.end method

.method static synthetic a(Lcom/ss/android/common/applog/task/c;J)J
    .locals 0

    iput-wide p1, p0, Lcom/ss/android/common/applog/task/c;->d:J

    return-wide p1
.end method

.method private a()Landroid/os/Handler;
    .locals 2

    new-instance v0, Lcom/ss/android/common/applog/task/c$1;

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ss/android/common/applog/TeaThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/ss/android/common/applog/task/c$1;-><init>(Lcom/ss/android/common/applog/task/c;Landroid/os/Looper;)V

    return-object v0
.end method

.method static synthetic a(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/d;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/task/c;->f:Lcom/ss/android/common/applog/task/d;

    return-object p0
.end method

.method static synthetic a(Lcom/ss/android/common/applog/task/c;Lcom/ss/android/common/applog/task/d;)Lcom/ss/android/common/applog/task/d;
    .locals 0

    iput-object p1, p0, Lcom/ss/android/common/applog/task/c;->f:Lcom/ss/android/common/applog/task/d;

    return-object p1
.end method

.method static synthetic a(Lcom/ss/android/common/applog/task/c;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ss/android/common/applog/task/c;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/c;->b()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-static {v0, v1, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method static synthetic a(Lcom/ss/android/common/applog/task/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/task/c;->c:Z

    return p1
.end method

.method private b()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/ss/android/common/applog/task/c;->k:Landroid/os/Handler;

    if-nez v0, :cond_1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c;->k:Landroid/os/Handler;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/c;->a()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/common/applog/task/c;->k:Landroid/os/Handler;

    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/ss/android/common/applog/task/c;->k:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic b(Lcom/ss/android/common/applog/task/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/android/common/applog/task/c;->c:Z

    return p0
.end method

.method static synthetic b(Lcom/ss/android/common/applog/task/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/task/c;->o:Z

    return p1
.end method

.method private c()V
    .locals 3

    sget-object v0, Lcom/ss/android/common/applog/task/c;->r:Lcom/ss/android/common/applog/task/a;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/ss/android/common/applog/task/a;->isTaskRunning()Z

    move-result v0

    iget-boolean v1, p0, Lcom/ss/android/common/applog/task/c;->b:Z

    if-eq v1, v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "tryCorrectTaskState newIsTaskRunning : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ss/android/common/util/c$a;->i(Ljava/lang/String;)V

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/ss/android/common/applog/task/c;->onTaskResume()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/ss/android/common/applog/task/c;->onTaskPause()V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic c(Lcom/ss/android/common/applog/task/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/android/common/applog/task/c;->b:Z

    return p0
.end method

.method static synthetic c(Lcom/ss/android/common/applog/task/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/task/c;->b:Z

    return p1
.end method

.method static synthetic d(Lcom/ss/android/common/applog/task/c;)Lcom/ss/android/common/applog/task/b;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/task/c;->m:Lcom/ss/android/common/applog/task/b;

    return-object p0
.end method

.method private d()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/c;->a:Z

    iget-object v1, p0, Lcom/ss/android/common/applog/task/c;->n:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    iput-boolean v0, p0, Lcom/ss/android/common/applog/task/c;->o:Z

    return-void
.end method

.method static synthetic d(Lcom/ss/android/common/applog/task/c;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/ss/android/common/applog/task/c;->a:Z

    return p1
.end method

.method private e()V
    .locals 2

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/c;->b()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method static synthetic e(Lcom/ss/android/common/applog/task/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/c;->c()V

    return-void
.end method

.method static synthetic f(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/task/c;->q:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic g(Lcom/ss/android/common/applog/task/c;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/task/c;->p:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic h(Lcom/ss/android/common/applog/task/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/c;->e()V

    return-void
.end method

.method static synthetic i(Lcom/ss/android/common/applog/task/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/android/common/applog/task/c;->a:Z

    return p0
.end method

.method public static inst(Landroid/content/Context;)Lcom/ss/android/common/applog/task/c;
    .locals 2

    sget-object v0, Lcom/ss/android/common/applog/task/c;->e:Lcom/ss/android/common/applog/task/c;

    if-nez v0, :cond_1

    const-class v0, Lcom/ss/android/common/applog/task/c;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/ss/android/common/applog/task/c;->e:Lcom/ss/android/common/applog/task/c;

    if-nez v1, :cond_0

    new-instance v1, Lcom/ss/android/common/applog/task/c;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/ss/android/common/applog/task/c;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/ss/android/common/applog/task/c;->e:Lcom/ss/android/common/applog/task/c;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/ss/android/common/applog/task/c;->e:Lcom/ss/android/common/applog/task/c;

    return-object p0
.end method

.method static synthetic j(Lcom/ss/android/common/applog/task/c;)J
    .locals 2

    iget-wide v0, p0, Lcom/ss/android/common/applog/task/c;->d:J

    return-wide v0
.end method

.method static synthetic k(Lcom/ss/android/common/applog/task/c;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/ss/android/common/applog/task/c;->n:Ljava/util/List;

    return-object p0
.end method

.method static synthetic l(Lcom/ss/android/common/applog/task/c;)V
    .locals 0

    invoke-direct {p0}, Lcom/ss/android/common/applog/task/c;->d()V

    return-void
.end method

.method static synthetic m(Lcom/ss/android/common/applog/task/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/ss/android/common/applog/task/c;->o:Z

    return p0
.end method

.method public static registerTaskCallback(Lcom/ss/android/common/applog/task/a;)V
    .locals 0

    sput-object p0, Lcom/ss/android/common/applog/task/c;->r:Lcom/ss/android/common/applog/task/a;

    return-void
.end method


# virtual methods
.method public onEnterBg(JLjava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    new-instance v1, Lcom/ss/android/common/applog/task/c$6;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/ss/android/common/applog/task/c$6;-><init>(Lcom/ss/android/common/applog/task/c;JLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onExitBg(JLjava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v0

    new-instance v1, Lcom/ss/android/common/applog/task/c$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/ss/android/common/applog/task/c$2;-><init>(Lcom/ss/android/common/applog/task/c;JLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTaskPause()V
    .locals 4

    invoke-static {}, Lcom/ss/android/common/applog/TeaUtils;->now()J

    move-result-wide v0

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v2

    new-instance v3, Lcom/ss/android/common/applog/task/c$5;

    invoke-direct {v3, p0, v0, v1}, Lcom/ss/android/common/applog/task/c$5;-><init>(Lcom/ss/android/common/applog/task/c;J)V

    invoke-virtual {v2, v3}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTaskResume()V
    .locals 4

    invoke-static {}, Lcom/ss/android/common/applog/TeaUtils;->now()J

    move-result-wide v0

    invoke-static {}, Lcom/ss/android/common/applog/TeaThread;->getInst()Lcom/ss/android/common/applog/TeaThread;

    move-result-object v2

    new-instance v3, Lcom/ss/android/common/applog/task/c$7;

    invoke-direct {v3, p0, v0, v1}, Lcom/ss/android/common/applog/task/c$7;-><init>(Lcom/ss/android/common/applog/task/c;J)V

    invoke-virtual {v2, v3}, Lcom/ss/android/common/applog/TeaThread;->ensureTeaThread(Ljava/lang/Runnable;)V

    return-void
.end method
