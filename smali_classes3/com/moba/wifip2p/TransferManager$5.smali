.class Lcom/moba/wifip2p/TransferManager$5;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$NetworkInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->RequestNetworkInfo()V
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$5;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetworkInfoAvailable(Landroid/net/NetworkInfo;)V
    .locals 2

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$sfgetgameObjectName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "RequestNetworkInfoCallback"

    invoke-static {v0, v1, p1}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
