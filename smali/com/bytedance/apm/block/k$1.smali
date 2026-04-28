.class Lcom/bytedance/apm/block/k$1;
.super Ljava/lang/Object;
.source "StackThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/block/k;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/k;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a([Ljava/lang/StackTraceElement;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/concurrent/TimeoutException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "main thread task execute more than "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->a(Lcom/bytedance/apm/block/k;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/Exception;->setStackTrace([Ljava/lang/StackTraceElement;)V

    const-string p1, "StackThread"

    const-string v1, "block detected"

    invoke-static {p1, v1, v0}, Lcom/bytedance/common/utility/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/block/d;->b()V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v3}, Lcom/bytedance/apm/block/k;->c(Lcom/bytedance/apm/block/k;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/bytedance/apm/block/d;->n:J

    iget-object v2, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v2

    iput-object v0, v2, Lcom/bytedance/apm/block/d;->p:[Ljava/lang/StackTraceElement;

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0, v0}, Lcom/bytedance/apm/block/k$1;->a([Ljava/lang/StackTraceElement;)V

    :cond_2
    iget-object v2, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v2}, Lcom/bytedance/apm/block/k;->d(Lcom/bytedance/apm/block/k;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_3

    aget-object v3, v0, v1

    iget-object v4, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v4}, Lcom/bytedance/apm/block/k;->d(Lcom/bytedance/apm/block/k;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\tat "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v0}, Lcom/bytedance/apm/block/k;->b(Lcom/bytedance/apm/block/k;)Lcom/bytedance/apm/block/d;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/apm/block/k$1;->a:Lcom/bytedance/apm/block/k;

    invoke-static {v1}, Lcom/bytedance/apm/block/k;->d(Lcom/bytedance/apm/block/k;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/bytedance/apm/block/d;->r:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/apm/l;->getInstance()Lcom/bytedance/apm/l;

    move-result-object v1

    const-string v2, "block_deal_exception"

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/apm/l;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
