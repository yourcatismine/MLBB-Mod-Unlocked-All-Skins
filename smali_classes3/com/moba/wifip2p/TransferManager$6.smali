.class Lcom/moba/wifip2p/TransferManager$6;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->RequestPeers()V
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 0

    return-void
.end method

.method public onSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0}, Lcom/moba/wifip2p/TransferManager;->checkPermission()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputmIsRequestingPeers(Lcom/moba/wifip2p/TransferManager;Z)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetmManager(Lcom/moba/wifip2p/TransferManager;)Landroid/net/wifi/p2p/WifiP2pManager;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$6;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetmChannel(Lcom/moba/wifip2p/TransferManager;)Landroid/net/wifi/p2p/WifiP2pManager$Channel;

    move-result-object v1

    new-instance v2, Lcom/moba/wifip2p/TransferManager$6$1;

    invoke-direct {v2, p0}, Lcom/moba/wifip2p/TransferManager$6$1;-><init>(Lcom/moba/wifip2p/TransferManager$6;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/p2p/WifiP2pManager;->requestPeers(Landroid/net/wifi/p2p/WifiP2pManager$Channel;Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;)V

    return-void
.end method
