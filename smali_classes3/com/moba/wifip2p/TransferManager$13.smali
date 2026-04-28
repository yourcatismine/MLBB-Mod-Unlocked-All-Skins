.class Lcom/moba/wifip2p/TransferManager$13;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->TransferReceiverMessage()V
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$13;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 3

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$13;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$13$2;

    invoke-direct {v0, p0}, Lcom/moba/wifip2p/TransferManager$13$2;-><init>(Lcom/moba/wifip2p/TransferManager$13;)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onSuccess()V
    .locals 4

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$13;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/moba/wifip2p/TransferManager$13$1;

    invoke-direct {v1, p0}, Lcom/moba/wifip2p/TransferManager$13$1;-><init>(Lcom/moba/wifip2p/TransferManager$13;)V

    const-wide/16 v2, 0x9c4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
