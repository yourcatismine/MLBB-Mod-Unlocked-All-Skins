.class Lcom/moba/wifip2p/TransferClient$2;
.super Ljava/lang/Object;
.source "TransferClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferClient;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferClient;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferClient;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetzipPath(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "diffP2PfileList.txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v2, v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$mgetFilePath(Lcom/moba/wifip2p/TransferClient;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgettotalCount(Lcom/moba/wifip2p/TransferClient;)I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferClient;->sendFileThread:Ljava/util/concurrent/ExecutorService;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v5}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetzipPath(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "diffP2PfileListT.txt"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$msendFile(Lcom/moba/wifip2p/TransferClient;Ljava/io/File;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    invoke-static {}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$sfgetfile_idx()I

    move-result v0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v0, v2, :cond_3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetmoduleIDs(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetlastModuleId(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgettotalCount(Lcom/moba/wifip2p/TransferClient;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputtotalCount(Lcom/moba/wifip2p/TransferClient;I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferClient;->sendFileThread:Ljava/util/concurrent/ExecutorService;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$sfgetfile_idx()I

    move-result v4

    iget-object v5, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v5, v5, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget-object v6, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v6, v6, Lcom/moba/wifip2p/TransferClient;->filesInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v7}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetmoduleIDs(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v4, v5, v6, v7}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$msendMergeFile(Lcom/moba/wifip2p/TransferClient;IILjava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fgetmoduleIDs(Lcom/moba/wifip2p/TransferClient;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferClient;->fileList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$sfputfile_idx(I)V

    :cond_3
    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0, v3}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputcheckComplete(Lcom/moba/wifip2p/TransferClient;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferClient$2;->this$0:Lcom/moba/wifip2p/TransferClient;

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->StartClientFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Read fileList Failed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$monStateChange(Lcom/moba/wifip2p/TransferClient;Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_2
    return-void
.end method
