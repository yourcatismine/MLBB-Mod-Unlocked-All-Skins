.class Lcom/moba/wifip2p/TransferManager$7;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->ConnectP2PGroup(ZZLjava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferManager;

.field final synthetic val$finalBUseNew:I

.field final synthetic val$finalFPrefer5G:Z

.field final synthetic val$senderDeviceAddress:Ljava/lang/String;

.field final synthetic val$useNewGroup:Z


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager;IZZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput p2, p0, Lcom/moba/wifip2p/TransferManager$7;->val$finalBUseNew:I

    iput-boolean p3, p0, Lcom/moba/wifip2p/TransferManager$7;->val$finalFPrefer5G:Z

    iput-boolean p4, p0, Lcom/moba/wifip2p/TransferManager$7;->val$useNewGroup:Z

    iput-object p5, p0, Lcom/moba/wifip2p/TransferManager$7;->val$senderDeviceAddress:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 4

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetretryConnectTime(Lcom/moba/wifip2p/TransferManager;)I

    move-result v1

    add-int/lit8 v2, v1, -0x1

    invoke-static {v0, v2}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputretryConnectTime(Lcom/moba/wifip2p/TransferManager;I)V

    if-lez v1, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetretryConnectTime(Lcom/moba/wifip2p/TransferManager;)I

    move-result p1

    rem-int/lit8 p1, p1, 0x7

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {p1}, Lcom/moba/wifip2p/TransferManager;->ResetP2PEnvironment()V

    :cond_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$7$1;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$7$1;-><init>(Lcom/moba/wifip2p/TransferManager$7;)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputretryConnectTime(Lcom/moba/wifip2p/TransferManager;I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->connectGroupFailed:Lcom/moba/wifip2p/P2PTransferStatus;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    iget p1, p0, Lcom/moba/wifip2p/TransferManager$7;->val$finalBUseNew:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v2, v3

    const-string p1, "reason=%d,bUseNew=%d"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onSuccess()V
    .locals 4

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputretryConnectTime(Lcom/moba/wifip2p/TransferManager;I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    new-instance v1, Lcom/moba/wifip2p/P2PDeviceInfo;

    invoke-direct {v1}, Lcom/moba/wifip2p/P2PDeviceInfo;-><init>()V

    iput-object v1, v0, Lcom/moba/wifip2p/TransferManager;->senderDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetenabled(Lcom/moba/wifip2p/TransferManager;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetrequestConnectionInfo(Lcom/moba/wifip2p/TransferManager;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->ConnectGroupSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bUseNew="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/moba/wifip2p/TransferManager$7;->val$finalBUseNew:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " is5g "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/moba/wifip2p/TransferManager$7;->val$finalFPrefer5G:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v3, v3, Lcom/moba/wifip2p/TransferManager;->receiverDeviceInfo:Lcom/moba/wifip2p/P2PDeviceInfo;

    iget-boolean v3, v3, Lcom/moba/wifip2p/P2PDeviceInfo;->isSupport5G:Z

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method
