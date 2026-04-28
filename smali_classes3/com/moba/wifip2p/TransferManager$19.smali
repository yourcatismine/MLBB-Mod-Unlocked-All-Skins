.class Lcom/moba/wifip2p/TransferManager$19;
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

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    :try_start_0
    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p2}, Lcom/moba/wifip2p/IP2PAidlInterface$Stub;->asInterface(Landroid/os/IBinder;)Lcom/moba/wifip2p/IP2PAidlInterface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;Lcom/moba/wifip2p/IP2PAidlInterface;)V

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-static {p1}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fgetiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;)Lcom/moba/wifip2p/IP2PAidlInterface;

    move-result-object p1

    new-instance p2, Lcom/moba/wifip2p/TransferManager$19$1;

    invoke-direct {p2, p0}, Lcom/moba/wifip2p/TransferManager$19$1;-><init>(Lcom/moba/wifip2p/TransferManager$19;)V

    invoke-interface {p1, p2}, Lcom/moba/wifip2p/IP2PAidlInterface;->registerCallback(Lcom/moba/wifip2p/OnStateChangeListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    iget-object p1, p0, Lcom/moba/wifip2p/TransferManager$19;->this$0:Lcom/moba/wifip2p/TransferManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$fputiP2PAidlInterface(Lcom/moba/wifip2p/TransferManager;Lcom/moba/wifip2p/IP2PAidlInterface;)V

    return-void
.end method
