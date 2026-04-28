.class final Lcom/bytedance/apm/block/trace/h$1;
.super Lcom/bytedance/monitor/collector/a;
.source "MethodCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/apm/block/trace/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/monitor/collector/a;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatchEnd(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/monitor/collector/a;->dispatchEnd(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->d()V

    return-void
.end method

.method public dispatchStart(Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/bytedance/monitor/collector/a;->dispatchStart(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->c()V

    return-void
.end method

.method public isValid()Z
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->a()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->a()Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/bytedance/apm/block/trace/h;->a(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/block/trace/h;->b()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
