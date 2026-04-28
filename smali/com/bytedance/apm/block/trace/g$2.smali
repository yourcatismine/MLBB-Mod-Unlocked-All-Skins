.class Lcom/bytedance/apm/block/trace/g$2;
.super Ljava/lang/Object;
.source "MainThreadMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm/block/trace/g;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:J

.field final synthetic c:Lcom/bytedance/apm/block/trace/g;


# direct methods
.method constructor <init>(Lcom/bytedance/apm/block/trace/g;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/block/trace/g$2;->c:Lcom/bytedance/apm/block/trace/g;

    iput-wide p2, p0, Lcom/bytedance/apm/block/trace/g$2;->a:J

    iput-wide p4, p0, Lcom/bytedance/apm/block/trace/g$2;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/bytedance/apm/block/trace/g$2;->c:Lcom/bytedance/apm/block/trace/g;

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/g;->c(Lcom/bytedance/apm/block/trace/g;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/bytedance/apm/block/a;

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getTopActivityClassName()Ljava/lang/String;

    move-result-object v3

    iget-wide v4, p0, Lcom/bytedance/apm/block/trace/g$2;->a:J

    iget-wide v6, p0, Lcom/bytedance/apm/block/trace/g$2;->b:J

    invoke-virtual/range {v2 .. v7}, Lcom/bytedance/apm/block/a;->doFrame(Ljava/lang/String;JJ)V

    goto :goto_0

    :cond_0
    return-void
.end method
