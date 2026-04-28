.class Lcom/moba/wifip2p/TransferManager$7$1;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$7;->onFailure(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$7;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$7;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$7$1;->this$1:Lcom/moba/wifip2p/TransferManager$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$7$1;->this$1:Lcom/moba/wifip2p/TransferManager$7;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$7;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$7$1;->this$1:Lcom/moba/wifip2p/TransferManager$7;

    iget-boolean v1, v1, Lcom/moba/wifip2p/TransferManager$7;->val$useNewGroup:Z

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$7$1;->this$1:Lcom/moba/wifip2p/TransferManager$7;

    iget-boolean v2, v2, Lcom/moba/wifip2p/TransferManager$7;->val$finalFPrefer5G:Z

    iget-object v3, p0, Lcom/moba/wifip2p/TransferManager$7$1;->this$1:Lcom/moba/wifip2p/TransferManager$7;

    iget-object v3, v3, Lcom/moba/wifip2p/TransferManager$7;->val$senderDeviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/moba/wifip2p/TransferManager;->ConnectP2PGroup(ZZLjava/lang/String;)Z

    return-void
.end method
