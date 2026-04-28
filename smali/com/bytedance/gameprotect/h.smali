.class public Lcom/bytedance/gameprotect/h;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static volatile d:Lcom/bytedance/gameprotect/h;


# instance fields
.field private volatile a:I

.field private b:Ljava/lang/String;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/gameprotect/IEmulatorCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/bytedance/gameprotect/h;->a:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/gameprotect/h;->c:Ljava/util/List;

    return-void
.end method

.method static synthetic a()Lcom/bytedance/gameprotect/h;
    .locals 1

    invoke-static {}, Lcom/bytedance/gameprotect/h;->b()Lcom/bytedance/gameprotect/h;

    move-result-object v0

    return-object v0
.end method

.method public static a(IILjava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    return-void

    :cond_0
    new-instance p0, Lcom/bytedance/gameprotect/h$c;

    invoke-direct {p0, p2, p1}, Lcom/bytedance/gameprotect/h$c;-><init>(Ljava/lang/String;I)V

    invoke-static {p0}, Lcom/bytedance/gameprotect/j;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a(Lcom/bytedance/gameprotect/IEmulatorCallback;J)V
    .locals 3

    new-instance v0, Lcom/bytedance/gameprotect/h$a;

    invoke-direct {v0, p0}, Lcom/bytedance/gameprotect/h$a;-><init>(Lcom/bytedance/gameprotect/IEmulatorCallback;)V

    invoke-static {v0}, Lcom/bytedance/gameprotect/j;->a(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_0

    new-instance v0, Lcom/bytedance/gameprotect/h$b;

    invoke-direct {v0, p0}, Lcom/bytedance/gameprotect/h$b;-><init>(Lcom/bytedance/gameprotect/IEmulatorCallback;)V

    invoke-static {v0, p1, p2}, Lcom/bytedance/gameprotect/j;->a(Ljava/lang/Runnable;J)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/gameprotect/h;Lcom/bytedance/gameprotect/IEmulatorCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/h;->c(Lcom/bytedance/gameprotect/IEmulatorCallback;)V

    return-void
.end method

.method private static declared-synchronized b()Lcom/bytedance/gameprotect/h;
    .locals 2

    const-class v0, Lcom/bytedance/gameprotect/h;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/gameprotect/h;->d:Lcom/bytedance/gameprotect/h;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/gameprotect/h;

    invoke-direct {v1}, Lcom/bytedance/gameprotect/h;-><init>()V

    sput-object v1, Lcom/bytedance/gameprotect/h;->d:Lcom/bytedance/gameprotect/h;

    :cond_0
    sget-object v1, Lcom/bytedance/gameprotect/h;->d:Lcom/bytedance/gameprotect/h;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private b(Lcom/bytedance/gameprotect/IEmulatorCallback;)V
    .locals 3

    iget v0, p0, Lcom/bytedance/gameprotect/h;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/gameprotect/h;->b:Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1, v1, v0}, Lcom/bytedance/gameprotect/IEmulatorCallback;->OnSuccess(ZLjava/lang/String;)V

    goto :goto_1

    :cond_0
    iget v0, p0, Lcom/bytedance/gameprotect/h;->a:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/bytedance/gameprotect/h;->b:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/bytedance/gameprotect/h;->b:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/bytedance/gameprotect/IEmulatorCallback;->OnFailure(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private c(Lcom/bytedance/gameprotect/IEmulatorCallback;)V
    .locals 2

    const-class v0, Lcom/bytedance/gameprotect/h;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/bytedance/gameprotect/h;->a:I

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/gameprotect/h;->c:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/h;->b(Lcom/bytedance/gameprotect/IEmulatorCallback;)V

    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public a(Lcom/bytedance/gameprotect/IEmulatorCallback;)V
    .locals 2

    const-class v0, Lcom/bytedance/gameprotect/h;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/bytedance/gameprotect/h;->a:I

    if-nez v1, :cond_0

    const-string v1, "GP_Emulator_Err_TimeOut"

    invoke-interface {p1, v1}, Lcom/bytedance/gameprotect/IEmulatorCallback;->OnFailure(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/gameprotect/h;->c:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Ljava/lang/String;I)V
    .locals 1

    const-class v0, Lcom/bytedance/gameprotect/h;

    monitor-enter v0

    :try_start_0
    iput p2, p0, Lcom/bytedance/gameprotect/h;->a:I

    iput-object p1, p0, Lcom/bytedance/gameprotect/h;->b:Ljava/lang/String;

    iget-object p1, p0, Lcom/bytedance/gameprotect/h;->c:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/bytedance/gameprotect/IEmulatorCallback;

    invoke-direct {p0, p2}, Lcom/bytedance/gameprotect/h;->b(Lcom/bytedance/gameprotect/IEmulatorCallback;)V

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method
