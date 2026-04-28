.class Lcom/moba/wifip2p/TransferManager$19$1;
.super Lcom/moba/wifip2p/OnStateChangeListener$Stub;
.source "TransferManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$19;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$19;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$19;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$19$1;->this$1:Lcom/moba/wifip2p/TransferManager$19;

    invoke-direct {p0}, Lcom/moba/wifip2p/OnStateChangeListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    invoke-super {p0}, Lcom/moba/wifip2p/OnStateChangeListener$Stub;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public onDivideFileAsync(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public onExtractZipFileAsync(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public onLogReport(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    invoke-static {p1}, Lcom/moba/wifip2p/TransferManager;->OnLogReport(Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(JJD)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$19$1;->this$1:Lcom/moba/wifip2p/TransferManager$19;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    invoke-static {p5, p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    aput-object p3, v1, p1

    const-string p1, "%d;%d;%.2f"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "UpdateSpeed"

    invoke-virtual {v0, p3, p1}, Lcom/moba/wifip2p/TransferManager;->sendMessage(Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean p2, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    return-void
.end method

.method public onStateChange(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    sput-boolean p1, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    sput-boolean p1, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$19$1;->this$1:Lcom/moba/wifip2p/TransferManager$19;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/moba/wifip2p/TransferManager;->isWaitingDisConnecting:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$19$1;->this$1:Lcom/moba/wifip2p/TransferManager$19;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0, p1, p2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(ILjava/lang/String;)V

    :goto_0
    return-void
.end method
