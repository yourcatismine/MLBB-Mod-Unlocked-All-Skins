.class Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;
.super Ljava/lang/Object;
.source "CPUFreqCollector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/cpu/CPUFreqCollector;->_start(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v0}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v0}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v2

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/moba/unityplugin/AndroidUtile;->GetCpusAllCoreCurFreq()[D

    move-result-object v0

    if-nez v0, :cond_1

    monitor-exit v2

    return-void

    :cond_1
    iget-object v3, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v3}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdataSize(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-static {v3, v4}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fputdataSize(Lcom/moba/unityplugin/cpu/CPUFreqCollector;I)V

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_0
    iget-object v7, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v7}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetcoreCount(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)I

    move-result v7

    if-ge v6, v7, :cond_5

    if-lt v6, v3, :cond_2

    goto :goto_1

    :cond_2
    aget-wide v7, v0, v6

    iget-object v9, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v9}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v9

    aget-object v9, v9, v6

    aget-wide v10, v9, v4

    iget-object v9, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v9}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v9

    aget-object v9, v9, v6

    aget-wide v12, v9, v5

    iget-object v9, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v9}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v9

    aget-object v9, v9, v6

    const/4 v14, 0x2

    aget-wide v15, v9, v14

    iget-object v9, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v9}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v9

    aget-object v9, v9, v6

    add-double/2addr v10, v7

    aput-wide v10, v9, v4

    cmpg-double v9, v12, v7

    if-gez v9, :cond_3

    iget-object v9, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v9}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v9

    aget-object v9, v9, v6

    aput-wide v7, v9, v5

    :cond_3
    cmpl-double v9, v15, v7

    if-lez v9, :cond_4

    iget-object v9, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v9}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdata(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)[[D

    move-result-object v9

    aget-object v9, v9, v6

    aput-wide v7, v9, v14

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    monitor-exit v2

    goto :goto_2

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    iget-object v2, v1, Lcom/moba/unityplugin/cpu/CPUFreqCollector$1;->this$0:Lcom/moba/unityplugin/cpu/CPUFreqCollector;

    invoke-static {v2}, Lcom/moba/unityplugin/cpu/CPUFreqCollector;->-$$Nest$fgetdebug(Lcom/moba/unityplugin/cpu/CPUFreqCollector;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "CPUFreqCollector"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "start, Exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_2
    return-void
.end method
