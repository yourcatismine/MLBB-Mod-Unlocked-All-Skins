.class Lcom/bytedance/framwork/core/sdklib/thread/a$1;
.super Ljava/lang/Object;
.source "AsyncEventManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/framwork/core/sdklib/thread/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/framwork/core/sdklib/thread/a;


# direct methods
.method constructor <init>(Lcom/bytedance/framwork/core/sdklib/thread/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/framwork/core/sdklib/thread/a$1;->a:Lcom/bytedance/framwork/core/sdklib/thread/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/a$1;->a:Lcom/bytedance/framwork/core/sdklib/thread/a;

    iget-object v0, v0, Lcom/bytedance/framwork/core/sdklib/thread/a;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/framwork/core/sdklib/thread/b;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lcom/bytedance/framwork/core/sdklib/thread/b;->onTimeEvent(J)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/a$1;->a:Lcom/bytedance/framwork/core/sdklib/thread/a;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/a;->a(Lcom/bytedance/framwork/core/sdklib/thread/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/framwork/core/sdklib/thread/a$1;->a:Lcom/bytedance/framwork/core/sdklib/thread/a;

    invoke-static {v0}, Lcom/bytedance/framwork/core/sdklib/thread/a;->b(Lcom/bytedance/framwork/core/sdklib/thread/a;)Lcom/bytedance/framwork/core/sdklib/thread/d;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/framwork/core/sdklib/thread/a;->a()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/bytedance/framwork/core/sdklib/thread/d;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
