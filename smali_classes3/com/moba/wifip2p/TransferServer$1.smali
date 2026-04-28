.class Lcom/moba/wifip2p/TransferServer$1;
.super Ljava/lang/Object;
.source "TransferServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferServer;->bindToServerPort()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferServer;

.field final synthetic val$serverSocket:Ljava/net/ServerSocket;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferServer;Ljava/net/ServerSocket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    iput-object p2, p0, Lcom/moba/wifip2p/TransferServer$1;->val$serverSocket:Ljava/net/ServerSocket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-wide/16 v0, 0x0

    :cond_0
    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetisFinished(Lcom/moba/wifip2p/TransferServer;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgettransBytes(Lcom/moba/wifip2p/TransferServer;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferServer$1;->val$serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v2

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetbufferSize(Lcom/moba/wifip2p/TransferServer;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/net/Socket;->setReceiveBufferSize(I)V

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetremoteIP(Lcom/moba/wifip2p/TransferServer;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v4}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetremoteIP(Lcom/moba/wifip2p/TransferServer;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/net/Socket;->close()V

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-virtual {v3, v2}, Lcom/moba/wifip2p/TransferServer;->getFile(Ljava/net/Socket;)V

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-virtual {v2}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fputremoteIP(Lcom/moba/wifip2p/TransferServer;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgettransBytes(Lcom/moba/wifip2p/TransferServer;)J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-eqz v5, :cond_3

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TimeoutException"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fgetisFinished(Lcom/moba/wifip2p/TransferServer;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Socket closed"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/moba/wifip2p/TransferServer$1;->this$0:Lcom/moba/wifip2p/TransferServer;

    sget-object v4, Lcom/moba/wifip2p/P2PTransferStatus;->TransferError:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " getLocalPort: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferServer$1;->val$serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v4, v2}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$monStateChange(Lcom/moba/wifip2p/TransferServer;Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    goto/16 :goto_0
.end method
