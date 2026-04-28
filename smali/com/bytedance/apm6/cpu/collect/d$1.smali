.class Lcom/bytedance/apm6/cpu/collect/d$1;
.super Lcom/bytedance/apm6/util/timetask/a;
.source "CpuDataCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/cpu/collect/d;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/cpu/collect/d;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/cpu/collect/d;JJ)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/apm6/util/timetask/a;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "run: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {v1}, Lcom/bytedance/apm6/cpu/collect/d;->a(Lcom/bytedance/apm6/cpu/collect/d;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "APM-CPU"

    invoke-static {v1, v0}, Lcom/bytedance/apm6/util/log/b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {}, Lcom/bytedance/apm6/cpu/collect/b;->getInstance()Lcom/bytedance/apm6/cpu/collect/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/apm6/cpu/collect/b;->isFront()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/bytedance/apm6/cpu/collect/d;->a(Lcom/bytedance/apm6/cpu/collect/d;Z)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {v2}, Lcom/bytedance/apm6/cpu/collect/d;->b(Lcom/bytedance/apm6/cpu/collect/d;)J

    move-result-wide v2

    sub-long v2, v0, v2

    iget-object v4, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {v4}, Lcom/bytedance/apm6/cpu/collect/d;->a(Lcom/bytedance/apm6/cpu/collect/d;)J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    iget-object v2, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {v2, v0, v1}, Lcom/bytedance/apm6/cpu/collect/d;->a(Lcom/bytedance/apm6/cpu/collect/d;J)J

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {v0}, Lcom/bytedance/apm6/cpu/collect/d;->c(Lcom/bytedance/apm6/cpu/collect/d;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    invoke-static {v0}, Lcom/bytedance/apm6/cpu/collect/d;->d(Lcom/bytedance/apm6/cpu/collect/d;)V

    :cond_1
    iget-object v0, p0, Lcom/bytedance/apm6/cpu/collect/d$1;->a:Lcom/bytedance/apm6/cpu/collect/d;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/apm6/cpu/collect/d;->b(Lcom/bytedance/apm6/cpu/collect/d;Z)Z

    :cond_2
    return-void
.end method
