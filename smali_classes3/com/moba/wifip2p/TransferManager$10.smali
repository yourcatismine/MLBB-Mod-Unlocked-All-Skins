.class Lcom/moba/wifip2p/TransferManager$10;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$DnsSdTxtRecordListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->discoverService()V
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$10;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDnsSdTxtRecordAvailable(Ljava/lang/String;Ljava/util/Map;Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .locals 4

    iget-object p1, p3, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    const-string v1, "MLBBUniqueID"

    if-eqz p1, :cond_0

    const-string p1, "deviceName"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    iget-object v2, p3, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    aput-object v2, p1, v0

    const/4 v2, 0x1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p1, v2

    const-string v2, "%s(%s)"

    invoke-static {v2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$10;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v2, v2, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$10;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {v2, v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputsearchServiceTime(Lcom/moba/wifip2p/TransferManager;I)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$10;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->nearbyDevices:Ljava/util/Map;

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$10;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-boolean v2, v2, Lcom/moba/wifip2p/TransferManager;->useNewGroup:Z

    if-eqz v2, :cond_1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object p2, p3, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    :goto_1
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$10;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {p1}, Lcom/moba/wifip2p/TransferManager;->UpdateDevicesList()V

    :cond_2
    return-void
.end method
