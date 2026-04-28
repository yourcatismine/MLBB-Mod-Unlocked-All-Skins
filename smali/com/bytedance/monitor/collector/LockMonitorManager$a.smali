.class Lcom/bytedance/monitor/collector/LockMonitorManager$a;
.super Ljava/lang/Object;
.source "LockMonitorManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/monitor/collector/LockMonitorManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private a:J

.field private b:J

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method private constructor <init>(JJLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->a:J

    iput-wide p3, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->b:J

    iput-object p6, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->d:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method static a(Ljava/lang/String;)V
    .locals 8

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    :try_start_0
    const-string v0, "&#&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$000()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$100()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$100()Ljava/util/concurrent/BlockingQueue;

    move-result-object v4

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0xc8

    invoke-interface {v4, v6, v7, v5}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_2

    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$200()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$200()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_2
    invoke-static {v4}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$202(Ljava/lang/String;)Ljava/lang/String;

    :goto_0
    move-object v7, v4

    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$100()Ljava/util/concurrent/BlockingQueue;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {}, Lcom/bytedance/monitor/collector/LockMonitorManager;->access$100()Ljava/util/concurrent/BlockingQueue;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/concurrent/BlockingQueue;->clear()V

    :cond_3
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_5

    :try_start_2
    new-instance v0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    aget-object p0, p0, v1

    move-object v1, v0

    move-wide v2, v3

    move-wide v4, v5

    move-object v6, p0

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/monitor/collector/LockMonitorManager$a;-><init>(JJLjava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p0

    new-instance v1, Lcom/bytedance/monitor/collector/LockMonitorManager$a$1;

    invoke-direct {v1, v0}, Lcom/bytedance/monitor/collector/LockMonitorManager$a$1;-><init>(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V

    invoke-virtual {p0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0

    :cond_4
    new-instance v0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    aget-object p0, p0, v1

    const-string v7, ""

    move-object v1, v0

    move-wide v2, v3

    move-wide v4, v5

    move-object v6, p0

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/monitor/collector/LockMonitorManager$a;-><init>(JJLjava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/thread/b;->getInstance()Lcom/bytedance/apm/thread/b;

    move-result-object p0

    new-instance v1, Lcom/bytedance/monitor/collector/LockMonitorManager$a$2;

    invoke-direct {v1, v0}, Lcom/bytedance/monitor/collector/LockMonitorManager$a$2;-><init>(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)V

    invoke-virtual {p0, v1}, Lcom/bytedance/apm/thread/b;->post(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_5
    :goto_1
    return-void
.end method

.method static synthetic b(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->b:J

    return-wide v0
.end method

.method static synthetic d(Lcom/bytedance/monitor/collector/LockMonitorManager$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/monitor/collector/LockMonitorManager$a;->a:J

    return-wide v0
.end method
