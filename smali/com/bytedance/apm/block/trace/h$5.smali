.class final Lcom/bytedance/apm/block/trace/h$5;
.super Ljava/lang/Object;
.source "MethodCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/h;->r()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->n()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->b()I

    move-result v1

    const v2, 0x7fffffff

    const/4 v3, 0x1

    if-eq v1, v2, :cond_0

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->b()I

    move-result v1

    if-ne v1, v3, :cond_1

    :cond_0
    const/4 v1, -0x2

    invoke-static {v1}, Lcom/bytedance/apm/block/trace/h;->a(I)I

    invoke-static {v3}, Lcom/bytedance/apm/block/trace/h;->a(Z)Z

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
