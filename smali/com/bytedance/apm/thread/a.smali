.class public Lcom/bytedance/apm/thread/a;
.super Ljava/lang/Object;
.source "ApmHandlerThread.java"


# static fields
.field private static a:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/os/HandlerThread;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile b:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/bytedance/apm/thread/a;->a:Ljava/util/HashSet;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/bytedance/apm/thread/a;->b:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultMainHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/bytedance/apm/thread/a;->b:Landroid/os/Handler;

    return-object v0
.end method

.method public static getNewHandlerThread(Ljava/lang/String;)Landroid/os/HandlerThread;
    .locals 1

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lcom/bytedance/apm/thread/a;->getNewHandlerThread(Ljava/lang/String;I)Landroid/os/HandlerThread;

    move-result-object p0

    return-object p0
.end method

.method public static getNewHandlerThread(Ljava/lang/String;I)Landroid/os/HandlerThread;
    .locals 2

    sget-object v0, Lcom/bytedance/apm/thread/a;->a:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/os/HandlerThread;

    invoke-direct {v0, p0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    const/4 p0, -0x1

    if-eq p1, p0, :cond_2

    invoke-virtual {v0, p1}, Landroid/os/HandlerThread;->setPriority(I)V

    :cond_2
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    sget-object p0, Lcom/bytedance/apm/thread/a;->a:Ljava/util/HashSet;

    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static getThreadWithHandler(Ljava/lang/String;)Lcom/bytedance/apm/thread/d;
    .locals 1

    new-instance v0, Lcom/bytedance/apm/thread/d;

    invoke-direct {v0, p0}, Lcom/bytedance/apm/thread/d;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/bytedance/apm/thread/d;->start()V

    return-object v0
.end method
