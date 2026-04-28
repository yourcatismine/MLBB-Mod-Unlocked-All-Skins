.class Lcom/moba/unityplugin/NativeVideoPlayer$4;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayer;->onFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/moba/unityplugin/NativeVideoPlayer;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$4;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$4;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmPlayCallback(Lcom/moba/unityplugin/NativeVideoPlayer;)Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$4;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmPlayCallback(Lcom/moba/unityplugin/NativeVideoPlayer;)Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;->onFinished()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onFinished, run, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$4;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fputmPlayCallback(Lcom/moba/unityplugin/NativeVideoPlayer;Lcom/moba/unityplugin/NativeVideoPlayer$PlayCallback;)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$4;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$mremoveAllVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)V

    return-void
.end method
