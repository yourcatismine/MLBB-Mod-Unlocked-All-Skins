.class public Lcom/bytedance/apm6/monitor/b;
.super Ljava/lang/Object;
.source "Monitor.java"


# static fields
.field private static final a:Ljava/lang/String; = "APM-Monitor"

.field private static final b:Ljava/lang/String; = "APM-Monitor"

.field private static c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/apm6/monitor/d;",
            ">;"
        }
    .end annotation
.end field

.field private static d:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/bytedance/apm6/monitor/c;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile e:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/monitor/b;->c:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/bytedance/apm6/monitor/b;->d:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/apm6/monitor/b;->e:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/monitor/b;->d:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object v0
.end method

.method static synthetic b()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/monitor/b;->c:Ljava/util/List;

    return-object v0
.end method

.method private static declared-synchronized c()V
    .locals 4

    const-class v0, Lcom/bytedance/apm6/monitor/b;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/apm6/monitor/b;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/bytedance/apm6/monitor/b;->e:Z

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/bytedance/apm6/monitor/b$1;

    invoke-direct {v2}, Lcom/bytedance/apm6/monitor/b$1;-><init>()V

    const-string v3, "APM-Monitor"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static record(Lcom/bytedance/apm6/monitor/c;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/apm6/monitor/b;->d:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    sget-boolean p0, Lcom/bytedance/apm6/monitor/b;->e:Z

    if-nez p0, :cond_1

    invoke-static {}, Lcom/bytedance/apm6/monitor/b;->c()V

    :cond_1
    return-void
.end method

.method public static registerHandler(Lcom/bytedance/apm6/monitor/d;)V
    .locals 1

    sget-object v0, Lcom/bytedance/apm6/monitor/b;->c:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/apm6/monitor/b;->c:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
