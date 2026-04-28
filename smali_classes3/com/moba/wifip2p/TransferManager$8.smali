.class Lcom/moba/wifip2p/TransferManager$8;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/wifip2p/TransferManager;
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p2}, Lcom/moba/wifip2p/IP2PAidlInterface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/moba/wifip2p/IP2PAidlInterface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;Lcom/moba/wifip2p/IP2PAidlInterface;)V

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;)Lcom/moba/wifip2p/IP2PAidlInterface;

    move-result-object p1

    new-instance p2, Lcom/moba/wifip2p/TransferManager$8$1;

    invoke-direct {p2, p0}, Lcom/moba/wifip2p/TransferManager$8$1;-><init>(Lcom/moba/wifip2p/TransferManager$8;)V

    invoke-interface {p1, p2}, Lcom/moba/wifip2p/IP2PAidlInterface;->registerCallback(Lcom/moba/wifip2p/OnStateChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "iP2PAidlInterface:onServiceConnected error "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "P2PTransferManager"

    invoke-static {p2, p1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;Lcom/moba/wifip2p/IP2PAidlInterface;)V

    return-void
.end method
