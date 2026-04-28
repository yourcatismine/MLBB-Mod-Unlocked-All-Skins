.class Lcom/moba/wifip2p/TransferManager$24;
.super Ljava/lang/Object;
.source "TransferManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/wifip2p/TransferManager;->SplitFile(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Ljava/util/Map$Entry;

.field final synthetic val$savePath:Ljava/lang/String;

.field final synthetic val$zipFile:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;Ljava/util/Map$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    iput-object p2, p0, Lcom/moba/wifip2p/TransferManager$24;->val$savePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/wifip2p/TransferManager$24;->val$entry:Ljava/util/Map$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string/jumbo v0, "\u89e3\u538b\u5b8c\u6210: "

    const-string v1, "SplitFile err: "

    :try_start_0
    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->-$$Nest$sfgetuseNewOpt()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager$24;->val$savePath:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/wifip2p/TransferManager$24;->val$entry:Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v2, v3, v4, v5}, Lcom/moba/wifip2p/ZipUtils;->SplitFile_MmapNew(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-static {}, Lcom/moba/unityplugin/DeviceEnvironment;->GetPersistentAssetsDataPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/moba/wifip2p/TransferManager$24;->val$savePath:Ljava/lang/String;

    iget-object v5, p0, Lcom/moba/wifip2p/TransferManager$24;->val$entry:Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v2, v3, v4, v5}, Lcom/moba/wifip2p/ZipUtils;->SplitFile_Mmap(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->OnLogReport(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->onUnZipProgress()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/wifip2p/TransferManager;->OnLogReport(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->onUnZipProgress()V

    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_1
    iget-object v0, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_1
    return-void

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/moba/wifip2p/TransferManager;->onUnZipProgress()V

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/moba/wifip2p/TransferManager$24;->val$zipFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_2
    throw v0
.end method
