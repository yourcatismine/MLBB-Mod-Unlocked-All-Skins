.class Lcom/moba/unityplugin/ShareQiniu$1$1;
.super Ljava/lang/Object;
.source "ShareQiniu.java"

# interfaces
.implements Lcom/qiniu/android/storage/UpCompletionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/ShareQiniu$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/ShareQiniu$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/ShareQiniu$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/ShareQiniu$1$1;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public complete(Ljava/lang/String;Lcom/qiniu/android/http/ResponseInfo;Lorg/json/JSONObject;)V
    .locals 4

    iget-object v0, p0, Lcom/moba/unityplugin/ShareQiniu$1$1;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    iget-object v0, v0, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$fputisUploading(Lcom/moba/unityplugin/ShareQiniu;Z)V

    if-eqz p2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ResponseInfo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/qiniu/android/http/ResponseInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    if-eqz p3, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", JSONObject: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "upload, resultInfo: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v1, "ShareQiniu"

    invoke-static {v1, p3}, Lcom/moba/unityplugin/Utile;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string p3, ", result: "

    const-string v1, "complete"

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/qiniu/android/http/ResponseInfo;->isOK()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p2, p0, Lcom/moba/unityplugin/ShareQiniu$1$1;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    iget-object p2, p2, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "complete, , key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v1, p1}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$mSendMessage(Lcom/moba/unityplugin/ShareQiniu;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/qiniu/android/http/ResponseInfo;->isCancelled()Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p1, p0, Lcom/moba/unityplugin/ShareQiniu$1$1;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    iget-object p1, p1, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    const-string p2, "cancelled"

    invoke-static {p1, v1, p2}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$mSendMessage(Lcom/moba/unityplugin/ShareQiniu;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    iget-object p2, p0, Lcom/moba/unityplugin/ShareQiniu$1$1;->this$1:Lcom/moba/unityplugin/ShareQiniu$1;

    iget-object p2, p2, Lcom/moba/unityplugin/ShareQiniu$1;->this$0:Lcom/moba/unityplugin/ShareQiniu;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "failed, , key: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v1, p1}, Lcom/moba/unityplugin/ShareQiniu;->-$$Nest$mSendMessage(Lcom/moba/unityplugin/ShareQiniu;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
