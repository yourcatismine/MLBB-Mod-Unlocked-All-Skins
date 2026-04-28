.class Lcom/moba/wifip2p/TransferManager$6$1;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$6;->onSuccess()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$6;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$6;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$6$1;->this$1:Lcom/moba/wifip2p/TransferManager$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPeersAvailable(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    .locals 1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$6$1;->this$1:Lcom/moba/wifip2p/TransferManager$6;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, v0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$6$1;->this$1:Lcom/moba/wifip2p/TransferManager$6;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0, p1}, Lcom/moba/wifip2p/TransferManager;->UpdateDevicesList(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V

    :cond_0
    return-void
.end method
