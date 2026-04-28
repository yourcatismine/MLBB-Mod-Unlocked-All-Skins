.class Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;
.super Ljava/lang/Object;
.source "NativeVideoPlayerActivity.java"

# interfaces
.implements Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-virtual {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->finish()V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCloseCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCloseCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCloseCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onFinished()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-virtual {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->finish()V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCompleteCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCompleteCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCallbackObjectName(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayerActivity$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayerActivity;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayerActivity;->-$$Nest$fgetmCompleteCallbackFunc(Lcom/moba/unityplugin/NativeVideoPlayerActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
