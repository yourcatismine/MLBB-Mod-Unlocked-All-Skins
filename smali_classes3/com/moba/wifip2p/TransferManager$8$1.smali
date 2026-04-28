.class Lcom/moba/wifip2p/TransferManager$8$1;
.super Lcom/moba/wifip2p/OnStateChangeListener$Stub;
.source "TransferManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$8;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$8;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$8;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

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
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-eqz p3, :cond_0

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/moba/wifip2p/TransferManager;->mergeFileMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    new-instance v0, Lcom/moba/wifip2p/TransferManager$8$1$1;

    invoke-direct {v0, p0, p3, p2}, Lcom/moba/wifip2p/TransferManager$8$1$1;-><init>(Lcom/moba/wifip2p/TransferManager$8$1;ZLjava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onExtractZipFileAsync(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    sget p1, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object p1, p1, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    sget p2, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "__P2PTransferZipKey__"

    invoke-static {p1, v0, p2}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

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

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v1, v2

    const/4 p1, 0x1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x2

    invoke-static {p5, p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    aput-object p2, v1, p1

    const-string p1, "%d;%d;%.2f"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "UpdateSpeed"

    invoke-virtual {v0, p2, p1}, Lcom/moba/wifip2p/TransferManager;->sendMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStateChange(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    sget-object v0, Lcom/moba/wifip2p/P2PTransferStatus;->TransferSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v0}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    sput-boolean v1, Lcom/moba/wifip2p/TransferManager;->isTransfering:Z

    sput-boolean v1, Lcom/moba/wifip2p/TransferManager;->isConnected:Z

    :cond_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    const/4 p1, 0x1

    aput-object p2, v2, p1

    const-string p1, "%d|%s"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OnStateChange"

    invoke-virtual {v0, p2, p1}, Lcom/moba/wifip2p/TransferManager;->sendMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
