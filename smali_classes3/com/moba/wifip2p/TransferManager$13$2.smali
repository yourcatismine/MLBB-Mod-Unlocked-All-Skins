.class Lcom/moba/wifip2p/TransferManager$13$2;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$13;->onFailure(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$13;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$13;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$13$2;->this$1:Lcom/moba/wifip2p/TransferManager$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$13$2;->this$1:Lcom/moba/wifip2p/TransferManager$13;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$13;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$13$2;->this$1:Lcom/moba/wifip2p/TransferManager$13;

    iget-object v1, v1, Lcom/moba/wifip2p/TransferManager$13;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetconnAddress(Lcom/moba/wifip2p/TransferManager;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v2, v1}, Lcom/moba/wifip2p/TransferManager;->ConnectP2PGroup(ZZLjava/lang/String;)Z

    return-void
.end method
