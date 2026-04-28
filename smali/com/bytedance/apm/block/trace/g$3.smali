.class Lcom/bytedance/apm/block/trace/g$3;
.super Ljava/lang/Object;
.source "MainThreadMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/g;->onFront(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/trace/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/g;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "mCallbackQueues"

    const-string v1, "mLock"

    :try_start_0
    iget-object v2, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    new-instance v3, Lcom/bytedance/apm/block/trace/g$3$1;

    invoke-direct {v3, p0}, Lcom/bytedance/apm/block/trace/g$3$1;-><init>(Lcom/bytedance/apm/block/trace/g$3;)V

    iput-object v3, v2, Lcom/bytedance/apm/block/trace/g;->b:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v2}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v2}, Lcom/bytedance/apm/block/trace/g;->e(Lcom/bytedance/apm/block/trace/g;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v2}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object v1, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;[Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/g;->f(Lcom/bytedance/apm/block/trace/g;)[Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;[Ljava/lang/Object;)[Ljava/lang/Object;

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v1, 0x16

    const/16 v2, 0x1c

    const-string v3, "mFrameInfo"

    if-ne v0, v2, :cond_2

    :try_start_1
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v2

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    invoke-static {v0, v2}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;[J)[J

    goto :goto_0

    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v2, :cond_3

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v2

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "frameInfo"

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/block/trace/g;->b(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    invoke-static {v0, v2}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;[J)[J

    goto :goto_0

    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v1, :cond_4

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->d(Lcom/bytedance/apm/block/trace/g;)Landroid/view/Choreographer;

    move-result-object v2

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2, v3}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    invoke-static {v0, v2}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;[J)[J

    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->g(Lcom/bytedance/apm/block/trace/g;)[J

    move-result-object v0

    if-nez v0, :cond_5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-le v0, v1, :cond_5

    const-string v0, "FrameInfoIsNull"

    invoke-static {v0}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/String;)V

    :cond_5
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->e(Lcom/bytedance/apm/block/trace/g;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_6

    const-string v0, "CallbackQueueLockIsNull"

    invoke-static {v0}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/String;)V

    :cond_6
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->f(Lcom/bytedance/apm/block/trace/g;)[Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_7

    const-string v0, "callbackQueuesIsNull"

    invoke-static {v0}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/String;)V

    :cond_7
    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->f(Lcom/bytedance/apm/block/trace/g;)[Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v3, "addCallbackLocked"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    const-class v2, Ljava/lang/Object;

    const/4 v5, 0x1

    aput-object v2, v4, v5

    const-class v2, Ljava/lang/Object;

    const/4 v5, 0x2

    aput-object v2, v4, v5

    invoke-static {v0, v1, v3, v4}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$3;->a:Lcom/bytedance/apm/block/trace/g;

    iget-object v1, v0, Lcom/bytedance/apm/block/trace/g;->b:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcom/bytedance/apm/block/trace/g;->a(Lcom/bytedance/apm/block/trace/g;Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "MainThreadMonitor_fullFps"

    invoke-static {v0, v1}, Lcom/bytedance/services/apm/api/b;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
