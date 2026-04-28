.class public Lcom/bytedance/apm/block/trace/h;
.super Ljava/lang/Object;
.source "MethodCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/block/trace/h$a;
    }
.end annotation


# static fields
.field private static A:Lcom/bytedance/monitor/collector/a; = null

.field private static B:Ljava/lang/Runnable; = null

.field private static C:Lcom/bytedance/apm/block/trace/h$a; = null

.field private static D:Lcom/bytedance/apm/block/trace/h$a; = null

.field public static final DEFAULT_STACK_DEPTH:I = 0x5

.field public static final METHOD_ID_DISPATCH:I = 0xffffe

.field private static final a:Ljava/lang/String; = "MethodCollector"

.field private static b:Lcom/bytedance/apm/block/trace/h; = null

.field private static final c:I = 0x7fffffff

.field private static final d:I = 0x2

.field private static final e:I = 0x1

.field private static final f:I = -0x1

.field private static final g:I = -0x2

.field private static final h:I = -0x3

.field private static final i:I = -0x4

.field private static volatile j:I = 0x0

.field private static volatile k:Z = false

.field private static final l:Ljava/lang/Object;

.field private static m:[J = null

.field private static n:I = 0x0

.field private static o:I = 0x0

.field private static p:Z = false

.field private static volatile q:J = 0x0L

.field private static volatile r:J = 0x0L

.field private static s:Ljava/lang/Thread; = null

.field private static volatile t:Ljava/lang/Runnable; = null

.field private static u:Landroid/os/HandlerThread; = null

.field private static v:Landroid/os/Handler; = null

.field private static final w:I = 0xfffff

.field private static x:Ljava/lang/Object;

.field private static y:Z

.field private static z:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/bytedance/apm/block/trace/h;

    invoke-direct {v0}, Lcom/bytedance/apm/block/trace/h;-><init>()V

    sput-object v0, Lcom/bytedance/apm/block/trace/h;->b:Lcom/bytedance/apm/block/trace/h;

    const v0, 0x7fffffff

    sput v0, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, 0x0

    sput-boolean v1, Lcom/bytedance/apm/block/trace/h;->k:Z

    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sput-object v2, Lcom/bytedance/apm/block/trace/h;->l:Ljava/lang/Object;

    const v3, 0x927c0

    new-array v3, v3, [J

    sput-object v3, Lcom/bytedance/apm/block/trace/h;->m:[J

    sput v1, Lcom/bytedance/apm/block/trace/h;->n:I

    const/4 v3, -0x1

    sput v3, Lcom/bytedance/apm/block/trace/h;->o:I

    sput-boolean v1, Lcom/bytedance/apm/block/trace/h;->p:Z

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->q()J

    move-result-wide v3

    sput-wide v3, Lcom/bytedance/apm/block/trace/h;->q:J

    sget-wide v3, Lcom/bytedance/apm/block/trace/h;->q:J

    sput-wide v3, Lcom/bytedance/apm/block/trace/h;->r:J

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    sput-object v3, Lcom/bytedance/apm/block/trace/h;->s:Ljava/lang/Thread;

    const/4 v3, 0x0

    sput-object v3, Lcom/bytedance/apm/block/trace/h;->t:Ljava/lang/Runnable;

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->o()Landroid/os/HandlerThread;

    move-result-object v4

    sput-object v4, Lcom/bytedance/apm/block/trace/h;->u:Landroid/os/HandlerThread;

    new-instance v4, Landroid/os/Handler;

    sget-object v5, Lcom/bytedance/apm/block/trace/h;->u:Landroid/os/HandlerThread;

    invoke-virtual {v5}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v4, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    sput-object v4, Lcom/bytedance/apm/block/trace/h;->x:Ljava/lang/Object;

    sput-boolean v1, Lcom/bytedance/apm/block/trace/h;->y:Z

    sput-object v3, Lcom/bytedance/apm/block/trace/h;->z:Ljava/lang/Runnable;

    new-instance v1, Lcom/bytedance/apm/block/trace/h$1;

    invoke-direct {v1}, Lcom/bytedance/apm/block/trace/h$1;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/trace/h;->A:Lcom/bytedance/monitor/collector/a;

    new-instance v1, Lcom/bytedance/apm/block/trace/h$2;

    invoke-direct {v1}, Lcom/bytedance/apm/block/trace/h$2;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/trace/h;->B:Ljava/lang/Runnable;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    const/4 v4, 0x1

    if-ge v1, v3, :cond_0

    const/4 v0, -0x4

    sput v0, Lcom/bytedance/apm/block/trace/h;->j:I

    sput-boolean v4, Lcom/bytedance/apm/block/trace/h;->k:Z

    goto :goto_1

    :cond_0
    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    if-ne v1, v0, :cond_2

    monitor-enter v2

    :try_start_0
    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    if-ne v1, v0, :cond_1

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->r()V

    sput v4, Lcom/bytedance/apm/block/trace/h;->j:I

    :cond_1
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_2
    :goto_0
    const v0, 0xffffe

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/block/trace/h;->i(IJ)V

    const-string v0, "EvilMethodTracer#message_0"

    sget-wide v1, Lcom/bytedance/monitor/collector/a;->uptime:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/apm/block/trace/h;->maskIndex(Ljava/lang/String;J)Lcom/bytedance/apm/block/trace/h$a;

    :goto_1
    sget-object v0, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    new-instance v1, Lcom/bytedance/apm/block/trace/h$3;

    invoke-direct {v1}, Lcom/bytedance/apm/block/trace/h$3;-><init>()V

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(I)I
    .locals 0

    sput p0, Lcom/bytedance/apm/block/trace/h;->j:I

    return p0
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/apm/block/trace/h;->q:J

    return-wide p0
.end method

.method static synthetic a()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->t:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic a(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    sput-object p0, Lcom/bytedance/apm/block/trace/h;->t:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/apm/block/trace/h;->k:Z

    return p0
.end method

.method private a(JJ)[J
    .locals 5

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    if-eqz v0, :cond_4

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    :goto_0
    if-eq v0, v1, :cond_2

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/h$a;->b(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/block/trace/h$a;->c(Lcom/bytedance/apm/block/trace/h$a;)J

    move-result-wide v2

    cmp-long v4, v2, p3

    if-lez v4, :cond_1

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/h$a;->b(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/apm/block/trace/h$a;->c(Lcom/bytedance/apm/block/trace/h$a;)J

    move-result-wide v2

    cmp-long v4, v2, p1

    if-gez v4, :cond_2

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object v1

    goto :goto_0

    :cond_2
    iget p1, v0, Lcom/bytedance/apm/block/trace/h$a;->a:I

    if-nez p1, :cond_3

    sget p1, Lcom/bytedance/apm/block/trace/h;->n:I

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_3
    iget p1, v0, Lcom/bytedance/apm/block/trace/h$a;->a:I

    :goto_1
    iget p2, v1, Lcom/bytedance/apm/block/trace/h$a;->index:I

    invoke-virtual {p0, p2, p1}, Lcom/bytedance/apm/block/trace/h;->copyData(II)[J

    move-result-object p1

    return-object p1

    :cond_4
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic a([J)[J
    .locals 0

    sput-object p0, Lcom/bytedance/apm/block/trace/h;->m:[J

    return-object p0
.end method

.method static synthetic b()I
    .locals 1

    sget v0, Lcom/bytedance/apm/block/trace/h;->j:I

    return v0
.end method

.method private static b(J)J
    .locals 2

    const-wide v0, 0x7ffffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method static synthetic c()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->s()V

    return-void
.end method

.method static synthetic d()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->t()V

    return-void
.end method

.method static synthetic e()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/apm/block/trace/h;->y:Z

    return v0
.end method

.method static synthetic f()J
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->q()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic g()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/block/trace/h;->r:J

    return-wide v0
.end method

.method public static getCurrentDiffTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/block/trace/h;->q:J

    return-wide v0
.end method

.method public static getDiffTime()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/block/trace/h;->r:J

    return-wide v0
.end method

.method public static getInstance()Lcom/bytedance/apm/block/trace/h;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->b:Lcom/bytedance/apm/block/trace/h;

    return-object v0
.end method

.method public static getLastMethodIndex()I
    .locals 1

    sget v0, Lcom/bytedance/apm/block/trace/h;->n:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public static getLastMethodTime()J
    .locals 3

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->m:[J

    sget v1, Lcom/bytedance/apm/block/trace/h;->n:I

    add-int/lit8 v1, v1, -0x1

    aget-wide v1, v0, v1

    invoke-static {v1, v2}, Lcom/bytedance/apm/block/trace/h;->b(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getVisibleScene()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic h()J
    .locals 2

    sget-wide v0, Lcom/bytedance/apm/block/trace/h;->q:J

    return-wide v0
.end method

.method static synthetic i()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->x:Ljava/lang/Object;

    return-object v0
.end method

.method public static i(IJ)V
    .locals 4

    sget-boolean v0, Lcom/bytedance/apm/block/trace/h;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const v0, 0xfffff

    if-lt p0, v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->s:Ljava/lang/Thread;

    if-ne v0, v1, :cond_7

    sget-boolean v0, Lcom/bytedance/apm/block/trace/h;->p:Z

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/block/trace/h;->p:Z

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-eqz v3, :cond_3

    sget-wide v1, Lcom/bytedance/apm/block/trace/h;->r:J

    sub-long/2addr p1, v1

    sput-wide p1, Lcom/bytedance/apm/block/trace/h;->q:J

    sget-wide p1, Lcom/bytedance/apm/block/trace/h;->q:J

    const-wide v1, 0x7ffffffffffL

    and-long/2addr p1, v1

    sput-wide p1, Lcom/bytedance/apm/block/trace/h;->q:J

    :cond_3
    int-to-long p0, p0

    const/16 p2, 0x2b

    shl-long/2addr p0, p2

    const-wide/high16 v1, -0x8000000000000000L

    or-long/2addr p0, v1

    sget-wide v1, Lcom/bytedance/apm/block/trace/h;->q:J

    or-long/2addr p0, v1

    sget-object p2, Lcom/bytedance/apm/block/trace/h;->m:[J

    sget v1, Lcom/bytedance/apm/block/trace/h;->n:I

    aput-wide p0, p2, v1

    add-int/2addr v1, v0

    sput v1, Lcom/bytedance/apm/block/trace/h;->n:I

    const p0, 0x927c0

    const/4 p1, 0x0

    if-ne v1, p0, :cond_4

    sput p1, Lcom/bytedance/apm/block/trace/h;->n:I

    :cond_4
    sput-boolean p1, Lcom/bytedance/apm/block/trace/h;->p:Z

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    if-nez p0, :cond_5

    return-void

    :cond_5
    iget p0, p0, Lcom/bytedance/apm/block/trace/h$a;->index:I

    sget p1, Lcom/bytedance/apm/block/trace/h;->n:I

    if-ne p0, p1, :cond_7

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    invoke-static {p0}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    const/4 p1, 0x0

    if-eqz p0, :cond_6

    invoke-static {p0, p1}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    goto :goto_0

    :cond_6
    sput-object p1, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    :cond_7
    :goto_0
    return-void
.end method

.method public static isRealTrace()Z
    .locals 2

    sget v0, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method static synthetic j()V
    .locals 0

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->p()V

    return-void
.end method

.method static synthetic k()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic l()Lcom/bytedance/monitor/collector/a;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->A:Lcom/bytedance/monitor/collector/a;

    return-object v0
.end method

.method static synthetic m()Landroid/os/HandlerThread;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->u:Landroid/os/HandlerThread;

    return-object v0
.end method

.method public static maskIndex(Ljava/lang/String;J)Lcom/bytedance/apm/block/trace/h$a;
    .locals 4

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_1

    new-instance v0, Lcom/bytedance/apm/block/trace/h$a;

    sget v3, Lcom/bytedance/apm/block/trace/h;->n:I

    invoke-direct {v0, v3}, Lcom/bytedance/apm/block/trace/h$a;-><init>(I)V

    sput-object v0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    cmp-long v3, p1, v1

    if-gtz v3, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    :cond_0
    invoke-static {v0, p1, p2}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;J)J

    sget-object p1, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    iput-object p0, p1, Lcom/bytedance/apm/block/trace/h$a;->source:Ljava/lang/String;

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    sput-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    return-object p0

    :cond_1
    new-instance v0, Lcom/bytedance/apm/block/trace/h$a;

    sget v3, Lcom/bytedance/apm/block/trace/h;->n:I

    invoke-direct {v0, v3}, Lcom/bytedance/apm/block/trace/h$a;-><init>(I)V

    cmp-long v3, p1, v1

    if-gtz v3, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    :cond_2
    invoke-static {v0, p1, p2}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;J)J

    iput-object p0, v0, Lcom/bytedance/apm/block/trace/h$a;->source:Ljava/lang/String;

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    invoke-static {v0, p0}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    iget p1, v0, Lcom/bytedance/apm/block/trace/h$a;->index:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/bytedance/apm/block/trace/h$a;->a:I

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    invoke-static {p0, v0}, Lcom/bytedance/apm/block/trace/h$a;->b(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    sput-object v0, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    return-object v0
.end method

.method static synthetic n()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->l:Ljava/lang/Object;

    return-object v0
.end method

.method private static o()Landroid/os/HandlerThread;
    .locals 2

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "trace_time_update_thread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    return-object v0
.end method

.method public static o(IJ)V
    .locals 4

    sget-boolean v0, Lcom/bytedance/apm/block/trace/h;->k:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const v0, 0xfffff

    if-lt p0, v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->s:Ljava/lang/Thread;

    if-ne v0, v1, :cond_5

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_2

    sget-wide v2, Lcom/bytedance/apm/block/trace/h;->r:J

    sub-long/2addr p1, v2

    sput-wide p1, Lcom/bytedance/apm/block/trace/h;->q:J

    sget-wide p1, Lcom/bytedance/apm/block/trace/h;->q:J

    const-wide v2, 0x7ffffffffffL

    and-long/2addr p1, v2

    sput-wide p1, Lcom/bytedance/apm/block/trace/h;->q:J

    :cond_2
    int-to-long p0, p0

    const/16 p2, 0x2b

    shl-long/2addr p0, p2

    or-long/2addr p0, v0

    sget-wide v0, Lcom/bytedance/apm/block/trace/h;->q:J

    or-long/2addr p0, v0

    sget-object p2, Lcom/bytedance/apm/block/trace/h;->m:[J

    sget v0, Lcom/bytedance/apm/block/trace/h;->n:I

    aput-wide p0, p2, v0

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/bytedance/apm/block/trace/h;->n:I

    const p0, 0x927c0

    if-ne v0, p0, :cond_3

    const/4 p0, 0x0

    sput p0, Lcom/bytedance/apm/block/trace/h;->n:I

    :cond_3
    sget-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    if-eqz p0, :cond_5

    iget p0, p0, Lcom/bytedance/apm/block/trace/h$a;->index:I

    sget p1, Lcom/bytedance/apm/block/trace/h;->n:I

    if-ne p0, p1, :cond_5

    sget-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    invoke-static {p0}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    move-result-object p0

    sput-object p0, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    const/4 p1, 0x0

    if-eqz p0, :cond_4

    invoke-static {p0, p1}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)Lcom/bytedance/apm/block/trace/h$a;

    goto :goto_0

    :cond_4
    sput-object p1, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    :cond_5
    :goto_0
    return-void
.end method

.method private static p()V
    .locals 3

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->l:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const v2, 0x7fffffff

    if-eq v1, v2, :cond_0

    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v2, -0x4

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 v1, -0x3

    sput v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/apm/block/trace/h;->k:Z

    new-instance v1, Lcom/bytedance/apm/block/trace/h$4;

    invoke-direct {v1}, Lcom/bytedance/apm/block/trace/h$4;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/trace/h;->t:Ljava/lang/Runnable;

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static q()J
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static r()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->q()J

    move-result-wide v0

    sget-wide v2, Lcom/bytedance/apm/block/trace/h;->r:J

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/bytedance/apm/block/trace/h;->q:J

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->B:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    new-instance v1, Lcom/bytedance/apm/block/trace/h$5;

    invoke-direct {v1}, Lcom/bytedance/apm/block/trace/h$5;-><init>()V

    sput-object v1, Lcom/bytedance/apm/block/trace/h;->z:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->A:Lcom/bytedance/monitor/collector/a;

    invoke-static {v0}, Lcom/bytedance/monitor/collector/j;->register(Lcom/bytedance/monitor/collector/a;)V

    return-void
.end method

.method private static s()V
    .locals 4

    sget-wide v0, Lcom/bytedance/monitor/collector/a;->uptime:J

    sget-wide v2, Lcom/bytedance/apm/block/trace/h;->r:J

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/bytedance/apm/block/trace/h;->q:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm/block/trace/h;->y:Z

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->x:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/block/trace/h;->x:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static t()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/apm/block/trace/h;->y:Z

    return-void
.end method


# virtual methods
.method public copyAllData()[J
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    if-eqz v1, :cond_2

    sget-object v2, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    if-eqz v2, :cond_2

    if-ne v1, v2, :cond_0

    goto :goto_1

    :cond_0
    iget v1, v1, Lcom/bytedance/apm/block/trace/h$a;->a:I

    if-nez v1, :cond_1

    sget v1, Lcom/bytedance/apm/block/trace/h;->n:I

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/bytedance/apm/block/trace/h;->C:Lcom/bytedance/apm/block/trace/h$a;

    iget v1, v1, Lcom/bytedance/apm/block/trace/h$a;->a:I

    :goto_0
    sget-object v2, Lcom/bytedance/apm/block/trace/h;->D:Lcom/bytedance/apm/block/trace/h$a;

    iget v2, v2, Lcom/bytedance/apm/block/trace/h$a;->index:I

    invoke-virtual {p0, v2, v1}, Lcom/bytedance/apm/block/trace/h;->copyData(II)[J

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method public copyData(II)[J
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [J

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-le p2, p1, :cond_0

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x1

    new-array v1, p2, [J

    sget-object v2, Lcom/bytedance/apm/block/trace/h;->m:[J

    invoke-static {v2, p1, v1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    :cond_0
    if-ge p2, p1, :cond_1

    add-int/lit8 p2, p2, 0x1

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->m:[J

    array-length v2, v1

    sub-int/2addr v2, p1

    add-int/2addr v2, p2

    new-array v2, v2, [J

    array-length v3, v1

    sub-int/2addr v3, p1

    invoke-static {v1, p1, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->m:[J

    array-length v3, v1

    sub-int/2addr v3, p1

    invoke-static {v1, v0, v2, v3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v2

    :cond_1
    :goto_0
    return-object v1
.end method

.method public copyData(Lcom/bytedance/apm/block/trace/h$a;)[J
    .locals 2

    new-instance v0, Lcom/bytedance/apm/block/trace/h$a;

    sget v1, Lcom/bytedance/apm/block/trace/h;->n:I

    add-int/lit8 v1, v1, -0x1

    invoke-direct {v0, v1}, Lcom/bytedance/apm/block/trace/h$a;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/apm/block/trace/h;->copyData(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)[J

    move-result-object p1

    return-object p1
.end method

.method public copyData(Lcom/bytedance/apm/block/trace/h$a;Lcom/bytedance/apm/block/trace/h$a;)[J
    .locals 2

    sget v0, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [J

    :try_start_0
    iget-boolean v1, p1, Lcom/bytedance/apm/block/trace/h$a;->b:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p2, Lcom/bytedance/apm/block/trace/h$a;->b:Z

    if-eqz v1, :cond_1

    iget p1, p1, Lcom/bytedance/apm/block/trace/h$a;->index:I

    add-int/lit8 p1, p1, -0x1

    iget p2, p2, Lcom/bytedance/apm/block/trace/h$a;->index:I

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/apm/block/trace/h;->copyData(II)[J

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_1
    return-object v0
.end method

.method public evilMethodString([JJ)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    return-object p1

    :cond_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, p2, p3}, Lcom/bytedance/perf/collector/a;->structuredDataToStack([JLjava/util/LinkedList;ZJ)V

    invoke-static {v0, v1}, Lcom/bytedance/perf/collector/a;->trimStack(Ljava/util/List;I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, p1}, Lcom/bytedance/perf/collector/a;->stackToString(Ljava/util/LinkedList;Ljava/lang/StringBuilder;)J

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCurrentMethodIndex(Ljava/lang/String;)Lcom/bytedance/apm/block/trace/h$a;
    .locals 4

    sget v0, Lcom/bytedance/apm/block/trace/h;->n:I

    add-int/lit8 v0, v0, -0x1

    new-instance v1, Lcom/bytedance/apm/block/trace/h$a;

    invoke-direct {v1, v0}, Lcom/bytedance/apm/block/trace/h$a;-><init>(I)V

    iput-object p1, v1, Lcom/bytedance/apm/block/trace/h$a;->source:Ljava/lang/String;

    if-ltz v0, :cond_0

    sget-object p1, Lcom/bytedance/apm/block/trace/h;->m:[J

    array-length v2, p1

    if-ge v0, v2, :cond_0

    aget-wide v2, p1, v0

    invoke-static {v2, v3}, Lcom/bytedance/apm/block/trace/h;->b(J)J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/bytedance/apm/block/trace/h$a;->a(Lcom/bytedance/apm/block/trace/h$a;J)J

    :cond_0
    return-object v1
.end method

.method public getEvilMethod(JJ)Ljava/lang/String;
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/apm/block/trace/h;->a(JJ)[J

    move-result-object p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/apm/block/trace/h;->evilMethodString([JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isAlive()Z
    .locals 2

    sget v0, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onStart()V
    .locals 4

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->l:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v3, -0x2

    if-lt v1, v3, :cond_1

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->v:Landroid/os/Handler;

    sget-object v3, Lcom/bytedance/apm/block/trace/h;->z:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/bytedance/apm/block/trace/h;->m:[J

    if-eqz v1, :cond_0

    sput v2, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, 0x0

    sput-boolean v1, Lcom/bytedance/apm/block/trace/h;->k:Z

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "MethodCollector sBuffer == null"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onStop()V
    .locals 3

    sget-object v0, Lcom/bytedance/apm/block/trace/h;->l:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v1, -0x1

    sput v1, Lcom/bytedance/apm/block/trace/h;->j:I

    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/apm/block/trace/h;->k:Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
