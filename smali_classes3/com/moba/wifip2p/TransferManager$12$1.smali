.class Lcom/moba/wifip2p/TransferManager$12$1;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$12;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$12;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 3

    iget-object v0, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    const/4 v1, 0x0

    const/16 v2, 0x7530

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput v2, v0, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-object v2, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/moba/wifip2p/P2PDeviceInfo;->deviceAddress:Ljava/lang/String;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputisConnecting(Lcom/moba/wifip2p/TransferManager;Z)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, v0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$12$1$1;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$12$1$1;-><init>(Lcom/moba/wifip2p/TransferManager$12$1;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->Connect5GSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onConnectionInfoAvailable:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupOwnerAddress:Ljava/net/InetAddress;

    invoke-virtual {p1}, Ljava/net/InetAddress;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/moba/wifip2p/TransferManager;->OnLogReport(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget p1, p1, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetrequestConnectionInfo(Lcom/moba/wifip2p/TransferManager;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget v0, p1, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    add-int/lit16 v0, v0, -0x1f4

    iput v0, p1, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p1, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputisConnecting(Lcom/moba/wifip2p/TransferManager;Z)V

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput v2, p1, Lcom/moba/wifip2p/TransferManager;->requestConnectionTimeout:I

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$12$1;->this$1:Lcom/moba/wifip2p/TransferManager$12;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$12;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "requestConnectionInfo Failed"

    invoke-virtual {p1, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
