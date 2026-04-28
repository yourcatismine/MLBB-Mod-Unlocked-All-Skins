.class public Lcom/bytedance/framwork/core/sdklib/thread/c;
.super Ljava/lang/Object;
.source "LogEventManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/framwork/core/sdklib/thread/c$a;
    }
.end annotation


# static fields
.field public static final ASYNC_EVENT_MANAGER_THREAD:Ljava/lang/String; = "LogSendManager-Thread"

.field private static d:J = 0x1388L


# instance fields
.field a:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/bytedance/framwork/core/sdklib/thread/b;",
            ">;"
        }
    .end annotation
.end field

.field private b:Lcom/bytedance/framwork/core/sdklib/thread/d;

.field private volatile c:Z

.field private final e:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->c:Z

    new-instance v0, Lcom/bytedance/framwork/core/sdklib/thread/c$1;

    invoke-direct {v0, p0}, Lcom/bytedance/framwork/core/sdklib/thread/c$1;-><init>(Lcom/bytedance/framwork/core/sdklib/thread/c;)V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->e:Ljava/lang/Runnable;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Lcom/bytedance/framwork/core/sdklib/thread/d;

    const-string v1, "LogSendManager-Thread"

    invoke-direct {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/d;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-virtual {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->start()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/framwork/core/sdklib/thread/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/framwork/core/sdklib/thread/c;-><init>()V

    return-void
.end method

.method static synthetic a()J
    .locals 2

    sget-wide v0, Lcom/bytedance/framwork/core/sdklib/thread/c;->d:J

    return-wide v0
.end method

.method static synthetic a(Lcom/bytedance/framwork/core/sdklib/thread/c;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->c:Z

    return p0
.end method

.method static synthetic b(Lcom/bytedance/framwork/core/sdklib/thread/c;)Lcom/bytedance/framwork/core/sdklib/thread/d;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    return-object p0
.end method

.method public static getInstance()Lcom/bytedance/framwork/core/sdklib/thread/c;
    .locals 1

    sget-object v0, Lcom/bytedance/framwork/core/sdklib/thread/c$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/c;

    return-object v0
.end method


# virtual methods
.method public addTimeTask(Lcom/bytedance/framwork/core/sdklib/thread/b;)V
    .locals 3

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-boolean p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->c:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->e:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->e:Ljava/lang/Runnable;

    sget-wide v1, Lcom/bytedance/framwork/core/sdklib/thread/c;->d:J

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedance/framwork/core/sdklib/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public post(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public postDelay(Ljava/lang/Runnable;J)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/framwork/core/sdklib/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public removeCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeTimeTask(Lcom/bytedance/framwork/core/sdklib/thread/b;)V
    .locals 1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public restore()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->c:Z

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->e:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->e:Ljava/lang/Runnable;

    sget-wide v2, Lcom/bytedance/framwork/core/sdklib/thread/c;->d:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/framwork/core/sdklib/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public sendMessage(Landroid/os/Message;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-virtual {v0, p1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public stopLoop()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->c:Z

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->b:Lcom/bytedance/framwork/core/sdklib/thread/d;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/c;->e:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
