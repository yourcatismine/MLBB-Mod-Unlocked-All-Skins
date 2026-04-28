.class Lcom/bytedance/framwork/core/sdklib/thread/d$a;
.super Ljava/lang/Object;
.source "ThreadWithHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/framwork/core/sdklib/thread/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/framwork/core/sdklib/thread/d;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdklib/thread/d;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 5

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->c(Lcom/bytedance/framwork/core/sdklib/thread/d;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->c(Lcom/bytedance/framwork/core/sdklib/thread/d;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/framwork/core/sdklib/thread/d$c;

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->b(Lcom/bytedance/framwork/core/sdklib/thread/d;)Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->b(Lcom/bytedance/framwork/core/sdklib/thread/d;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, v0, Lcom/bytedance/framwork/core/sdklib/thread/d$c;->a:Landroid/os/Message;

    iget-wide v3, v0, Lcom/bytedance/framwork/core/sdklib/thread/d$c;->b:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method b()V
    .locals 2

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->d(Lcom/bytedance/framwork/core/sdklib/thread/d;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->b(Lcom/bytedance/framwork/core/sdklib/thread/d;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/d;->b(Lcom/bytedance/framwork/core/sdklib/thread/d;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a:Lcom/bytedance/framwork/core/sdklib/thread/d;

    invoke-static {v1}, Lcom/bytedance/framwork/core/sdklib/thread/d;->d(Lcom/bytedance/framwork/core/sdklib/thread/d;)Ljava/util/Queue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public run()V
    .locals 0

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->b()V

    invoke-virtual {p0}, Lcom/bytedance/framwork/core/sdklib/thread/d$a;->a()V

    return-void
.end method
