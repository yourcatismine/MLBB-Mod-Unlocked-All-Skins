.class Lcom/moba/unityplugin/ShareQiniu$1;
.super Ljava/lang/Object;
.source "ShareQiniu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareQiniu;->upload(Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/ShareQiniu;

.field final synthetic val$filePath:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareQiniu;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    iput-object p2, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$filePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    invoke-static {v0}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$fgetmUploadManager(Lcom/moba/unityplugin/ShareQiniu;)Lcom/qiniu/android/storage/UploadManager;

    move-result-object v1

    iget-object v2, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$filePath:Ljava/lang/String;

    iget-object v3, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$key:Ljava/lang/String;

    iget-object v4, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$token:Ljava/lang/String;

    new-instance v5, Lcom/moba/unityplugin/ShareQiniu$1$1;

    invoke-direct {v5, p0}, Lcom/moba/unityplugin/ShareQiniu$1$1;-><init>(Lcom/moba/unityplugin/ShareQiniu$1;)V

    new-instance v0, Lcom/qiniu/android/storage/UploadOptions;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lcom/moba/unityplugin/ShareQiniu$1$2;

    invoke-direct {v10, p0}, Lcom/moba/unityplugin/ShareQiniu$1$2;-><init>(Lcom/moba/unityplugin/ShareQiniu$1;)V

    new-instance v11, Lcom/moba/unityplugin/ShareQiniu$1$3;

    invoke-direct {v11, p0}, Lcom/moba/unityplugin/ShareQiniu$1$3;-><init>(Lcom/moba/unityplugin/ShareQiniu$1;)V

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lcom/qiniu/android/storage/UploadOptions;-><init>(Ljava/util/Map;Ljava/lang/String;ZLcom/qiniu/android/storage/UpProgressHandler;Lcom/qiniu/android/storage/UpCancellationSignal;)V

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/qiniu/android/storage/UploadManager;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/qiniu/android/storage/UpCompletionHandler;Lcom/qiniu/android/storage/UploadOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "upload failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShareQiniu"

    invoke-static {v2, v1}, Lcom/moba/unityplugin/Utile;->LogError(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$fputisUploading(Lcom/moba/unityplugin/ShareQiniu;Z)V

    iget-object v1, p0, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed, , key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/moba/unityplugin/ShareQiniu$1;->val$key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", result: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "complete"

    invoke-static {v1, v2, v0}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$mSendMessage(Lcom/moba/unityplugin/ShareQiniu;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
