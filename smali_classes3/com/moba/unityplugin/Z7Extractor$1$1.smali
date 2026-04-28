.class Lcom/moba/unityplugin/Z7Extractor$1$1;
.super Ljava/lang/Object;
.source "Z7Extractor.java"

# interfaces
.implements Lcom/moba/unityplugin/Z7Extractor$IExtractCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/Z7Extractor$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/Z7Extractor$1;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/Z7Extractor$1;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/Z7Extractor$1$1;->this$0:Lcom/moba/unityplugin/Z7Extractor$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x3

    iput v1, v0, Landroid/os/Message;->arg1:I

    iput p1, v0, Landroid/os/Message;->arg2:I

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/moba/unityplugin/Z7Extractor$1$1;->this$0:Lcom/moba/unityplugin/Z7Extractor$1;

    iget-object p1, p1, Lcom/moba/unityplugin/Z7Extractor$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onGetFileNum(I)V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Landroid/os/Message;->arg1:I

    iput p1, v0, Landroid/os/Message;->arg2:I

    iget-object p1, p0, Lcom/moba/unityplugin/Z7Extractor$1$1;->this$0:Lcom/moba/unityplugin/Z7Extractor$1;

    iget-object p1, p1, Lcom/moba/unityplugin/Z7Extractor$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onProgress(Ljava/lang/String;J)V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Landroid/os/Message;->arg1:I

    long-to-int p3, p2

    iput p3, v0, Landroid/os/Message;->arg2:I

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/moba/unityplugin/Z7Extractor$1$1;->this$0:Lcom/moba/unityplugin/Z7Extractor$1;

    iget-object p1, p1, Lcom/moba/unityplugin/Z7Extractor$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onStart()V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Lcom/moba/unityplugin/Z7Extractor$1$1;->this$0:Lcom/moba/unityplugin/Z7Extractor$1;

    iget-object v1, v1, Lcom/moba/unityplugin/Z7Extractor$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onSucceed()V
    .locals 2

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x4

    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Lcom/moba/unityplugin/Z7Extractor$1$1;->this$0:Lcom/moba/unityplugin/Z7Extractor$1;

    iget-object v1, v1, Lcom/moba/unityplugin/Z7Extractor$1;->val$handler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
