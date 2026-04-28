.class Lcom/moba/wifip2p/TransferServer$2;
.super Lcom/moba/wifip2p/IP2PAidlInterface$Stub;
.source "TransferServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/wifip2p/TransferServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferServer;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferServer;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferServer$2;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-direct {p0}, Lcom/moba/wifip2p/IP2PAidlInterface$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public registerCallback(Lcom/moba/wifip2p/OnStateChangeListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/moba/wifip2p/TransferServer$2;->this$0:Lcom/moba/wifip2p/TransferServer;

    invoke-static {v0, p1}, Lcom/moba/wifip2p/TransferServer;->-$$Nest$fputonStateChangeListener(Lcom/moba/wifip2p/TransferServer;Lcom/moba/wifip2p/OnStateChangeListener;)V

    return-void
.end method
