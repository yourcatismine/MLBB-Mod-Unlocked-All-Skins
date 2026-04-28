.class Lcom/moba/wifip2p/TransferServer$4;
.super Ljava/lang/Object;
.source "TransferServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferServer;->splitFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferServer;

.field final synthetic val$mergeInfo:Ljava/lang/String;

.field final synthetic val$moduleIDs:Ljava/lang/String;

.field final synthetic val$zipFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferServer;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    iput-object p2, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    iput-object p3, p0, Lcom/moba/wifip2p/TransferServer$4;->val$moduleIDs:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/wifip2p/TransferServer$4;->val$mergeInfo:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string/jumbo v0, "\u89e3\u538b\u5f00\u59cb SplitFile_Mmap"

    iget-object v1, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " fileName :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " length :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetisFinished(Lcom/moba/wifip2p/TransferServer;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetunzipingMutex(Lcom/moba/wifip2p/TransferServer;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :try_start_0
    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$monLogReport(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->val$moduleIDs:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-static {v0, v1, v3, v4}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$monDivideFileAsync(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetuseNewOpt(Lcom/moba/wifip2p/TransferServer;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    sget-object v1, Lcom/moba/wifip2p/TransferServer;->persistentDataPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetsavePath(Lcom/moba/wifip2p/TransferServer;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferServer$4;->val$mergeInfo:Ljava/lang/String;

    invoke-static {v0, v1, v3, v4}, Lcom/moba/wifip2p/ZipUtils;->SplitFile_MmapNew(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    sget-object v1, Lcom/moba/wifip2p/TransferServer;->persistentDataPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetsavePath(Lcom/moba/wifip2p/TransferServer;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferServer$4;->val$mergeInfo:Ljava/lang/String;

    invoke-static {v0, v1, v3, v4}, Lcom/moba/wifip2p/ZipUtils;->SplitFile_Mmap(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "run:  split failed e:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$monLogReport(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetunzipingMutex(Lcom/moba/wifip2p/TransferServer;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->val$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_2
    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$4;->this$0:Lcom/moba/wifip2p/TransferServer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u89e3\u538b\u7ed3\u675f SplitFile_Mmap"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$monLogReport(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;)V

    return-void
.end method
