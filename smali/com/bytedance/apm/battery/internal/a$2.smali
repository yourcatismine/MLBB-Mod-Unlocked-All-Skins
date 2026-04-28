.class Lcom/bytedance/apm/battery/internal/a$2;
.super Ljava/lang/Object;
.source "BatteryDataManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/battery/internal/a;->handleReportAndHandleCache()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm/battery/internal/a;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/battery/internal/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    invoke-static {v0}, Lcom/bytedance/apm/battery/internal/a;->a(Lcom/bytedance/apm/battery/internal/a;)V

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/apm/battery/internal/a;->a(Lcom/bytedance/apm/battery/internal/a;Z)Z

    iget-object v0, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    invoke-static {v0}, Lcom/bytedance/apm/battery/internal/a;->b(Lcom/bytedance/apm/battery/internal/a;)Ljava/util/LinkedList;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/LinkedList;

    iget-object v2, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    invoke-static {v2}, Lcom/bytedance/apm/battery/internal/a;->b(Lcom/bytedance/apm/battery/internal/a;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    invoke-static {v2}, Lcom/bytedance/apm/battery/internal/a;->b(Lcom/bytedance/apm/battery/internal/a;)Ljava/util/LinkedList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/apm/entity/b;

    iget-object v2, p0, Lcom/bytedance/apm/battery/internal/a$2;->a:Lcom/bytedance/apm/battery/internal/a;

    invoke-virtual {v2, v1}, Lcom/bytedance/apm/battery/internal/a;->record(Lcom/bytedance/apm/entity/b;)V

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method
