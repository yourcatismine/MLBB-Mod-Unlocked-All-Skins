.class public Lcom/bytedance/apm/thread/c;
.super Ljava/lang/Object;
.source "LogBypassStoreEventManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/thread/c$a;
    }
.end annotation


# instance fields
.field private volatile a:Ljava/util/concurrent/ExecutorService;


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/apm/thread/c$1;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/thread/c$1;-><init>(Lcom/bytedance/apm/thread/c;)V

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/thread/c;->a:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/thread/c$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/thread/c;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/thread/c;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/c;->isInternalTest()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/apm/thread/c$a;->a:Lcom/bytedance/apm/thread/c;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public post(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/apm/thread/c;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
