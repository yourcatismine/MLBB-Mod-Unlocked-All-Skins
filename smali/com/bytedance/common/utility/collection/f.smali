.class public Lcom/bytedance/common/utility/collection/f;
.super Ljava/lang/Object;
.source "WeakDataSetObservable.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Landroid/database/DataSetObserver;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected final a:Lcom/bytedance/common/utility/collection/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/common/utility/collection/e<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/common/utility/collection/e;

    invoke-direct {v0}, Lcom/bytedance/common/utility/collection/e;-><init>()V

    iput-object v0, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    return-void
.end method


# virtual methods
.method public notifyChanged()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v1}, Lcom/bytedance/common/utility/collection/e;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/database/DataSetObserver;

    invoke-virtual {v2}, Landroid/database/DataSetObserver;->onChanged()V

    goto :goto_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public notifyInvalidated()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v1}, Lcom/bytedance/common/utility/collection/e;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/database/DataSetObserver;

    invoke-virtual {v2}, Landroid/database/DataSetObserver;->onInvalidated()V

    goto :goto_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public registerObserver(Landroid/database/DataSetObserver;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v1, p1}, Lcom/bytedance/common/utility/collection/e;->add(Ljava/lang/Object;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The observer is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public unregisterAll()V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v1}, Lcom/bytedance/common/utility/collection/e;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregisterObserver(Landroid/database/DataSetObserver;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/common/utility/collection/f;->a:Lcom/bytedance/common/utility/collection/e;

    invoke-virtual {v1, p1}, Lcom/bytedance/common/utility/collection/e;->remove(Ljava/lang/Object;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The observer is null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
