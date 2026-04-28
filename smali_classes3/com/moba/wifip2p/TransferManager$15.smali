.class Lcom/moba/wifip2p/TransferManager$15;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferManager;

.field final synthetic val$prefer5G:Z


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput-boolean p2, p0, Lcom/moba/wifip2p/TransferManager$15;->val$prefer5G:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetretryCreateTime(Lcom/moba/wifip2p/TransferManager;)I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    invoke-static {v0, v2}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputretryCreateTime(Lcom/moba/wifip2p/TransferManager;I)V

    if-lez v1, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager$15;->val$prefer5G:Z

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputretryCreateTime(Lcom/moba/wifip2p/TransferManager;I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->createGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->CreateGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputretryCreateTime(Lcom/moba/wifip2p/TransferManager;I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/wifip2p/TransferManager$15$1;

    invoke-direct {v1, p0}, Lcom/moba/wifip2p/TransferManager$15$1;-><init>(Lcom/moba/wifip2p/TransferManager$15;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$15;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/moba/wifip2p/TransferManager;->isWaitingConnecting:Z

    :goto_0
    return-void
.end method
