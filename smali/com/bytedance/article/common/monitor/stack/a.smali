.class public Lcom/bytedance/article/common/monitor/stack/a;
.super Ljava/lang/Object;
.source "CacheExceptionLog.java"


# static fields
.field private static final b:I = 0x28


# instance fields
.field private final a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/article/common/monitor/stack/h;",
            ">;"
        }
    .end annotation
.end field

.field private volatile c:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/article/common/monitor/stack/a;->a:Ljava/util/LinkedList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/article/common/monitor/stack/a;->c:Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/article/common/monitor/stack/a;)Ljava/util/LinkedList;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/article/common/monitor/stack/a;->a:Ljava/util/LinkedList;

    return-object p0
.end method


# virtual methods
.method a()V
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/article/common/monitor/stack/a;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/article/common/monitor/stack/a;->c:Z

    :cond_1
    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object v0

    new-instance v1, Lcom/bytedance/article/common/monitor/stack/a$1;

    invoke-direct {v1, p0}, Lcom/bytedance/article/common/monitor/stack/a$1;-><init>(Lcom/bytedance/article/common/monitor/stack/a;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/apm/thread/b;->submitTask(Ljava/lang/Runnable;)V

    return-void
.end method

.method a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/article/common/monitor/stack/a;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/article/common/monitor/stack/a;->a:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/article/common/monitor/stack/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/16 v2, 0x28

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lcom/bytedance/article/common/monitor/stack/a;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    :cond_1
    iget-object v1, p0, Lcom/bytedance/article/common/monitor/stack/a;->a:Ljava/util/LinkedList;

    new-instance v2, Lcom/bytedance/article/common/monitor/stack/h;

    invoke-direct {v2, p1, p2}, Lcom/bytedance/article/common/monitor/stack/h;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
