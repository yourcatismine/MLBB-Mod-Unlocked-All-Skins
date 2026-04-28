.class Lcom/moba/unityplugin/NativeVideoPlayer$3$1;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayer$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayer$3;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoCurPosition(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->seekTo(I)V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    neg-int v1, v1

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$3$1;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$3;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onResume, Throwable 1: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeVideoPlayer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
