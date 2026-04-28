.class final Lcom/bytedance/article/common/monitor/MonitorFPS$4;
.super Ljava/lang/Object;
.source "MonitorFPS.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/article/common/monitor/MonitorFPS;->b(Ljava/lang/String;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:F


# direct methods
.method constructor <init>(Ljava/lang/String;F)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->a:Ljava/lang/String;

    iput p2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->b:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iget-object v2, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->a:Ljava/lang/String;

    invoke-static {}, Lcom/bytedance/article/common/monitor/MonitorFPS;->d()Ljava/util/HashMap;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/article/common/monitor/MonitorFPS$a;

    const/4 v4, 0x1

    if-nez v3, :cond_0

    new-instance v3, Lcom/bytedance/article/common/monitor/MonitorFPS$a;

    iget v5, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->b:F

    invoke-direct {v3, v4, v5, v0, v1}, Lcom/bytedance/article/common/monitor/MonitorFPS$a;-><init>(IFJ)V

    goto :goto_0

    :cond_0
    iget v0, v3, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->value:F

    iget v1, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->b:F

    add-float/2addr v0, v1

    iput v0, v3, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->value:F

    iget v0, v3, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->times:I

    add-int/2addr v0, v4

    iput v0, v3, Lcom/bytedance/article/common/monitor/MonitorFPS$a;->times:I

    :goto_0
    invoke-static {}, Lcom/bytedance/article/common/monitor/MonitorFPS;->d()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/apm/logging/b;->TAG_PERF:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fps: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " , value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/bytedance/article/common/monitor/MonitorFPS$4;->b:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lcom/bytedance/apm/logging/e;->i(Ljava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return-void
.end method
