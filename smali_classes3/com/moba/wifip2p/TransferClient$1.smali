.class Lcom/moba/wifip2p/TransferClient$1;
.super Lcom/moba/wifip2p/IP2PAidlInterface$Stub;
.source "TransferClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moba/wifip2p/TransferClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/wifip2p/TransferClient;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferClient;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferClient$1;->this$0:Lcom/moba/wifip2p/TransferClient;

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

    iget-object v0, p0, Lcom/moba/wifip2p/TransferClient$1;->this$0:Lcom/moba/wifip2p/TransferClient;

    invoke-static {v0, p1}, Lcom/moba/wifip2p/TransferClient;->-$$Nest$fputonStateChangeListener(Lcom/moba/wifip2p/TransferClient;Lcom/moba/wifip2p/OnStateChangeListener;)V

    return-void
.end method
