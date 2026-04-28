.class public Lcom/bytedance/apm6/cpu/service/a;
.super Ljava/lang/Object;
.source "CurrentCpuDataHolder.java"

# interfaces
.implements Lcom/bytedance/apm6/service/perf/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm6/cpu/service/a$a;
    }
.end annotation


# instance fields
.field private a:D

.field private b:D

.field private c:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;>;"
        }
    .end annotation
.end field

.field private d:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/service/a;->a:D

    iput-wide v0, p0, Lcom/bytedance/apm6/cpu/service/a;->b:D

    new-instance v0, Landroid/util/Pair;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->c:Landroid/util/Pair;

    new-instance v0, Landroid/util/Pair;

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->d:Landroid/util/Pair;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm6/cpu/service/a$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm6/cpu/service/a;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm6/cpu/service/a;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm6/cpu/service/a$a;->a()Lcom/bytedance/apm6/cpu/service/a;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getCpuRate()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/service/a;->a:D

    return-wide v0
.end method

.method public getCpuSpeed()D
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm6/cpu/service/a;->b:D

    return-wide v0
.end method

.method public getExceptionThreadList()Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->d:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->d:Landroid/util/Pair;

    return-object v0

    :cond_0
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/service/a;->d:Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    new-instance v2, Ljava/util/LinkedList;

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/service/a;->d:Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/util/Collection;

    invoke-direct {v2, v3}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public getThreadList()Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->c:Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->c:Landroid/util/Pair;

    return-object v0

    :cond_0
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/service/a;->c:Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    new-instance v2, Ljava/util/LinkedList;

    iget-object v3, p0, Lcom/bytedance/apm6/cpu/service/a;->c:Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/util/Collection;

    invoke-direct {v2, v3}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public refreshData(DD)V
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm6/cpu/service/a;->a:D

    iput-wide p3, p0, Lcom/bytedance/apm6/cpu/service/a;->b:D

    return-void
.end method

.method public declared-synchronized refreshExceptionTopThreadData(Ljava/util/LinkedList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/util/Pair;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->d:Landroid/util/Pair;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized refreshTopThreadData(Ljava/util/LinkedList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/apm6/service/perf/a$a;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    new-instance v0, Landroid/util/Pair;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/apm6/cpu/service/a;->c:Landroid/util/Pair;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
