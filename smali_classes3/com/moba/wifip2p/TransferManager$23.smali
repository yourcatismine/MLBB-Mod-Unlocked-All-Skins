.class Lcom/moba/wifip2p/TransferManager$23;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->ReceiveMessageFromDevice(ILcom/moba/wifip2p/P2PTransferStatus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferManager;

.field final synthetic val$status:Lcom/moba/wifip2p/P2PTransferStatus;

.field final synthetic val$timeout:I


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager;ILcom/moba/wifip2p/P2PTransferStatus;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput p2, p0, Lcom/moba/wifip2p/TransferManager$23;->val$timeout:I

    iput-object p3, p0, Lcom/moba/wifip2p/TransferManager$23;->val$status:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "P2PTransferManager"

    const-string v1, "ReceiveMessageFromDevice : "

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v2, v2, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    :goto_0
    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v3}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-nez v2, :cond_1

    goto/16 :goto_3

    :cond_1
    :try_start_0
    new-instance v3, Ljava/net/ServerSocket;

    iget v2, v2, Lcom/moba/wifip2p/P2PDeviceInfo;->devicePort:I

    invoke-direct {v3, v2}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget v2, p0, Lcom/moba/wifip2p/TransferManager$23;->val$timeout:I

    invoke-virtual {v3, v2}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    invoke-virtual {v3}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v2

    new-instance v4, Ljava/io/DataInputStream;

    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v4}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V

    invoke-virtual {v2}, Ljava/net/Socket;->close()V

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$23;->val$status:Lcom/moba/wifip2p/P2PTransferStatus;

    sget-object v4, Lcom/moba/wifip2p/P2PTransferStatus;->TransferStart:Lcom/moba/wifip2p/P2PTransferStatus;

    if-ne v2, v4, :cond_2

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    const-string/jumbo v6, "totalBytes"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v4, v6, v7}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputtotalBytes(Lcom/moba/wifip2p/TransferManager;J)V

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$23;->val$status:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v1, v2, v5}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v3}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v3}, Ljava/net/ServerSocket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ReceiveMessageFromDevice, error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void

    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$23;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->ReceiveDeviceMessageFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, "not enabled"

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method
