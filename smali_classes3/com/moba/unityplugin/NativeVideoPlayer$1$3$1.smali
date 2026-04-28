.class Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;
.super Ljava/lang/Object;
.source "NativeVideoPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;


# direct methods
.method constructor <init>(Lcom/moba/unityplugin/NativeVideoPlayer$1$3;)V
    .locals 0

    iput-object p1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoCurPosition(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_0
    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmVideoView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_1

    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTextView(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v1, v1, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v1}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmSkipTime(Lcom/moba/unityplugin/NativeVideoPlayer;)I

    move-result v1

    neg-int v1, v1

    if-le v0, v1, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3$1;->this$2:Lcom/moba/unityplugin/NativeVideoPlayer$1$3;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1$3;->this$1:Lcom/moba/unityplugin/NativeVideoPlayer$1;

    iget-object v0, v0, Lcom/moba/unityplugin/NativeVideoPlayer$1;->this$0:Lcom/moba/unityplugin/NativeVideoPlayer;

    invoke-static {v0}, Lcom/moba/unityplugin/NativeVideoPlayer;->-$$Nest$fgetmCloseButton(Lcom/moba/unityplugin/NativeVideoPlayer;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method
