.class Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;
.super Ljava/lang/Object;
.source "SevenZipManager.java"

# interfaces
.implements Lcom/moba/sevenzip/ISevenZipTaskCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/sevenzip/SevenZipManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TaskCallbackListener"
.end annotation


# instance fields
.field private mCanProcessFinal:Z

.field private mManager:Lcom/moba/sevenzip/SevenZipManager;

.field private mName:Ljava/lang/String;

.field final synthetic this$0:Lcom/moba/sevenzip/SevenZipManager;


# direct methods
.method public constructor <init>(Lcom/moba/sevenzip/SevenZipManager;Ljava/lang/String;Lcom/moba/sevenzip/SevenZipManager;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->this$0:Lcom/moba/sevenzip/SevenZipManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mCanProcessFinal:Z

    iput-object p2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    return-void
.end method

.method public constructor <init>(Lcom/moba/sevenzip/SevenZipManager;Ljava/lang/String;Lcom/moba/sevenzip/SevenZipManager;Z)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->this$0:Lcom/moba/sevenzip/SevenZipManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    iput-boolean p4, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mCanProcessFinal:Z

    return-void
.end method


# virtual methods
.method public onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v0, :cond_0

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskFailed, manager is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mCanProcessFinal:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-static {v0, p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$mremoveTask(Lcom/moba/sevenzip/SevenZipManager;Lcom/moba/sevenzip/SevenZipTask;)Z

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0, p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$maddFinalTask(Lcom/moba/sevenzip/SevenZipManager;Lcom/moba/sevenzip/SevenZipTask;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmTaskFailedCount(Lcom/moba/sevenzip/SevenZipManager;)I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fputmTaskFailedCount(Lcom/moba/sevenzip/SevenZipManager;I)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    if-nez v0, :cond_3

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskFailed, handlerCallback is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_3
    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p1, 0x3

    iput p1, v1, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->sendMessage(Landroid/os/Message;)Z

    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    const-string v0, "SevenZipManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", onSevenZipTaskFailed, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipManager;->getTaskRemainingCount()I

    move-result p1

    if-gtz p1, :cond_5

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-virtual {p1}, Lcom/moba/sevenzip/SevenZipManager;->getFinalTaskRemainingCount()I

    move-result p1

    if-lez p1, :cond_5

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$mprocessFinalTask(Lcom/moba/sevenzip/SevenZipManager;)V

    :cond_5
    return-void
.end method

.method public onSevenZipTaskSetProgress(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v0, :cond_0

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskSetProgress, manager is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskSetProgress, handlerCallback is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p1, 0x2

    iput p1, v1, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->sendMessage(Landroid/os/Message;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    const-string v0, "SevenZipManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", onSevenZipTaskSetProgress, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onSevenZipTaskSetTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v0, :cond_0

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskSetTotalFileCount, manager is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskSetTotalFileCount, handlerCallback is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p1, 0x1

    iput p1, v1, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->sendMessage(Landroid/os/Message;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    const-string v0, "SevenZipManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", onSevenZipTaskSetTotalFileCount, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onSevenZipTaskStart(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v0, :cond_0

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskStart, manager is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskStart, handlerCallback is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, v1, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->sendMessage(Landroid/os/Message;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    const-string v0, "SevenZipManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", onSevenZipTaskStart, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onSevenZipTaskSucceeded(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 3

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    if-nez v0, :cond_0

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskSucceeded, manager is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmTaskSucceededCount(Lcom/moba/sevenzip/SevenZipManager;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fputmTaskSucceededCount(Lcom/moba/sevenzip/SevenZipManager;I)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0, p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$mremoveTask(Lcom/moba/sevenzip/SevenZipManager;Lcom/moba/sevenzip/SevenZipTask;)Z

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "SevenZipManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", onSevenZipTaskSucceeded, handlerCallback is null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object v0

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/4 p1, 0x4

    iput p1, v1, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mManager:Lcom/moba/sevenzip/SevenZipManager;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipManager;->-$$Nest$fgetmHandlerCallback(Lcom/moba/sevenzip/SevenZipManager;)Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/moba/sevenzip/SevenZipManager$HandlerCallback;->sendMessage(Landroid/os/Message;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    const-string v0, "SevenZipManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipManager$TaskCallbackListener;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", onSevenZipTaskSucceeded, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
