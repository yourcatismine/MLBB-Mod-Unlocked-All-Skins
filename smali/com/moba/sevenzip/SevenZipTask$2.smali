.class Lcom/moba/sevenzip/SevenZipTask$2;
.super Ljava/lang/Thread;
.source "SevenZipTask.java"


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

    iput-object p1, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, ", filePath: "

    const-string v1, ", taskType: "

    const-string v2, "SevenZipTask"

    const-string v3, "taskId: "

    const/16 v4, 0xa

    :try_start_0
    invoke-static {v4}, Landroid/os/Process;->setThreadPriority(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmTotalFileCount(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v4, v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileCount(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const-wide/16 v6, 0x0

    invoke-static {v4, v6, v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileSize(Lcom/moba/sevenzip/SevenZipTask;J)V

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    const-string v6, ""

    invoke-static {v4, v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmCurrentFileName(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v4, v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmErrorCode(Lcom/moba/sevenzip/SevenZipTask;I)V

    iget-object v4, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v4, v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fputmErrorMsg(Lcom/moba/sevenzip/SevenZipTask;Ljava/lang/String;)V

    const/4 v4, -0x1

    :try_start_1
    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v5

    sget-object v6, Lcom/moba/sevenzip/SevenZipTask$TaskType;->ASSET:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    if-ne v5, v6, :cond_0

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmAssetManager(Lcom/moba/sevenzip/SevenZipTask;)Landroid/content/res/AssetManager;

    move-result-object v6

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v7

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmOutputDir(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v8

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmNativeCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipNativeCallback;

    move-result-object v9

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBufSize(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v10

    invoke-static/range {v6 .. v11}, Lcom/moba/sevenzip/SevenZipInterface;->nativeExtractAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Lcom/moba/sevenzip/ISevenZipNativeCallback;J)I

    move-result v0

    :goto_0
    move v4, v0

    goto/16 :goto_1

    :cond_0
    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v5

    sget-object v6, Lcom/moba/sevenzip/SevenZipTask$TaskType;->FILE:Lcom/moba/sevenzip/SevenZipTask$TaskType;

    if-ne v5, v6, :cond_1

    iget-object v5, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v5}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmOutputDir(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v7}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmNativeCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipNativeCallback;

    move-result-object v7

    iget-object v8, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v8}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmBufSize(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v8

    invoke-static {v5, v6, v7, v8, v9}, Lcom/moba/sevenzip/SevenZipInterface;->nativeExtractFile(Ljava/lang/String;Ljava/lang/String;Lcom/moba/sevenzip/ISevenZipNativeCallback;J)I

    move-result v0

    goto :goto_0

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v6}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", extract is not implemented"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v3}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskId(Lcom/moba/sevenzip/SevenZipTask;)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v1}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmTaskType(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/SevenZipTask$TaskType;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmFilePath(Lcom/moba/sevenzip/SevenZipTask;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", extract, run, Throwable: "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    if-eqz v4, :cond_2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmIsNativeOnErrorCalled(Lcom/moba/sevenzip/SevenZipTask;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/moba/sevenzip/SevenZipTask$2;->this$0:Lcom/moba/sevenzip/SevenZipTask;

    invoke-static {v0}, Lcom/moba/sevenzip/SevenZipTask;->-$$Nest$fgetmNativeCallback(Lcom/moba/sevenzip/SevenZipTask;)Lcom/moba/sevenzip/ISevenZipNativeCallback;

    move-result-object v0

    const-string v1, "call nativeExtractXX failed"

    invoke-interface {v0, v4, v1}, Lcom/moba/sevenzip/ISevenZipNativeCallback;->onError(ILjava/lang/String;)V

    :cond_2
    return-void
.end method
