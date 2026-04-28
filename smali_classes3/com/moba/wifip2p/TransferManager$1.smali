.class Lcom/moba/wifip2p/TransferManager$1;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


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

.field final synthetic val$useNewGroup:Z


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$1;->this$0:Lcom/moba/wifip2p/TransferManager;

    iput-boolean p2, p0, Lcom/moba/wifip2p/TransferManager$1;->val$useNewGroup:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 2

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$1;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager$1;->val$useNewGroup:Z

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z

    return-void
.end method

.method public onSuccess()V
    .locals 3

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$1;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v1, p0, Lcom/moba/wifip2p/TransferManager$1;->val$useNewGroup:Z

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/moba/wifip2p/TransferManager;->CreateP2PGroup(ZZ)Z

    return-void
.end method
