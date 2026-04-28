.class Lcom/moba/sevenzip/SevenZipTask$1;
.super Ljava/lang/Object;
.source "SevenZipTask.java"

# interfaces
.implements Lcom/moba/sevenzip/ISevenZipNativeCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/sevenzip/SevenZipTask;->extract()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/sevenzip/SevenZipTask;


# direct methods
.method constructor <init>(Lcom/moba/sevenzip/SevenZipTask;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .locals 9

    const-string v0, "SevenZipTask-Retry-"

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmIsNativeOnErrorCalled(Lcom/moba/sevenzip/SevenZipTask;Z)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBeginTime(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-static {v1, v3, v4}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmMaxRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v3

    const-string v4, ", filePath: "

    const-string v5, ", taskType: "

    const-string v6, " ms, taskId: "

    const-string v7, "elapsedTime: "

    const-string v8, "SevenZipTask"

    if-ge v1, v3, :cond_0

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result p2

    add-int/2addr p2, v2

    invoke-static {p1, p2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmRetryCount(Lcom/moba/sevenzip/SevenZipTask;I)V

    :try_start_0
    new-instance p1, Ljava/util/Timer;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/Timer;-><init>(Ljava/lang/String;)V

    new-instance p2, Lcom/moba/sevenzip/SevenZipTask$1$1;

    invoke-direct {p2, p0}, Lcom/moba/sevenzip/SevenZipTask$1$1;-><init>(Lcom/moba/sevenzip/SevenZipTask$1;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    invoke-virtual {p1, p2, v0, v1}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", extract, onError, progress: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", retryCount: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmMaxRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", Throwable: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileSize(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileName(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0, p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmErrorCode(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1, p2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmErrorMsg(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object p1

    if-eqz p1, :cond_1

    :try_start_1
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-interface {p1, p2}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskFailed(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", extract, onError, Throwable: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method

.method public onGetFileNum(I)V
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBeginTime(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileLock(Lcom/moba/sevenzip/SevenZipTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0, p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileLock(Lcom/moba/sevenzip/SevenZipTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object p1

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-interface {p1, v0}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskSetTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "elapsedTime: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms, taskId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", taskType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", filePath: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extract, onGetFileNum, Throwable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SevenZipTask"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onProgress(Ljava/lang/String;J)V
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBeginTime(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileLock(Lcom/moba/sevenzip/SevenZipTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileLock(Lcom/moba/sevenzip/SevenZipTask;)Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0, p2, p3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileSize(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object p2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p2, p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileName(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    :try_start_0
    iget-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object p1

    iget-object p2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-interface {p1, p2}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskSetProgress(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "elapsedTime: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " ms, taskId: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, ", taskType: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ", filePath: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {p3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", extract, onProgress, Throwable: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SevenZipTask"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBeginTime(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v0

    const-string v1, ", filePath: "

    const-string v2, ", taskType: "

    const-string v3, " ms, taskId: "

    const-string v4, "elapsedTime: "

    const-string v5, "SevenZipTask"

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v0

    if-lez v0, :cond_3

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", extract, onStart, progress: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", retryCount: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmMaxRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v6

    if-gtz v6, :cond_2

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v6

    if-lez v6, :cond_1

    goto :goto_0

    :cond_1
    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v6

    if-lez v6, :cond_3

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object v0

    if-eqz v0, :cond_4

    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object v0

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-interface {v0, v6}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskStart(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v4}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v3

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extract, onStart, Throwable: "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method

.method public onSucceed()V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBeginTime(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    invoke-static {v2, v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v0

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    const-string v2, ", filePath: "

    const-string v3, ", taskType: "

    const-string v4, " ms, taskId: "

    const-string v5, "elapsedTime: "

    const-string v6, "SevenZipTask"

    if-le v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extract, onSucceeded, progress: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", retryCount: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmMaxRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    iget-object v7, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v7

    if-le v1, v7, :cond_0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmRetryCount(Lcom/moba/sevenzip/SevenZipTask;)I

    move-result v1

    if-lez v1, :cond_1

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const-wide/16 v7, 0x0

    invoke-static {v0, v7, v8}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileSize(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileName(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const/4 v7, 0x0

    invoke-static {v0, v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmErrorCode(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0, v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmErrorMsg(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipTaskCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-interface {v0, v1}, Lcom/moba/sevenzip/ISevenZipTaskCallback;->onSevenZipTaskSucceeded(Lcom/moba/sevenzip/SevenZipTask;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmElapsedTimeMS(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v7

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v4}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/sevenzip/SevenZipTask$1;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v2}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", extract, onSucceed, Throwable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method
