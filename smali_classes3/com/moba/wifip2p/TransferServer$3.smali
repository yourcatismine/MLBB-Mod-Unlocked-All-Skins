.class Lcom/moba/wifip2p/TransferServer$3;
.super Ljava/lang/Object;
.source "TransferServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferServer;->startListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferServer;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferServer;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer$3;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$3;->this$0:Lcom/moba/wifip2p/TransferServer;

    new-instance v1, Lcom/moba/wifip2p/HighPriorityThreadFactory;

    const/16 v2, 0x9

    invoke-direct {v1, v2}, Lcom/moba/wifip2p/HighPriorityThreadFactory;-><init>(I)V

    const/4 v2, 0x2

    invoke-static {v2, v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fputexecutorService(Lcom/moba/wifip2p/TransferServer;Ljava/util/concurrent/ExecutorService;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$3;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetthreadCount(Lcom/moba/wifip2p/TransferServer;)I

    move-result v1

    new-instance v2, Lcom/moba/wifip2p/HighPriorityThreadFactory;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Lcom/moba/wifip2p/HighPriorityThreadFactory;-><init>(I)V

    invoke-static {v1, v2}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fputserverService(Lcom/moba/wifip2p/TransferServer;Ljava/util/concurrent/ExecutorService;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$3;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$mbindToServerPort(Lcom/moba/wifip2p/TransferServer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
