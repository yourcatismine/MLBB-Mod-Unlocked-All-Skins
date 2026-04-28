.class Lcom/moba/wifip2p/TransferManager$18;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$GroupInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->RequestGroupInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferManager;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupInfoAvailable(Landroid/net/wifi/p2p/WifiP2pGroup;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->getClientList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean p1, p1, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->Connect5GSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferManager;->receivedMessage:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput-boolean v0, p1, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    goto :goto_1

    :cond_1
    sget-boolean p1, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    if-nez p1, :cond_2

    sget-boolean p1, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean p1, p1, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    if-eqz p1, :cond_4

    :cond_2
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean p1, p1, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput-boolean v0, p1, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {p1}, Lcom/moba/wifip2p/TransferManager;->StopClient()V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$18;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->InitFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, "GroupInfoChanged"

    invoke-virtual {p1, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    sput-boolean v0, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    :cond_4
    :goto_1
    return-void
.end method
