.class Lcom/moba/wifip2p/TransferManager$2;
.super Ljava/util/TimerTask;
.source "TransferManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->Init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIZZLjava/lang/String;ZZIIIZ)Z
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->getInstance()Lcom/moba/wifip2p/TransferManager;

    move-result-object v0

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->CheckWifiState(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->getInstance()Lcom/moba/wifip2p/TransferManager;

    move-result-object v0

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->IsLocationServiceEnable(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, v0, Lcom/moba/wifip2p/TransferManager;->isReceiver:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0}, Lcom/moba/wifip2p/TransferManager;->RequestConnectionInfo()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0}, Lcom/moba/wifip2p/TransferManager;->discoverService()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$mstartRegistration(Lcom/moba/wifip2p/TransferManager;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0}, Lcom/moba/wifip2p/TransferManager;->RequestGroupInfo()V

    :goto_0
    return-void

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$2;->this$0:Lcom/moba/wifip2p/TransferManager;

    sget-object v1, Lcom/moba/wifip2p/P2PTransferStatus;->NoPermission:Lcom/moba/wifip2p/P2PTransferStatus;

    const-string v2, "WIFI_P2P_CONNECTION_CHANGED_ACTION"

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->OnStateChange(Lcom/moba/wifip2p/P2PTransferStatus;Ljava/lang/String;)V

    return-void
.end method
