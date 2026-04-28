.class Lcom/moba/wifip2p/TransferManager$16$1;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$16;->onSuccess()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/wifip2p/TransferManager$16;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$16;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$16$1;->this$1:Lcom/moba/wifip2p/TransferManager$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$16$1;->this$1:Lcom/moba/wifip2p/TransferManager$16;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$16;->this$0:Lcom/moba/wifip2p/TransferManager;

    invoke-virtual {v0}, Lcom/moba/wifip2p/TransferManager;->TransferSenderMessage()V

    return-void
.end method
