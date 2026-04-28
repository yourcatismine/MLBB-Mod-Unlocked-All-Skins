.class Lcom/moba/wifip2p/TransferManager$22;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->SendMessageToDevice(Ljava/lang/String;ILcom/moba/wifip2p/P2PTransferStatus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferManager;

.field final synthetic val$data:Ljava/lang/String;

.field final synthetic val$status:Lcom/moba/wifip2p/P2PTransferStatus;

.field final synthetic val$timeout:I


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager;ILjava/lang/String;Lcom/moba/wifip2p/P2PTransferStatus;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput p2, p0, Lcom/moba/wifip2p/TransferManager$22;->val$timeout:I

    iput-object p3, p0, Lcom/moba/wifip2p/TransferManager$22;->val$data:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/wifip2p/TransferManager$22;->val$status:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, v0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    :goto_0
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v1, v1, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v1, v1, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v1, v1, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    :goto_1
    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v2}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z

    move-result v2

    if-eqz v2, :cond_5

    if-nez v0, :cond_2

    goto :goto_3

    :cond_2
    :try_start_0
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V

    iget-object v3, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    const-string v4, "192"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v1, v1, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v4}, Lcom/moba/wifip2p/TransferManager;->GetPortAndFree()I

    move-result v4

    invoke-direct {v3, v1, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Ljava/net/Socket;->bind(Ljava/net/SocketAddress;)V

    :cond_3
    new-instance v1, Ljava/net/InetSocketAddress;

    iget-object v3, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    iget v0, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-direct {v1, v3, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iget v0, p0, Lcom/moba/wifip2p/TransferManager$22;->val$timeout:I

    invoke-virtual {v2, v1, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    new-instance v0, Ljava/io/DataOutputStream;

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$22;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V

    invoke-virtual {v2}, Ljava/net/Socket;->close()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$22;->val$status:Lcom/moba/wifip2p/P2PTransferStatus;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$22;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SendMessageToDevice, error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "P2PTransferManager"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v2, Lcom/moba/wifip2p/P2PTransferStatus;->SendDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_2
    return-void

    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$22;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->SendDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, "no device data"

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method
