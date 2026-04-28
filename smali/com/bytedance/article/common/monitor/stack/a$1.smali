.class Lcom/bytedance/article/common/monitor/stack/a$1;
.super Ljava/lang/Object;
.source "CacheExceptionLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/article/common/monitor/stack/a;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/article/common/monitor/stack/a;


# direct methods
.method constructor <init>(Lcom/bytedance/article/common/monitor/stack/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/stack/a$1;->a:Lcom/bytedance/article/common/monitor/stack/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->isConfigReady()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iget-object v1, p0, Lcom/bytedance/article/common/monitor/stack/a$1;->a:Lcom/bytedance/article/common/monitor/stack/a;

    invoke-static {v1}, Lcom/bytedance/article/common/monitor/stack/a;->a(Lcom/bytedance/article/common/monitor/stack/a;)Ljava/util/LinkedList;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/bytedance/article/common/monitor/stack/a$1;->a:Lcom/bytedance/article/common/monitor/stack/a;

    invoke-static {v2}, Lcom/bytedance/article/common/monitor/stack/a;->a(Lcom/bytedance/article/common/monitor/stack/a;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/stack/a$1;->a:Lcom/bytedance/article/common/monitor/stack/a;

    invoke-static {v2}, Lcom/bytedance/article/common/monitor/stack/a;->a(Lcom/bytedance/article/common/monitor/stack/a;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :goto_0
    :try_start_2
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/article/common/monitor/stack/h;

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/article/common/monitor/stack/c;->getInstance()Lcom/bytedance/article/common/monitor/stack/c;

    move-result-object v2

    iget-object v3, v1, Lcom/bytedance/article/common/monitor/stack/h;->type:Ljava/lang/String;

    iget-object v1, v1, Lcom/bytedance/article/common/monitor/stack/h;->value:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v1, v4, v5}, Lcom/bytedance/article/common/monitor/stack/c;->enqueue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-void
.end method
