.class Lcom/moba/wifip2p/TransferManager$8$1$1;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager$8$1;->onDivideFileAsync(Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/moba/wifip2p/TransferManager$8$1;

.field final synthetic val$isFinish:Z

.field final synthetic val$mergeInfo:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/wifip2p/TransferManager$8$1;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->this$2:Lcom/moba/wifip2p/TransferManager$8$1;

    iput-boolean p2, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->val$isFinish:Z

    iput-object p3, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->val$mergeInfo:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-boolean v0, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->val$isFinish:Z

    const/4 v1, 0x2

    const-string v2, "%d|%s"

    const-string v3, "OnStateChange"

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v0, :cond_0

    sget v0, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    add-int/2addr v0, v5

    sput v0, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->this$2:Lcom/moba/wifip2p/TransferManager$8$1;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager;->activity:Landroid/app/Activity;

    sget v6, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "__P2PTransferMergeKey__"

    invoke-static {v0, v7, v6}, Lcom/moba/unityplugin/Utile;->SetSharedPreferences(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->this$2:Lcom/moba/wifip2p/TransferManager$8$1;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v6, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v6}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v4

    new-array v6, v5, [Ljava/lang/Object;

    sget v7, Lcom/moba/wifip2p/ZipUtils;->totalZipCount:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    const-string v4, "0;1;%d"

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v5

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/moba/wifip2p/TransferManager;->sendMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->this$2:Lcom/moba/wifip2p/TransferManager$8$1;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8$1;->this$1:Lcom/moba/wifip2p/TransferManager$8;

    iget-object v0, v0, Lcom/moba/wifip2p/TransferManager$8;->this$0:Lcom/moba/wifip2p/TransferManager;

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v6, Lcom/moba/wifip2p/P2PTransferStatus;->UnZipSuccess:Lcom/moba/wifip2p/P2PTransferStatus;

    invoke-virtual {v6}, Lcom/moba/wifip2p/P2PTransferStatus;->getValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v4

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager$8$1$1;->val$mergeInfo:Ljava/lang/String;

    aput-object v4, v1, v5

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lcom/moba/wifip2p/TransferManager;->sendMessage(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
