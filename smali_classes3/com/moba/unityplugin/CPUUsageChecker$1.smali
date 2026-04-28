.class Lcom/moba/unityplugin/CPUUsageChecker$1;
.super Ljava/lang/Object;
.source "CPUUsageChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/CPUUsageChecker;->start(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/CPUUsageChecker;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/CPUUsageChecker;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v0}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmCheckThreadId(Lcom/moba/unityplugin/CPUUsageChecker;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fputmCheckThreadId(Lcom/moba/unityplugin/CPUUsageChecker;J)V

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v0}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmIntervalTimeMillis(Lcom/moba/unityplugin/CPUUsageChecker;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/cpu/CPUTools;->getCpuRateOPlus(J)Lcom/moba/unityplugin/cpu/CPURate;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v0}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmIntervalTimeMillis(Lcom/moba/unityplugin/CPUUsageChecker;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/cpu/CPUTools;->getCpuRate(J)Lcom/moba/unityplugin/cpu/CPURate;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v1}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmCPURates(Lcom/moba/unityplugin/CPUUsageChecker;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v1}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmCPURates(Lcom/moba/unityplugin/CPUUsageChecker;)Ljava/util/List;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v2}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmCPURates(Lcom/moba/unityplugin/CPUUsageChecker;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/moba/unityplugin/cpu/CPURate;->getApp()F

    move-result v2

    invoke-virtual {v0}, Lcom/moba/unityplugin/cpu/CPURate;->getSys()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v5, v2, v4

    if-ltz v5, :cond_2

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    cmpg-float v6, v2, v5

    if-gtz v6, :cond_2

    cmpl-float v4, v3, v4

    if-ltz v4, :cond_2

    cmpg-float v4, v3, v5

    if-gtz v4, :cond_2

    iget-object v4, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v4}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmCurrentProcessRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;)F

    move-result v5

    add-float/2addr v5, v2

    invoke-static {v4, v5}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fputmCurrentProcessRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;F)V

    iget-object v2, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v2}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmTotalRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;)F

    move-result v4

    add-float/2addr v4, v3

    invoke-static {v2, v4}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fputmTotalRateTotal(Lcom/moba/unityplugin/CPUUsageChecker;F)V

    iget-object v2, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v2}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmCPURates(Lcom/moba/unityplugin/CPUUsageChecker;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/moba/unityplugin/CPUUsageChecker$1;->this$0:Lcom/moba/unityplugin/CPUUsageChecker;

    invoke-static {v1}, Lcom/moba/unityplugin/CPUUsageChecker;->-$$Nest$fgetmDebug(Lcom/moba/unityplugin/CPUUsageChecker;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "CPUUsageChecker"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "start, Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    return-void
.end method
