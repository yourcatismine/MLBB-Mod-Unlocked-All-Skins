.class public Lcom/bytedance/crash/runtime/k;
.super Ljava/lang/Object;
.source "LooperMessageManager.java"


# static fields
.field private static final a:C = '>'

.field private static final b:C = '<'

.field private static c:Landroid/util/Printer; = null

.field private static d:Lcom/bytedance/crash/runtime/k; = null

.field private static final e:J = 0x1388L

.field private static final i:Landroid/util/Printer;


# instance fields
.field private f:J

.field private final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Printer;",
            ">;"
        }
    .end annotation
.end field

.field private final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Printer;",
            ">;"
        }
    .end annotation
.end field

.field private j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/runtime/k$1;

    invoke-direct {v0}, Lcom/bytedance/crash/runtime/k$1;-><init>()V

    sput-object v0, Lcom/bytedance/crash/runtime/k;->i:Landroid/util/Printer;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/k;->f:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/k;->g:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/runtime/k;->h:Ljava/util/List;

    return-void
.end method

.method static synthetic a()Landroid/util/Printer;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/k;->c:Landroid/util/Printer;

    return-object v0
.end method

.method static synthetic a(Lcom/bytedance/crash/runtime/k;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/runtime/k;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/k;->f:J

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/k;->g:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/bytedance/crash/runtime/k;->a(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private static a(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/util/Printer;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_2

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Printer;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v2, p1}, Landroid/util/Printer;->println(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic b()Landroid/util/Printer;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/runtime/k;->i:Landroid/util/Printer;

    return-object v0
.end method

.method static synthetic b(Lcom/bytedance/crash/runtime/k;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/crash/runtime/k;->b(Ljava/lang/String;)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/crash/runtime/k;->f:J

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/k;->h:Ljava/util/List;

    invoke-static {v0, p1}, Lcom/bytedance/crash/runtime/k;->a(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private c()Landroid/util/Printer;
    .locals 2

    :try_start_0
    const-string v0, "android.os.Looper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mLogging"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Printer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getInstance()Lcom/bytedance/crash/runtime/k;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/runtime/k;->d:Lcom/bytedance/crash/runtime/k;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/runtime/k;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/runtime/k;->d:Lcom/bytedance/crash/runtime/k;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/runtime/k;

    invoke-direct {v1}, Lcom/bytedance/crash/runtime/k;-><init>()V

    sput-object v1, Lcom/bytedance/crash/runtime/k;->d:Lcom/bytedance/crash/runtime/k;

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
    sget-object v0, Lcom/bytedance/crash/runtime/k;->d:Lcom/bytedance/crash/runtime/k;

    return-object v0
.end method


# virtual methods
.method public isStarted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/k;->j:Z

    return v0
.end method

.method public noMessageDispatch()Z
    .locals 5

    iget-wide v0, p0, Lcom/bytedance/crash/runtime/k;->f:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/crash/runtime/k;->f:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public registerSyncEndPrinter(Landroid/util/Printer;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/runtime/k;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized registerSyncStartPrinter(Landroid/util/Printer;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/crash/runtime/k;->g:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public start()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/k;->j:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/crash/runtime/k;->j:Z

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/k;->c()Landroid/util/Printer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/crash/runtime/k;->c:Landroid/util/Printer;

    sget-object v1, Lcom/bytedance/crash/runtime/k;->i:Landroid/util/Printer;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    sput-object v0, Lcom/bytedance/crash/runtime/k;->c:Landroid/util/Printer;

    :cond_1
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    return-void
.end method

.method public stop()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/runtime/k;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/crash/runtime/k;->j:Z

    invoke-direct {p0}, Lcom/bytedance/crash/runtime/k;->c()Landroid/util/Printer;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/runtime/k;->i:Landroid/util/Printer;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/bytedance/crash/runtime/k;->c:Landroid/util/Printer;

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/runtime/k;->c:Landroid/util/Printer;

    invoke-virtual {v0, v1}, Landroid/os/Looper;->setMessageLogging(Landroid/util/Printer;)V

    :cond_1
    return-void
.end method
