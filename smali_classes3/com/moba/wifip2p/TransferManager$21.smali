.class Lcom/moba/wifip2p/TransferManager$21;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->TransferSenderMessage()V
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$21;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 1

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$21;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v0}, Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z

    return-void
.end method

.method public onSuccess()V
    .locals 2

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$21;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z

    return-void
.end method
