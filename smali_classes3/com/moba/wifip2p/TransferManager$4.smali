.class Lcom/moba/wifip2p/TransferManager$4;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ConnectionInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->RequestConnectionInfo()V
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$4;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectionInfoAvailable(Landroid/net/wifi/p2p/WifiP2pInfo;)V
    .locals 2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$4;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, v0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_1

    iget-boolean p1, p1, Landroid/net/wifi/p2p/WifiP2pInfo;->groupFormed:Z

    if-nez p1, :cond_1

    sget-boolean p1, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    if-nez p1, :cond_0

    sget-boolean p1, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    if-eqz p1, :cond_1

    :cond_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$4;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->InitFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v1, "WIFI_P2P_STATE_CHANGED_ACTION 1"

    invoke-virtual {p1, v0, v1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
